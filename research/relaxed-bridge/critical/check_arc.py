"""Exact checks for Arc (1),(12), Flux (2),(6) on finite data."""

from collections import defaultdict
from fractions import Fraction as Q


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


def S(x):
    v = 3*x+1
    return v//(v & -v)


def energy(a):
    return sum(v*v for v in a.values())


def polynomial():
    size = 420
    raw = {i: Q(1, i) for i in range(3, size+1)}
    a = raw.copy()
    merges = 0
    for n in range(30):
        direct = defaultdict(Q)
        for x, v in raw.items():
            y = x
            for _ in range(n):
                y = T(y)
            if y > 2:
                direct[y] += v
        assert dict(direct) == a
        # Coefficients of F_{n+1}(z^2), before removing the factor 2
        # from every exponent.  Build the two parity projections explicitly.
        step = defaultdict(Q)
        for i, v in a.items():
            step[i] += v * (1+(-1)**i)/2
            step[3*i+1] += v * (1-(-1)**i)/2
        step[4] -= a.get(4, 0)
        assert all(not v or (i % 2 == 0 and i >= 6) for i, v in step.items())
        b = {i//2: v for i, v in step.items() if v}
        collisions = [v*a[3*x+1] for x, v in a.items()
                      if x % 2 and 3*x+1 in a]
        assert energy(b)-energy(a) == 2*sum(collisions)-a.get(4, Q(0))**2
        merges += len(collisions)
        a = b
    assert merges > 0
    print("30 polynomial and energy updates with", merges, "merges")


def odd_flow():
    checks = 0
    for k in range(2, 9):
        X = 2**k
        for r in (2, 8, 13):
            # Truncate the incoming term by valuation, keeping all outgoing sites.
            incoming = defaultdict(Q)
            for a in range(1, r+1):
                for y in range(3, X, 2):
                    if ((1 << a)*y-1) % 3 == 0:
                        x = ((1 << a)*y-1)//3
                        assert x > 1 and S(x) == y
                        incoming[y] += Q(1, x)
                        checks += 1
            mass = sum(incoming.values())-sum(Q(1, x) for x in range(3, X, 2))
            flux = Q(0)
            for x in range(3, (X << r)//3+1, 2):
                y = S(x)
                a = ((3*x+1)//y).bit_length()-1
                if y > 1 and a <= r and y < X:
                    if x >= X:
                        flux += Q(1, x)
                elif x < X:
                    flux -= Q(1, x)
            assert mass == flux
    print("21 finite cutoff identities with", checks, "odd inverse pairs")


if __name__ == "__main__":
    polynomial()
    odd_flow()
