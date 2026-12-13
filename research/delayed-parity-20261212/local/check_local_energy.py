"""Finite identities in LOCAL_ENERGY (3) and (10)."""

from cmath import exp, pi
from collections import Counter
from fractions import Fraction


def words(length):
    """Return the grade and intercept in chronological word order."""
    result = [(0, 0)]
    for j in range(length):
        result = [(q + bit, 3**bit * c + bit * 2**j)
                  for q, c in result for bit in (0, 1)]
    return result


def control(length):
    d = 2**length
    pairs = words(length)
    short = words(length - 1)
    counts = Counter(((e - c) % (2 * d))
                     for q, c in pairs for p, e in pairs if p == q)
    inner = Counter(((e - c) % d)
                    for q, c in short for p, e in short if p == q)
    for a in range(d):
        assert counts[2 * a] == 2 * inner[a]
    assert counts[0] == d
    assert counts[d] == 0

    # Each summand in (3) is the energy for one grade.
    weights = []
    roots = [exp(2j * pi * t / d) for t in range(d)]
    for t in range(d):
        sums = [0j] * length
        for q, c in short:
            sums[q] += roots[t * c % d] / len(short)
        weights.append(sum(abs(s) ** 2 for s in sums))
    for i in (0, 1):
        assert abs(sum(weights[i::2]) - 1) < 1e-12
    for a in range(d):
        mass = sum(v * roots[a * t % d] for t, v in enumerate(weights)) / 2
        assert abs(mass - counts[2 * a] / d) < 1e-12

    # Diagonal character identity at torsion of order dividing d.
    for j in range(6):
        scale = 3**j
        for u in range(-11, 12):
            for a in (0, 1, d // 2, d - 1):
                x = Fraction(a * u, d * scale)
                trit_part = Fraction((a * u * pow(d, -1, scale)) % scale,
                                     scale)
                y = Fraction(a * u * pow(scale, -1, d), d)
                assert (x - trit_part - y).denominator == 1


if __name__ == "__main__":
    for level in range(1, 10):
        control(level)
    print("LOCAL_ENERGY dyadic overlaps and residue laws through 9 bits passed")
