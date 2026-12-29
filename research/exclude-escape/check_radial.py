"""Exact finite checks for delayed starts and the change of measure."""

from collections import Counter
from fractions import Fraction
from itertools import product

from check_shape import visit


def delayed(m, n, b):
    two, three = Fraction(2), Fraction(3)
    pairs = []
    for y in range(2**m, 2 ** (m + 1)):
        pair = visit(y, b)
        if pair is not None:
            q, ell = pair
            pairs.append((y, q, ell, y * three**q / two**ell,
                          (y + 1) * three**q / two**ell))
    out = Counter()
    for x in range(2**n, 2 ** (n + 1)):
        hit = visit(x, b)
        if hit is None:
            continue
        q, ell = hit
        X = x + Fraction(1, 11)
        Z = X * three**q / two**ell
        direct = {y for y, _, _, a, c in pairs if a <= Z < c}
        indexed = set()
        for qy in {pair[1] for pair in pairs}:
            k = q - qy
            Y = X * three**k
            j = Y.numerator.bit_length() - Y.denominator.bit_length() - m
            if Y / two**j < 2**m:
                j -= 1
            Y /= two**j
            assert 2**m <= Y < 2 ** (m + 1)
            y = int(Y)
            if visit(y, b) == (q - k, ell - j):
                indexed.add(y)
        assert indexed == direct
        out["locations"] += 1
        out["partners"] += len(indexed)
        out["multiples"] += len(indexed) >= 2
        out["misses"] += not indexed
    return out


def change_of_measure():
    # A positive parent with four equally long cells including zero cells.
    for row in product(range(5), repeat=4):
        total = sum(row)
        if total:
            parent = Fraction(total, 4)
            retained = sum(Fraction(y, total) * parent / y
                           for y in row if y >= 1)
            assert 1 - retained == Fraction(row.count(0), 4)


if __name__ == "__main__":
    assert __debug__
    totals = Counter()
    for window in [(4, 6), (5, 7), (6, 9)]:
        for target in (1, 5, 7):
            totals.update(delayed(*window, target))
    assert all(totals[k] for k in ("locations", "partners", "multiples", "misses"))
    print(sorted(totals.items()))
    change_of_measure()
    print("Change of measure checked on all 624 nonzero rows")
