"""Finite estimates of Residue.md. Python 3, standard library."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache
from math import factorial, log2, prod

SCALE = 16
PIN = 100
GLO = F(1584962, 10**6)
GHI = GLO + F(1, 10**6)


def log_bound(x, upper):
    """Rational brackets on binary logs using integer powers."""
    x = F(x)
    b = 2000
    e = (x.numerator**b).bit_length() - (x.denominator**b).bit_length()
    return F(e + (1 if upper else -1), b)


def singleton(z, slope, L, num, limit, partial=False):
    """The bound for unknown density z, excess at least slope*(density-z)."""
    t = F(num, 1000)
    other = 4 if partial else L
    assert log_bound((1-t**other)/(1-t), True) + slope*log_bound(t, True) < 0
    extra = (F(1, 2)-z if partial else 0)
    val = -((GHI-1)*log_bound(t, False) + z*log_bound(1-t, False)
            + extra*log_bound(1-t**4, False)
            + (1-z-extra)*log_bound(1-t**L, False))/GLO
    print("single", L, z, float(val))
    assert val < F(limit, 10000)


def successors(p, L, n, a):
    """All possible schedules starting in odd-state residue a."""
    if n <= 0:
        yield ()
        return
    b = (3*a+1) % p
    for g in range(1, 1+(L if b else 1)):
        b = (b+p*(b % 2))//2
        for later in successors(p, L, n-g, b):
            yield ((g, b),) + later


def parse(x, n, a, L, schedule):
    """Parse n fresh positions. Return odd count and next state, or None."""
    j = 0
    while n > 0:
        if x % 2:
            g, a = schedule[j]
            j += 1
            x = 3*x+1
        else:
            g = L if a else 1
        if x % (1 << min(n, g)):
            return None
        x >>= g
        n -= g
    return j, L*a-n


def masks(p, L, n):
    assert pow(2, L, p) == 1 and all(pow(2, j, p) != 1 for j in range(1, L))
    for a in range(p):
        for f in range(L):
            for w in successors(p, L, n-f, a):
                labels = [parse(x, n-f, a, L, w)
                          for x in range(1 << max(n-f, 0))]
                yield (a*L+f, labels)


@lru_cache(None)
def cubes(Q, support, r):
    """Directions up to permutation and sign, with multiplicity."""
    out = []
    for ds in combinations_with_replacement(range(Q//2+1), r):
        starts = [(x,) for x in support]
        for d in ds:
            starts = [row+other for row in starts
                      for other in [tuple((t+d) % Q for t in row)]
                      if all(y in support for y in other)]
            if not starts:
                break
        if starts:
            mult = factorial(r)//prod(factorial(c) for c in Counter(ds).values())
            mult *= 2**sum(2*d % Q != 0 for d in ds)
            out.append((mult, starts))
    return out


def box(weights, terms, s):
    return sum(m*sum(prod(weights[x] for x in row) for row in starts)**s
               for m, starts in terms)


def propose(cases, size, r, s, a):
    """Heuristic search for potentials. Acceptance uses exact integers later."""
    V = [0.]*size
    d = s << r
    for _ in range(36):
        new = [-float("inf")]*size
        for k, tags, terms in cases:
            weights = [0. if t is None else 2**((a*t[0]/PIN+V[t[1]])/d)
                       for t in tags]
            new[k] = max(new[k], log2(box(weights, terms, s)))
        V = [.05*v+.95*(b-new[0]) for v, b in zip(V, new)]
    return [round(v*PIN) for v in V]


@lru_cache(None)
def upper(e, d):
    """Round 2^(SCALE+e/d) up. Verify independently of the proposal."""
    t = int(2**(SCALE+e/d)) + 1
    assert t > 0 and t**d >= 1 << max(0, d*SCALE+e)
    return t


def check(p, L, n, tilts, bounds, single, coeffs, denom):
    total = single*coeffs[0]
    for r, a in enumerate(tilts, 1):
        s = 3 if r == 1 else 2
        cases = [(k, lab, cubes(len(lab), tuple(x for x, t in enumerate(lab)
                                               if t is not None), r))
                 for k, lab in masks(p, L, n)]
        V = propose(cases, p*L, r, s, a)
        high = 0
        for k, lab, terms in cases:
            w = [0 if t is None else upper(a*t[0]+V[t[1]]-V[k], PIN*(s << r))
                 for t in lab]
            high = max(high, box(w, terms, s))
        c = (log_bound(high, True) - SCALE*(s << r))/n - F(a, PIN)/GHI
        print("box", p, len(cases), r, high, float(c), flush=True)
        assert c < F(bounds[r-1], 1000)
        total += bounds[r-1]*10*coeffs[r]
    print("pressure", p, float(F(total, 10000*denom)))
    assert total < 4995*denom


def main():
    assert 2**1584962 < 3**1000000 < 2**1584963
    singleton(F(1, 4), 4, 7, 616, 4996)
    singleton(F(1, 5), 5, 5, 587, 4985)
    singleton(F(1, 5), 5, 20, 636, 4750, True)
    singleton(F(1, 6), F(3, 2), 3, 519, 5760)
    singleton(F(1, 3), 3, 18, 636, 5490)
    check(7, 3, 4, [215, 206, 250], [1990, 1840, 2100], 5760,
          [34, 5, 3, 6], 96)
    check(19, 18, 3, [46, 39], [1950, 1820], 5490,
          [8, 1, 3], 24)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    main()
