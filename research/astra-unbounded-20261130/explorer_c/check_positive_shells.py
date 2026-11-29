"""Replay positive boundary gates, complete unit classes, and tower flux."""

from fractions import Fraction
from itertools import product
import json


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def positive_gates(n=1749, steps=12, inverse_depth=17):
    """All sampled gates are actual integral inverses of a positive prefix."""
    gates = set()
    value, odds = n, 0
    for i in range(steps + 1):
        layer = [(value, 0)]
        for t in range(inverse_depth + 1):
            following = []
            for y, q in layer:
                r = q - odds
                if 0 <= r <= 4:
                    gates.add((r, y, t - i))
                following.append((2 * y, q))
                if y % 3 == 2:
                    following.append(((2 * y - 1) // 3, q + 1))
            layer = following
        odds += value % 2
        value = shortcut(value)
    return gates


def numerator(word):
    c = 0
    for i, bit in enumerate(word):
        if bit:
            c = 3 * c + 2**i
    return c


def mod_fraction(x, modulus):
    return x.numerator * pow(x.denominator, -1, modulus) % modulus


def inverse_word(word, target):
    x = Fraction(target)
    for bit in reversed(word):
        x = (2 * x - 1) / 3 if bit else 2 * x
    return x


def main():
    gates = positive_gates()
    selected = []
    # Cover both signs of the dyadic exponent when present, and all trits.
    for r in range(5):
        rows = sorted((y, a) for d, y, a in gates if d == r)
        for residue in range(3):
            candidates = [(y, a) for y, a in rows if y % 3 == residue]
            candidates.sort(key=lambda pair: (pair[1], pair[0]))
            if candidates:
                for y, a in {candidates[0], candidates[-1]}:
                    selected.append((r, y, a))
    assert set(r for r, _, _ in selected) == set(range(5))
    assert {y % 3 for _, y, _ in selected} == {0, 1, 2}
    assert min(a for _, _, a in selected) < 0 < max(a for _, _, a in selected)
    counts = [0, 0]
    total_words = 0
    for r, y, a in selected:
        scale = Fraction(2)**a
        for t in range(1, 7):
            conditional_sum = Fraction()
            for prefix in product((0, 1), repeat=t - 1):
                word = prefix + (1,)
                q = sum(word)
                modulus = 3**q
                c = numerator(word)
                factor = mod_fraction(2**t * scale, modulus)
                legal = [
                    u for u in range(modulus) if u % 3
                    and (2**t * y + factor * u - c) % modulus == 0
                ]
                assert len(legal) == int(y % 3 != 2)
                counts[bool(legal)] += 1
                for u in legal:
                    physical = inverse_word(word, y)
                    mixed = inverse_word(word, y + scale * u)
                    assert physical.denominator == modulus
                    assert mixed.denominator % 3 != 0
                    assert mixed - physical == Fraction(2**t, modulus) * scale * u
                    conditional_sum += Fraction(3, 2 * modulus) * Fraction(modulus, 2**t)**2
                total_words += 1
            assert conditional_sum == (Fraction(9, 8) if y % 3 != 2 else 0)
    flux = {}
    for y in range(3):
        # Each geometric sequence repeats after two powers of 2 modulo 3.
        eligible = Fraction(4, 3) * sum(
            Fraction(1, 2**j) for j in (0, 1) if 2**j * y % 3 != 2
        )
        odd_incoming = Fraction(4, 3) * sum(
            Fraction(3, 2**e) for e in (1, 2) if 2**e * y % 3 == 1
        )
        assert 2 - Fraction(2, 3) * odd_incoming == eligible
        flux[str(y)] = [str(eligible), str(odd_incoming)]
    return {
        "physical_start": 1749,
        "physical_forward_depth": 12,
        "physical_inverse_depth": 17,
        "all_sampled_distinct_gates": len(gates),
        "selected_gates": len(selected),
        "radii": sorted(set(r for r, _, _ in selected)),
        "dyadic_exponent_range": [min(a for _, _, a in selected), max(a for _, _, a in selected)],
        "unit_word_rows": total_words,
        "no_unit_vs_one_unit_rows": counts,
        "conditional_weight_at_p_2_per_eligible_gate_and_length": "9/8",
        "eligible_raw_tower_and_incoming_odd_flux_by_trit": flux,
    }


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
