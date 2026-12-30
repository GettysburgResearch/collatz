"""Finite trit-energy and buffer comparisons for Sparse.md."""

from fractions import Fraction
from functools import lru_cache
from itertools import product
from collections import defaultdict


@lru_cache(maxsize=None)
def row(totals, precision):
    """All b=2 blocks conditioned on their totals, uniform compositions."""
    mod = 3**precision
    counts = {0: 1}
    exponent = 0
    assert 2*len(totals) >= precision
    for i, total in enumerate(totals):
        if 2*i >= precision:
            break  # all higher terms vanish
        new = defaultdict(int)
        for g in range(1, total):
            add = (3**(2*i) * pow(2, -exponent-g, mod)
                   + 3**(2*i+1) * pow(2, -exponent-total, mod))
            for value, mass in counts.items():
                new[(value+add) % mod] += mass
        counts = new
        exponent += total
    return counts


def energy(totals, j, width):
    """Sum of squared primitive coefficients using differences of Parseval."""
    mod = 3**j
    counts = row(totals, j+width)
    total = sum(counts.values())
    parents = defaultdict(int)
    shorter = defaultdict(int)
    for x, mass in counts.items():
        parents[x % mod] += mass
        shorter[x % (mod*3**(width-1))] += mass

    def weighted_square(table):
        return sum(Fraction(p*p, parents[x % mod]) for x, p in table.items())
    return (3**(width-1) *
            (3*weighted_square(counts)-weighted_square(shorter))/total)


def check_buffers():
    comparisons = 0
    for width in (1, 2, 3):
        n, r, s = 1, 2, 2
        j = n+r+s
        units = 2*3**(width-1)
        greatest = Fraction(0)
        for pref, end1, end2 in product((3, 6, 14), (3, 6), (3, 5)):
            test = (pref,)+(2,)*5
            # Dummy fixed blocks above zero are not the law of X_r.
            # Isolate the test by shifting back the common tail translation,
            # which leaves energy unchanged at every precision.
            K = energy(test, j, width) / units
            suffix = energy((end1, end2), n, width)
            combined = [energy((pref, t, end1, end2), j, width)
                        for t in range(2, units+2)]
            assert max(combined) <= suffix
            average = sum(combined, Fraction()) / units
            # One full period of possible totals, supplied uniformly.
            assert average <= K*suffix
            if K*suffix:
                greatest = max(greatest, average/(K*suffix))
            comparisons += units
        print("B", width, "uniform buffer largest ratio", greatest)
    print("pointwise buffer comparisons", comparisons)


def check_cauchy():
    checks = 0
    for E in product((2, 3, 6), repeat=4):
        for j in range(1, 5):
            for width in (1, 2, 3, 4):
                J = energy(E, j, width)
                one = energy(E, j+width-1, 1)
                assert 0 <= one <= 2 and one**2 <= 2*J
                checks += 1
    print("one-trit comparisons including degenerate laws", checks)


if __name__ == "__main__":
    check_buffers()
    check_cauchy()
