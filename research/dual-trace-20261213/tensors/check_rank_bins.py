"""Finite checks for RANK_BINS.md. Run with Python 3.9 or later.

All calendar choices, trit sets, bins and fractional-rank orderings are
computed with integers or rational numbers. Complex sums in the replay are
floating point checks. No asymptotic estimates are inferred from them.
"""

from cmath import exp
from collections import defaultdict
from fractions import Fraction as F
from math import pi
from random import Random


def check(ok, msg):
    if not ok:
        raise AssertionError(msg)


def unit(t):
    return exp(2j * pi * t)


def setup(p, beta):
    n, q, target = 0, 1, p**beta.numerator
    while q**beta.denominator < target:
        n += 1
        q *= 3
    k_lim = q // (100 * p)
    # 2^u is inside the chosen interval, hence yields the same floors
    # as the prescribed midpoint in u. Compare actual arc lengths by ratios.
    cuts = sorted([F(1), F(2)] + [F(1 << (3**i).bit_length(), 3**i)
                                   for i in range(1, n+1)])
    _, j = max((y/x, -i) for i, (x, y) in enumerate(zip(cuts, cuts[1:])))
    phase = (cuts[-j] + cuts[1-j]) / 2
    B = [(int(phase * 3**i)).bit_length()-1 for i in range(n+1)]
    b = [y-x for x, y in zip(B, B[1:])]
    base = sum(3**(n-1-i) * pow(2, B[i]-B[-1], q)
               for i in range(n)) % q
    letters = []
    i = 0
    while i < n:
        l = 2 if b[i] == 1 and i+1 < n else 1
        if l == 2:
            check(b[i+1] == 2, "calendar")
        choices = (0, 1) if l == 1 else (0, 2, 5)
        d = (3**(n-i-l) * pow(2, B[i]-B[-1], q)) % q
        letters.append((d, choices))
        i += l
    return q, k_lim, b, base, letters


def points(p, q, b, base, letters):
    A = [base]
    for d, choices in letters:
        A = [(x+d*z) % q for x in A for z in choices]
    # Independently run all tag paths with inversion of each winding.
    rows = {(0, 0)}
    for i, wind in enumerate(b):
        rows = {((3*y+c) * pow(2, -wind, q) % q, c)
                for y, previous in rows for c in (1, 2)
                if i == 0 or b[i-1] != 1 or previous <= c}
    check(len(A) == len(set(A)) and set(A) == {y for y, _ in rows},
          "terminal residues")
    keep = []
    for x in sorted(A):
        if not keep or (x-keep[-1] >= 8*p and keep[0]+q-x >= 8*p):
            keep.append(x)
        else:
            check(min(x-keep[-1], keep[0]+q-x) < 8*p, "cover")
    return A, keep


def dyadic(l, r):
    while l < r:
        scale = 1 << ((r-l).bit_length()-1)
        if l:
            scale = min(scale, l & -l)
        yield l, scale
        l += scale


def decompose(p, k):
    band = 1 << (k.bit_length()-1)
    j = (k**p).bit_length()-1
    m = j - p * (band.bit_length()-1)
    t = F(k**p, 1 << j)
    b = ((k**(p*p)).bit_length()-1) % p
    check(0 <= m < p and 1 <= t < 2, "rank split")
    check(2**b <= t**p < 2**(b+1), "bin")
    return band, m, t, b, list(dyadic(m, m+p))


def evaluate(p, beta):
    q, K, winds, base, letters = setup(p, beta)
    A, keep = points(p, q, winds, base, letters)
    lists = defaultdict(list)
    masses = defaultdict(float)
    diag = 0.0
    for k in range(1, K):
        band, m, t, j, intervals = decompose(p, k)
        weight = unit((-k*base % q)/q)
        for d, choices in letters:
            weight *= sum(unit((-k*d*z % q)/q) for z in choices)
        masses[j] += abs(weight)
        coeff = sum(unit((-k*x % q)/q) for x in keep) * (1-k/K)
        if k <= 5 or (k+1) % 19 == 0:
            exact = sum(unit((-k*x % q)/q) for x in A)
            check(abs(weight-exact) <= 1e-10 * len(A), "product")
            # Verify the translated phases in (7) as rational p-th powers.
            for r in [0, p//2, p-1]:
                check(k**p * 2**r == band**p * 2**(r+m) * t, "translate")
        check([r for l, h in intervals for r in range(l, l+h)]
              == list(range(m, m+p)), "partition")
        for l, h in intervals:
            lists[band, l, h, j].append((t, k, coeff))
            diag += abs(coeff)**2
    cstat = 0
    pairs = 0
    for rows in lists.values():
        s = 0j
        peak = 0.0
        for _, _, c in sorted(rows):
            s += c
            peak = max(peak, abs(s)**2)
        cstat += peak
        pairs += len(rows) * (len(rows)-1)
    # Test kernel coverage on a full period of integer offsets near zero.
    for d in (0, 1, p, 4*p, 8*p, 12*p):
        gate = abs(sum(unit(h*d/q) for h in range(K))/K)**2
        expanded = (1+2*sum((1-k/K)*unit(k*d/q).real for k in range(1, K)))/K
        check(gate >= .5 and abs(gate-expanded) < 1e-10, "gate")
    print("p={} beta={} Q={} K={} N={} pruned={} B={:.6f} C={:.6f} "
          "diag={:.6f} ordered_pairs={}".format(
              p, beta, q, K, len(A), len(keep),
              sum(x*x for x in masses.values())/K**2,
              cstat/K**2, diag/K**2, pairs))


def checks():
    a, lam = F(52225, 100000), F(2284, 10000)
    beta = F(107, 50)
    check(1-beta*(1-a) == -F(22385, 10**6), "first diagonal")
    check(2*beta*lam-1 == -F(22448, 10**6), "permutation mean")
    beta = F(29, 10)
    check(1-beta*(1-a) == -F(385475, 10**6), "second diagonal")
    check(1+beta*a-F(253, 100) == -F(15475, 10**6), "low bands")
    for p in range(1, 125):
        for m in range(p):
            counts = defaultdict(int)
            for l, h in dyadic(m, m+p):
                check(l % h == 0, "dyadic")
                parent = (l//(2*h)) * (2*h)
                check(parent < m or parent+2*h > m+p, "maximal")
                counts[h] += 1
            check(max(counts.values()) <= 2, "multiplicity")
    rng = Random(3013)
    for _ in range(800):
        c, v = [[complex(rng.randrange(-4, 5), rng.randrange(-4, 5))
                 for _ in range(24)] for _ in range(2)]
        partial = [sum(c[:j]) for j in range(1, len(c)+1)]
        left = sum(x*y for x, y in zip(c, v))
        right = partial[-1]*v[-1] + sum(s*(u-w) for s, u, w
                                        in zip(partial, v, v[1:]))
        check(left == right, "Abel")
    print("Exact margins, 7750 dyadic decompositions and 800 Abel checks passed.")


if __name__ == "__main__":
    checks()
    for p in (113, 181):
        for beta in (F(107, 50), F(29, 10)):
            evaluate(p, beta)
