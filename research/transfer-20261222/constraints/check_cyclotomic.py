"""Small exact checks of the universal polynomial divisor from CYCLOTOMIC.md."""
from fractions import Fraction as F
from functools import cache
from math import log2, pi


def divide(p, q):
    """Divide sparse integer polynomials, requiring monic divisor and zero remainder."""
    p = dict(p)
    d = max(q)
    assert q[d] == 1
    result = {}
    for n in range(max(p), d-1, -1):
        top = p.get(n, 0)
        if top:
            result[n-d] = top
            for k, c in q.items():
                p[n-d+k] = p.get(n-d+k, 0) - c * top
    assert not any(p.values())
    return result


@cache
def cyclotomic(l):
    out = {l: 1, 0: -1}
    for d in range(1, l):
        if l % d == 0:
            out = divide(out, cyclotomic(d))
    return out


def poly_det(n, Y, modes):
    seq = [{0: Y}]
    for t in range(1, 2*n):
        a = seq[-1].copy()
        a[0] = a.get(0, 0) - sum(c * z**t for c, z in modes)
        seq.append({k+t: v for k, v in a.items() if v})
    # Expansion along the first i rows, keyed by subset of selected columns.
    old = {0: {0: 1}}
    for i in range(n):
        new = {}
        for mask, p in old.items():
            for j in range(n):
                if (mask >> j) & 1:
                    continue
                sign = (-1)**((mask >> j).bit_count())
                part = new.setdefault(mask | (1 << j), {})
                for s, x in seq[1+i+j].items():
                    c = sign * x
                    for t, y in p.items():
                        part[s+t] = part.get(s+t, 0) + c * y
        old = new
    return {k: v for k, v in old[(1 << n)-1].items() if v}


def check(n, Y, modes):
    H = poly_det(n, Y, modes)
    assert H
    degree = max(H)
    d = len(modes)
    divisors = []
    for l in range(1, n+1):
        e = sum(max(0, n-l*(k+d*((k+1)//2))) for k in range(1, n+1))
        weights = sorted([k for k in range(n) for _ in range(l)] +
                         [2*k for k in range(n) for _ in range(l*d)])
        assert e == sum(weights[:n])
        for _ in range(e):
            H = divide(H, cyclotomic(l))
        if e:
            divisors.append((l, e))
    print("N", n, "modes", d, "degree", degree, "factors", divisors,
          "quotient degree", max(H))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    for Y, modes in [
        (3, [(1, 2)]),
        (5, [(1, 1)]),  # Resonance in the specialization
        (-2, [(3, 2), (5, 3)]),
        (3, [(-1, 2), (1, 1), (-3, 3)]),
        (2, [(1, 1), (1, 2), (-1, 3), (1, 4)]),
    ]:
        check(10, Y, modes)
    assert 2**19 < 3**12 and 3**17 < 2**27
    gap = lambda g, c: 18*F(7, 54) + 16*g*(F(9, 96)+c) - F(2, 3)*(16*g-18)
    assert gap(F(19, 12), 0) < 0
    assert gap(F(27, 17), (F(1, 16)+F(1, 25))/10) > 0
    # Numerical examples only. Sign certificates above use strict rational bounds.
    for d in range(1, 6):
        b = (2*d+1)/(6*d*d)
        e = (2*d+3)/(6*(d+1)**2)
        c = sum(1/(k+d*((k+1)//2))**2 for k in range(1, 1_000_001))/pi**2
        cutoff = lambda x: log2(3)*(2/3-e-x)/(2/3+b)
        print("d", d, "old %.5f" % cutoff(0), "new %.5f" % cutoff(c))

