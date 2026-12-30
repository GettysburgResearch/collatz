"""Exact local identities from Aperiodic, Windows and WindowScales."""
from fractions import Fraction
from itertools import combinations, product

from check_branches import competitor, h, trit


A = Fraction(3, 2)


def valuation(x, p):
    assert x != 0
    if x.denominator != 1:
        return valuation(x.numerator, p)-valuation(x.denominator, p)
    n = abs(int(x))
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def letters():
    cases = accepted = 0
    for m in range(12):
        k = m+1
        for first in [False, True]:
            if first and m < 2:
                continue
            z = -1 + (A**m/2 if first else A**k)
            for word in product([0, 1], repeat=k):
                # 0 denotes E and 1 denotes U.
                if first and word[:2] != (0, 0):
                    continue
                cases += 1
                x = z
                for digit in word:
                    x = (2*x-digit)/(3**digit)
                    if x.denominator % 3 == 0:
                        break
                else:
                    e = word.count(0)
                    d = sum(Fraction(2**(k-i-1), 3**sum(word[i+1:]))
                            for i, digit in enumerate(word) if not digit)
                    assert 0 <= d <= 2**e-1
                    assert x+1 == 3**(e-int(first))-d
                    assert x.denominator == 1 and 0 <= x <= 3**k
                    accepted += 1
    assert 4*(-1+A/2) == -1
    print(f"Template cuts, tested {cases}, legal {accepted}")


def odd_lift(x, r):
    v = trit(x, 3**r)
    return v if v % 2 else v+3**r


def change():
    cases = 0
    for d0, d1, d2 in [(1, 2, 4), (2, 4, 9), (2, 5, 15), (5, 17, 21)]:
        for z in range(9):
            y = [Fraction(z)]
            for i in range(1, d2+2):
                g = 2 if i in (d0, d1, d2) else 1
                y.append((3*y[-1]+1)/(2**g))
            t = d2-d1
            f = [-1 + A**l*3*(y[d1]+1) for l in range(t+1)]
            assert f[t] == 4*y[d2+1]
            for l in range(t+1):
                q = 3**(d1-d0+l+1)
                assert trit(f[l]+1-A**(l+1), q) == 0
            for r in range(1, 6):
                d = odd_lift(y[d2], r)
                assert 2*competitor(r, d, 2) == competitor(r, odd_lift(2*d, r), 1)
                d = odd_lift(y[d2+1], r)
                assert 4*competitor(r, d, 1) == h(r, 4*d)
                for s in range(min(t, r)+1):
                    parts = sum(A**q*competitor(r-q, odd_lift(f[t-q], r-q), 1)
                                for q in range(s))
                    parts += A**s*h(r-s, odd_lift(f[t-s], r-s))
                    assert parts == h(r, 4*d)
                    cases += 1
    print(f"Shortenings and retrace splits checked {cases}")


def step(x, bit):
    return (3**bit*x+bit)/2


def cycle(w):
    b = 0
    for i, digit in enumerate(w):
        b = 3**digit*b+(1 << i)*digit
    return Fraction(b, 2**len(w)-3**sum(w))


def windows(x, bits, alpha):
    n = len(bits)
    for a in range(n):
        for p in range(1, 5):
            if a+2*p > n:
                continue
            w = bits[a:a+p]
            b = a
            while b < n and bits[b] == w[(b-a) % p]:
                b += 1
            if b-a < 2*p:
                continue
            q = cycle(w)
            z = (x[a]-q)*alpha[a]
            assert z
            for j in range(a, b):
                assert q.numerator % 2 == bits[j]
                q = step(q, bits[j])
                assert abs(q) <= 3**p
                assert q.denominator <= 3**p
                assert z == (x[j+1]-q)*alpha[j+1]
            assert valuation(z, 2) >= b
            yield a, b, p, z


def budget():
    count = hinges = 0
    for launch in [7, 27, 97, 871, 6171, 77031, 2**60-1]:
        states, bits, alpha, odd = [launch], [], [Fraction(1)], [0]
        for _ in range(160):
            x = states[-1]
            digit = x % 2
            y = (3**digit*x+digit)//2
            if y in states:
                break
            states.append(y)
            bits.append(digit)
            alpha.append(2*alpha[-1]/3**digit)
            odd.append(odd[-1]+digit)
        opts = list(windows(states, bits, alpha))
        # Select at most one window per starting date.
        opts = list({w[0]: w for w in reversed(opts)}.values())[::-1]
        for family in combinations(opts[::3], 3):
            if any(y[0] < x[1] for x, y in zip(family, family[1:])):
                continue
            vals = [w[3] for w in family]
            diff = [vals[0]]+[y-x for x, y in zip(vals, vals[1:])]
            assert sum(diff) == vals[-1]
            for i, (a, b, p, value) in enumerate(family):
                assert valuation(value, 3) >= -odd[a]-p
                if i == 0:
                    continue
                left, end, lp, prev = family[i-1]
                lim = max(alpha[end:a+1])
                assert abs(value-prev) <= lim*(a-end+2*3**max(lp, p))
                if valuation(prev, 2) >= a+8*max(lp, p) and b-a >= 8*max(lp, p):
                    assert bits[left:b-lp] == bits[left+lp:b]
                    hinges += 1
            if not all(valuation(x, 2) < valuation(y, 2) for x, y
                       in zip(vals, vals[1:])):
                continue
            assert all(sum(s) for k in range(1, 4) for s in combinations(diff, k))
            assert all(valuation(v, 2) == valuation(diff[i+1], 2)
                       for i, v in enumerate(vals[:-1]))
            count += 1
    assert count
    print(f"Three-window valuation and sum-form tests {count}")


if __name__ == "__main__":
    letters()
    change()
    budget()
