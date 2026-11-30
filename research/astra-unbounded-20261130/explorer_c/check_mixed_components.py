"""Exact finite replay of the mixed-component first-entry word identity."""

from fractions import Fraction
from itertools import product
import json


def inverse(word, endpoint):
    value = Fraction(endpoint)
    for bit in reversed(word):
        if bit:
            value = (2 * value - 1) / 3
        else:
            value *= 2
    return value


def signed_even_count(magnitude):
    original = magnitude
    seen = set()
    count = 0
    while magnitude not in seen and len(seen) < 1000:
        if magnitude == 1:
            assert original <= 2**count
            return count
        seen.add(magnitude)
        if magnitude % 2:
            magnitude = (3 * magnitude - 1) // 2
        else:
            magnitude //= 2
            count += 1
    return None


def main():
    max_length = 7
    roots = [(m, k) for m in range(1, 36) if (k := signed_even_count(m)) is not None]
    rows = 0
    classes = 0
    weights = {}
    for t in range(1, max_length + 1):
        total = Fraction()
        for prior in product((0, 1), repeat=t - 1):
            word = (*prior, 1)
            q = sum(word)
            modulus = 3**q
            weight = Fraction(3**q, 2**t)**2
            total += weight / modulus
            for m, k in roots:
                # Repeated inversions and the affine endpoint congruence are
                # independent tests. The eligible class is tested at all lifts.
                offset = inverse(word, 0)
                scale = Fraction(2**t, modulus)
                answer = (
                    (m * 2**t - int(offset * modulus))
                    * pow(2**(t + k), -1, modulus)
                ) % modulus
                candidates = [answer] if answer % 3 else []
                residues = [
                    c for c in range(modulus)
                    if c % 3 and ((c * 2**k - m) * 2**t + int(offset * modulus)) % modulus == 0
                ]
                assert residues == candidates
                assert len(residues) == int(m % 3 != 1)
                for c in residues:
                    for lift in (c, c + modulus):
                        target = lift * 2**k - m
                        actual = inverse(word, target)
                        companion = inverse(word, -m)
                        assert actual.denominator == 1
                        assert companion.denominator == modulus
                        assert actual == companion + scale * 2**k * lift
                classes += len(residues)
                rows += 1
        assert total == Fraction(3, 4)  # R_2=1 at every free length
        weights[str(t)] = str(total)
    return {"length_limit": max_length, "signed_roots": len(roots),
            "root_word_rows": rows, "eligible_unit_classes": classes,
            "first_entry_sums_before_unit_normalization_at_p_2": weights}


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
