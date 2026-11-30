"""Exact prefix masks for the stationary affine Lebesgue decomposition."""

from collections import Counter
from fractions import Fraction
from itertools import product
import json


def require(test, message):
    if not test:
        raise ValueError(message)


def power(base, exponent):
    return Fraction(base) ** exponent


def tables(depth):
    """Map (odd count, cleared constant) to the chronological word."""
    result = {}
    for word in product((0, 1), repeat=depth):
        constant = 0
        grade = 0
        for t, bit in enumerate(word):
            constant = 3**bit * constant + bit * 2**t
            grade += bit
        require((grade, constant) not in result, "prefix map collision")
        result[grade, constant] = word
        modulus = 2**depth
        source = (-constant * pow(3**grade, -1, modulus)) % modulus
        for bit in word:
            require(source % 2 == bit, "cleared constant predicts wrong chronological word")
            source = (3**bit * source + bit) // 2
    return result


TABLES = [tables(depth) for depth in range(10)]


def matched(l, u, v, shift):
    k = l + u
    hits = {}
    for (qin, cin), win in TABLES[k].items():
        key = qin + v, power(3, v) * cin + power(2, l) * shift
        if key in TABLES[l]:
            wout = TABLES[l][key]
            require(wout not in hits.values(), "two source cells in one target cell")
            for initial in (Fraction(-7, 8), Fraction(5, 9), Fraction(17)):
                a = (power(3, qin) * initial + cin) / 2**k
                b = (power(3, key[0]) * initial + key[1]) / 2**l
                require(power(2, u) * power(3, v) * a + shift == b, "affine mismatch")
            hits[win] = wout
    return hits


def main():
    counts = Counter()
    counts["prefix_maps_and_binary_residues"] = sum(len(t) for t in TABLES)
    for l in (2, 3, 4):
        for u in (-2, -1, 0, 1, 2):
            for v in (-2, -1, 0, 1, 2):
                for numerator in range(-10, 11):
                    for divisor in (1, 3):
                        shift = Fraction(numerator, 2**l * divisor)
                        coarse = matched(l, u, v, shift)
                        fine = matched(l + 1, u, v, shift)
                        # In chronological order, refining the inner word prepends a bit.
                        expected = {(b,) + w: (b,) + vout for w, vout in coarse.items()
                                    for b in (0, 1)}
                        require(fine == expected, "common cells changed under refinement")
                        counts["affine_prefix_tables"] += 1
                        counts["matching_pairs_at_first_precision"] += len(coarse)
                        counts["missing_intersections"] += not coarse
                        counts["nontrivial_partial_intersections"] += bool(coarse) and (
                            len(coarse) < max(2**l, 2**(l+u)))
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
