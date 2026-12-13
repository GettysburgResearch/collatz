"""Finite exact controls for QUADRATIC_EXTENSION.md. Python 3.11."""

from fractions import Fraction as F
from itertools import product


def recurrence(values):
    """Berlekamp-Massey over Q, ascending polynomial coefficients."""
    c, b = [F(1)], [F(1)]
    order = 0
    shift = 1
    last = F(1)
    for n, _ in enumerate(values):
        gap = sum(v*values[n-i] for i, v in enumerate(c))
        if not gap:
            shift += 1
            continue
        old = c[:]
        c += [F(0)]*max(0, len(b)+shift-len(c))
        for i, v in enumerate(b):
            c[i+shift] -= gap*v/last
        if 2*order <= n:
            order = n+1-order
            b, last, shift = old, gap, 1
        else:
            shift += 1
    assert len(c) == order+1
    p = c[::-1]
    assert p[-1] == 1
    assert all(not sum(u*t for u, t in zip(p, values[i:]))
               for i in range(len(values)-order))
    return p


def extend(g, p):
    """Check both quadratic propagation and return of the d-vector."""
    d = len(p)-1
    assert p[0] and d and len(g)-1 >= d*(d+1)//2
    seq = list(g)
    limit = 2**(d-1)
    while len(seq) < d+2*limit+5:
        seq.append(-sum(u*t for u, t in zip(p, seq[-d:])))
    assert all(v in (u, 3*u) for u, v in zip(seq, seq[1:]))
    h = next(h for h in range(1, limit+1)
             if all(seq[h+i]*seq[0] == seq[h]*seq[i] for i in range(d)))
    assert all(seq[h+i]*seq[0] == seq[h]*seq[i] for i in range(len(seq)-h))
    return h


def binary_test():
    tested = propagated = 0
    for d in range(1, 5):
        n = d*(d+1)//2
        for word in product([1, 3], repeat=n):
            g = [1]
            for v in word:
                g.append(g[-1]*v)
            p = recurrence(g)
            if len(p) <= d+1 and p[0]:
                extend(g, p)
                propagated += 1
            tested += 1
    return tested, propagated


def trajectory(x, n):
    xs, g, f = [x], [1], []
    for _ in range(n):
        f.append(g[-1] if x % 2 == 0 else 0)
        g.append(g[-1]+2*f[-1])
        x = (3*x+1)//2 if x % 2 else x//2
        xs.append(x)
    y = [u*(v+1) for u, v in zip(g, xs)]
    assert all(2*y[t+1] == 3*(y[t]+f[t]) for t in range(n))
    return xs, g, f


def launch_test():
    n = 120
    passed = shifted = 0
    for x in range(1, 193):
        xs, g, _ = trajectory(x, n)
        p = recurrence(g)
        r = len(p)-1
        if r*(r+1) > 2*n or 2**n <= (x+1)*12**r:
            continue
        j = next(i for i, u in enumerate(p) if u)
        h = extend(g[j:], p[j:])
        assert h <= 2**(r-1)
        assert trajectory(xs[j], h)[0][-1] == xs[j]
        passed += 1
        shifted += j != 0
    # The size hypothesis cannot be dropped.
    xs, g, _ = trajectory(2**n-1, n)
    assert xs[0] % 3 == 0 and xs[1] % 3 != 0
    assert recurrence(g) == [-1, 1]
    return passed, shifted


def rank_mod(rows, p=1000000007):
    """Reduction mod a prime gives a rational rank lower bound."""
    pivots = {}
    for row in rows:
        v = [x % p for x in row]
        for i, a in enumerate(v):
            if not a:
                continue
            if i not in pivots:
                inv = pow(a, -1, p)
                pivots[i] = [t*inv % p for t in v]
                break
            for k in range(i, len(v)):
                v[k] = (v[k]-a*pivots[i][k]) % p
    return len(pivots)


def local_test():
    tests = largest = injection = 0
    jobs = [(x, 100) for x in range(1, 2000, 3)]
    jobs += [(2**b+2**(b//2)+v, 2*b)
             for b in (20, 40, 70, 100, 130) for v in range(1, 38, 4)]
    for x, n in jobs:
        xs, g, f = trajectory(x, n)
        odds = [i for i in range(n) if xs[i] % 2]
        ell = 0
        while 3**ell < xs[-1]+1:
            ell += 1
        k = ell-1-(3**ell > xs[-1]+1)
        if k < 1 or len(odds) < ell+k+1:
            continue
        s = odds[-ell-k-1]
        a = min(k, s)
        if not a:
            continue
        matrix = [[f[t-i] for i in range(a)] for t in range(s, n)]
        rank = rank_mod(matrix)
        # Exponentiate (5) to avoid floating point logs.
        assert 3**(a*k-a*(a-1)//2)*2**rank <= 3**((k+1)*rank)
        if k <= 3 and injection < 40:
            outputs = set()
            for u in product(*(range(3**(k-i)) for i in range(a))):
                q = [v*3**i for i, v in enumerate(u)]
                image = tuple(sum(c*v for c, v in zip(row, q)) for row in matrix)
                assert image not in outputs
                outputs.add(image)
                for t, out in enumerate(image, s):
                    assert out % g[t] == 0
                    assert 0 <= 2*out < 3**(k+1)*g[t]
            assert len(outputs) == 3**(a*k-a*(a-1)//2)
            injection += 1
        tests += 1
        largest = max(largest, a)
    assert tests and largest >= 10 and injection
    return tests, largest, injection


if __name__ == "__main__":
    print("binary words, propagated", binary_test())
    print("periodicity certificates, shifted", launch_test())
    print("local ranks, maximum width, exhaustive injections", local_test())
