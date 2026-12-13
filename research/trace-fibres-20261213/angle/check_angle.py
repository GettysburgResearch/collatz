"""Exact counts for SIGNED and LAW. The comparison with a limit is descriptive."""

from collections import Counter
from fractions import Fraction
from math import erfc, sqrt


def land(a, n, d=0):
    """Return the elapsed time and the remaining odd numerator at depth d."""
    t = 0
    while n > d:
        n -= 1
        a += 3**n
        power = a & -a
        t += power.bit_length() - 1
        a //= power
    return t, a


def check_law(n):
    q = 3**n
    size = 2 * (q // 3)
    hits = []
    for a in range(1, 2*q, 2):
        if a % 3 and land(a, n)[1] == 1:
            hits.append(a % q)
    support = set(hits)
    assert len(support) == len(hits)
    mu = Fraction(len(hits), size)
    variance = mu * (1 - mu)
    assert variance
    # Sum of squared coefficients on characters factoring through 3^r.
    cumul = [mu**2]
    for r in range(1, n+1):
        buckets = Counter(u % (3**r) for u in hits)
        cumul.append(Fraction(sum(v*v for v in buckets.values()), size * 3**(n-r)))
    assert cumul[-1] == mu
    energy = [b-a for a, b in zip(cumul, cumul[1:])]
    assert min(energy) >= 0 and sum(energy) == variance
    mean_r = sum(r*w for r, w in enumerate(energy, 1)) / (n * variance)
    j = round(sqrt(n))
    joint = sum(((u << j) % q) in support for u in hits)
    covariance = (Fraction(joint, size) - mu**2) / variance
    return (size, len(hits), j, joint, float(mean_r), float(covariance),
            erfc(j/sqrt(8*n)))


def check_intervals(n):
    q = 3**n
    laws = [Counter(land(a, n) for a in range(b, b + q - 1, 2))
            for b in (1, q+2)]
    # The two samples omit exactly the odd point at the common boundary.
    m = (q - 1) // 2
    assert laws[0].total() == laws[1].total() == m
    return Fraction((laws[0]-laws[1]).total(), m)


def check_congruence():
    count = 0
    for n in range(1, 9):
        for a in range(1, 2*3**n, 2):
            for d in range(n+1):
                t, b = land(a, n, d)
                assert (a - (b << t)) % 3**d == 0
                for i in range(t):
                    if i == 0:
                        y, r = a, n
                    if y % 2:
                        r -= 1
                        y += 3**r
                    y //= 2
                assert (a, n) == (b, d) if not t else (y, r) == (b, d)
                count += 1
    return count


def check_coordinates():
    count = 0
    for r in range(2, 7):
        for p in range(1, r):
            q = 3**(r-p)
            for a in range(1, 2*3**r, 2):
                if a % 3 == 0:
                    continue
                base = a % q
                base += q * (1-base % 2)
                ell = (a-base) // (2*q)
                for j in range(1, 7):
                    y = (a << j) % 3**r
                    y += 3**r * (1-y % 2)
                    new = y % q
                    new += q * (1-new % 2)
                    diff = (base << j)-new
                    assert diff % q == 0 and (diff//q) % 2 == 1
                    assert ((y-new)//q - (ell << (j+1)) - diff//q) % 3**p == 0
                    count += 1
    return count


if __name__ == "__main__":
    print("landings", check_congruence(), "coordinate changes", check_coordinates())
    print("n size hits j joint mean_r/n correlation erfc interval_TV")
    for n in (4, 6, 8, 10, 12):
        size, hits, j, joint, mean_r, corr, predicted = check_law(n)
        print(n, size, hits, j, joint, *(f"{x:.6f}" for x in
              (mean_r, corr, predicted, float(check_intervals(n)))))
