"""Finite tests of clock alignment and the slope criterion. Python 3.11+."""
from functools import lru_cache
from fractions import Fraction
import sys


def iterate(x, t):
    q = 0
    for _ in range(t):
        a = x & 1
        q += a
        x = (3*x+a)//2 if a else x//2
    return x, q


def pred(v, a):
    t = (v << a)-1
    if t % 3 == 0 and t % 9:
        return t//3
    return None


def prepend(w, j):
    k = 0
    for _ in range(j):
        for a in range(1, 5):
            u = pred(w, a)
            if u is not None:
                w = u
                k += a
                break
        else:
            raise AssertionError("missing predecessor")
    return w, k


@lru_cache(None)
def prices(v, n):
    # Min clock c and max intercept V as functions of the canonical residue.
    if not n:
        return 0, Fraction(0)
    C, V = 4*n+1, Fraction(-1)
    for a in range(1, 3*n+2):
        y = pred(v, a)
        if y is None:
            continue
        c, u = prices(y % (3**n), n-1)
        C = min(C, c+a)
        V = max(V, (3*u+1)/(2**a))
    return C, V


def price(v, n):
    return prices(v % 3**(n+1), n)


def cheap(v, n):
    if n == 0:
        return v
    c = price(v, n)[0]
    return min(cheap(w, n-1) for a in range(1, c-n+2)
               if (w := pred(v, a)) is not None and price(w, n-1)[0]+a == c)


def raw(v, c, n):
    # All unit raw preimages with at most n odds. Initial even states allowed.
    stack = [(v, c, 0)]
    while stack:
        w, t, k = stack.pop()
        if not t:
            yield w, k
            continue
        stack.append((2*w, t-1, k))
        if k < n and (u := pred(w, 1)) is not None:
            stack.append((u, t-1, k+1))


def check(n):
    total = cone = same = mismatches = extra = 0
    example = None
    for v in range(1, 2*3**(n+1), 2):
        if not v % 3:
            continue
        total += 1
        c, V = price(v, n)
        m = cheap(v, n)
        assert iterate(m, c) == (v, n)
        B = [c-price(v, n-t)[0] for t in range(n+1)]
        assert all(1 <= i-j <= 4 for j, i in zip(B, B[1:]))
        good = all(3*B[t] <= 4*t for t in range(1, n))
        cone += good
        opt = (v-V)*(2**c)/(3**n)
        same += opt == m
        assert opt <= m and (not good or opt == m)
        # Stronger version with the weighted sum and b_0=1.
        num = sum(2**B[t] * 3**(n-t) for t in range(1, n))
        force = n == 1 or (B[1] == 1 and 9*num < 38*3**n-27*2**n)
        assert not force or opt == m
        extra += force and not good
        found = False
        for w, q in raw(v, c, n):
            j = n-q
            if w < 3**j*m:
                assert j > 0
                if example is None:
                    example = (v, m, c, j, w)
                z, k = prepend(w, j)
                assert iterate(z, k+c) == (v, n)
                assert z < m*(2**k) and k <= 4*j
                found = True
                break
        assert found == (opt < m)
        mismatches += found
        # Also test arbitrary launches with additional halvings, including
        # disproof at equal or smaller clocks, at the shorter depths.
        if n <= 5:
            for x, l in ((m, c), (4*m+1, c+2), (16*m+5, c+4)):
                if not x % 3:
                    continue
                assert iterate(x, l) == (v, n)
                bad = any(w < 3**(n-q)*x for w, q in raw(v, l, n))
                assert bad == (opt*2**(l-c) < x)
    print(n, total, same, mismatches, cone, extra, example, flush=True)


if __name__ == "__main__":
    for n in range(1, int(sys.argv[1]) + 1):
        check(n)
