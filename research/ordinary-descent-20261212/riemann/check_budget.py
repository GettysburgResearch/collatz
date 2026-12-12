"""Finite exact tests for PRELUDE.md and BUDGET.md.

These checks exercise both the numerator congruences and ordinary lifts.
They do not test asymptotic rates, or the external Fourier inputs.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


def words(length):
    return product((0, 1), repeat=length)


@lru_cache(None)
def data(w):
    c = d = 0
    for t, bit in enumerate(w):
        c = (1+2*bit)*c + bit * 2**t
        d += bit
    return d, c


def trit(w):
    d, c = data(w)
    return c * pow(2**len(w), -1, 3**d) % (3**d)


def source(w):
    d, c = data(w)
    return -c * pow(3**d, -1, 2**len(w)) % (2**len(w))


def run(x, w):
    states = [x]
    for e in w:
        assert x % 2 == e
        x = ((1+2*e)*x+e)//2
        states.append(x)
    return states


def check_residuals(max_r):
    total = 0
    for r in range(max_r+1):
        seen = set()
        for w in words(r):
            total += 1
            d, c = data(w)
            z = trit(w)
            assert 0 <= c < 3**r
            v, rem = divmod(c-2**r*z, 3**d)
            assert rem == 0
            key = d, z, v % 3**(r-d)
            assert key not in seen
            seen.add(key)
    return total


def check_swaps():
    total = 0
    for a in range(5):
        for w in words(a):
            for r in (0, 4):
                for u in words(r):
                    d = sum(w) + sum(u) + 3
                    prefix = w+u
                    for z in words(3):
                        left = prefix+(1, 1, 0, 1)+z
                        right = prefix+(1, 1, 1, 0)+z
                        modulus = 2**len(left)
                        assert ((source(left)-source(right))*3**d +
                                2**(a+r+2)) % modulus == 0
                        total += 1
    return total


def crossings(limit, threshold):
    """Enumerate reverse first crossings in physical word notation."""
    result = defaultdict(list)
    stack = [((), 0, 1, 1)]
    while stack:
        w, b, num, den = stack.pop()
        if num > threshold*den:
            result[b, trit(w)].append(w)
            continue
        if b == limit or num * 3**(limit-b) <= threshold * den * 2**(limit-b):
            continue
        stack.extend([((e,)+w, b+e, num*(1+2*e), 2*den) for e in (0, 1)])
    return result


def check_extended_veto(r, n, A=2, L=2):
    """Compare the recognized tests at b greater than the bridge grade."""
    threshold = 2**A
    k = next(j for j in range(n+1) if 3**j >= 2**n)
    bridges = [f for f in words(n) if sum(f) == k and
               all(3**sum(f[:i]) > 2**i for i in range(1, n+1))]
    assert 3**k < 2**(n+A)
    table = crossings(r+k, threshold)
    matched = early = alternatives = 0
    for w in words(r):
        for f in bridges:
            base = w+f
            states = run(source(base)+2**len(base), base)
            y = states[-1]
            for e in range(1, sum(w)+1):
                b = k+e
                competing = table[b, y % 3**b]
                for v in competing:
                    matched += 1
                    a = n-len(v)
                    j = max(0, a)
                    if j+L > n:
                        continue
                    z, rem = divmod(2**len(v)*y-data(v)[1], 3**b)
                    assert z > 0 and rem == 0
                    ys = run(z, v)
                    assert ys[-1] == y
                    f1, f2 = f[j:], v[j-a:]
                    q1, c1 = data(f1)
                    q2, c2 = data(f2)
                    coeff = F(3)**(q1-q2)
                    offset = coeff*F(c1, 3**q1)-F(c2, 3**q2)
                    assert ys[j-a] == coeff*states[r+j]+offset
                    assert (offset * 3**max(0, q2-q1)).denominator == 1
                    if f[j+L:] == v[j+L-a:]:
                        early += 1
                # Independent test using the prefix through the shared state.
                for l in range(b, 2*b+1):
                    if not (2**(l+A) < 3**b <= 3 * 2**(l+A-1)):
                        continue
                    a = n-l
                    date = max(0, a)+L
                    if date > n:
                        continue
                    q = sum(f[:date])+e
                    target = trit(w+f[:date]) % 3**q
                    assert target == states[r+date] % 3**q
                    good = set()
                    for u in words(date-a):
                        if sum(u) != q or trit(u) != target:
                            continue
                        gn, gd = 3**(k-sum(f[:date])), 2**(n-date)
                        for bit in u[::-1]:
                            if gn > threshold*gd:
                                break
                            gn *= 1+2*bit
                            gd *= 2
                        else:
                            assert gn > threshold*gd
                            good.add(u)
                    true = {v[:date-a] for v in competing
                            if v[date-a:] == f[date:]}
                    assert good == true
                    alternatives += len(good)
    assert 0 < early == alternatives <= matched
    return matched, early


def entrance(x):
    """Entrance into the forward-invariant set {1,2}, bounded tests only."""
    for i in range(500):
        if x <= 2:
            return i
        x = (3*x+1)//2 if x % 2 else x//2
    raise AssertionError("test horizon exhausted")


def check_extra_days():
    total = 0
    for v in range(3, 900):
        if v % 3 == 0:
            continue
        days = entrance(v)
        for d in range(7, 20):
            i, = [j for j in range(1, 7)
                  if (2**j*v) % 9 == 1 + 3*((2**d*v) % 3)]
            y = (2**i*v-1)//3
            x = (2**(d-i)*y-1)//3
            w = (1,) + (0,)*(d-i-1) + (1,) + (0,)*(i-1)
            assert 0 < x < 2**d*v
            assert run(x, w)[-1] == v
            assert entrance(x) == days+d
            total += 1
    return total


if __name__ == '__main__':
    print("Residual injections", check_residuals(13))
    print("Shifted source swaps", check_swaps())
    print("Extended vetoes and recognized witnesses", *check_extended_veto(8, 8))
    print("Two-odd time corrections", check_extra_days())
