"""Exact local checks for LAG_MOMENTS.md and optional numerical phase scans."""

import argparse
from fractions import Fraction as Q
from itertools import product
from math import expm1, fsum, log, log2


def check(ok, name):
    if not ok:
        raise ArithmeticError(name)


def powers():
    # Bounds for log_2(3) by integer comparison, then interval arithmetic.
    lo, hi = Q(1584962, 10**6), Q(1584963, 10**6)
    check(2**1584962 < 3**1000000 < 2**1584963, "log_2(3)")
    a = 4 - lo - 3/hi
    eta0 = Q(19, 3) - 5*hi/3 - 9/(2*lo)
    eta1 = Q(19, 3) - 5*lo/3 - 9/(2*hi)
    q = Q("1.9147")
    check(a < Q(".52225") and Q(".52225")*q < 1, "prefix")
    check(Q(".852") < eta0 < eta1 < Q(".85255"), "entropy")
    check(1 - eta1*(3-q) > Q(".074727"), "constant")
    # Every margin is affine in w, so it suffices to check the endpoints.
    for w in [Q(0), Q(".47")]:
        t = Q(".0745") + Q(".852")*w
        check(t - w > Q(".0049"), "arc")
        check(3*t - w - (2-q) >= Q(".1382"), "fourth mean")
        check(2*t - (2-q) >= Q(".0637"), "fourth variance")
        check(18*(t-w) - (2-q) >= Q(".00362"), "twentieth")


def sweep(phases, r, exact):
    """Integral of the centered fourth power for equal radii below 1/2."""
    zero = Q(0) if exact else 0.
    mean = 2*r*len(phases)
    changes = {}
    initial = 0
    for x in phases:
        left = (x-r) % 1
        right = (x+r) % 1
        changes[left] = changes.get(left, 0)+1
        changes[right] = changes.get(right, 0)-1
        initial += left > right
    last, count, terms = zero, initial, []
    for t in sorted(changes):
        terms.append((t-last)*(count-mean)**4)
        count += changes[t]
        last = t
    terms.append((1-last)*(count-mean)**4)
    check(initial == count, "circle closure")
    return sum(terms) if exact else fsum(terms)


def sweep_test():
    # All endpoints on the m-grid. Compare the sweep to all midpoint counts.
    m = 8
    for a, b, c in product(range(m), repeat=3):
        phases = [Q(x, m) for x in (0, a, b, c)]
        for k in (1, 2, 3):
            r = Q(k, m)
            counts = [sum(min((t-x) % 1, (x-t) % 1) <= r for x in phases)
                      for t in (Q(2*j+1, 2*m) for j in range(m))]
            mean = Q(sum(counts), m)
            exact = sum((n-mean)**4 for n in counts)/m
            check(sweep(phases, r, True) == exact, "fourth moment")


def incidence_test():
    # Use a 32-grid, repeated phases, wraparound and nonuniform integer weights.
    m, r, T = 32, 2, 6
    gaps = [31, 0, 0, 0, 1, 1, 1, 10, 10, 10, 11, 11, 11, 18]
    second = [(0, 2), (10, 3), (11, 1), (18, 4), (30, 1)]

    def near(a, b, radius):
        return min((a-b) % m, (b-a) % m) <= radius

    edges = [sum(near(g, h, r//2) for g in gaps) for h, _ in second]
    selected = sum(n for n in edges if n >= T)
    rows = [(sum(near(g, x, r) for g in gaps),
             sum(weight for h, weight in second if near(h, x, r)))
            for x in range(m)]
    mu, nu = [Q(sum(col), m) for col in zip(*rows)]
    check(selected == 19 and 2*mu <= T, "test parameters")
    high = sum(F*B for F, B in rows if F >= T)
    check(high >= (r+1)*selected, "covered edges")
    M4 = sum((F-mu)**4 for F, B in rows)
    V = sum((B-nu)**2 for F, B in rows)
    excess = max(Q(0), high - 16*nu*M4/T**3)
    check(excess**2*T**2 <= 16*V*M4, "high occupancy bound")


def scan(p):
    # Floating point experiment only. expm1 avoids cancellation for g/p small.
    if p < 9:
        raise ValueError("scan requires p >= 9")
    maximum = (-1., 0, 0)
    G = 8
    while G < p:
        phases = [(p*log2(expm1(log(2)*g/p))) % 1
                  for g in range(G, min(p, 2*G))]
        j = 3
        while 2**j <= G:
            r = 2.**(-j)
            ratio = sweep(phases, r, False)/(r*G)**2
            maximum = max(maximum, (ratio, G, j))
            j += 1
        G *= 2
    v, G, j = maximum
    print(f"EMPIRICAL p={p}   max={v:.9f}   G={G}   r=2^(-{j})")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--scan", nargs="+", type=int, default=[])
    args = parser.parse_args()
    powers()
    sweep_test()
    incidence_test()
    print("PASS  exact exponent, incidence and circle sweep checks")
    for p in args.scan:
        scan(p)


if __name__ == "__main__":
    main()
