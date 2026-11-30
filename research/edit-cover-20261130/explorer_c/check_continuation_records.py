"""Independent physical replay of cyclic record tables and false-suffix peeling."""
from collections import Counter
from fractions import Fraction

from continuation_records import forward_word, profile
from physical_offset_winner import optimal_winner


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def raw_word(exponents):
    bits = []
    for exponent in exponents:
        bits.append(1)
        bits.extend([0] * (exponent - 1))
    return bits


def affine(bits):
    numerator = 0
    odds = 0
    for index, bit in enumerate(bits):
        if bit:
            numerator = 3 * numerator + (1 << index)
            odds += 1
    return odds, numerator


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def check_tables(levels, widths):
    comparisons = 0
    for depth in range(1, 8):
        modulus = 3**depth
        children = {}
        for residue, entry in enumerate(levels[depth]):
            if residue % 3 == 0:
                check(entry is None, "nonunit direction")
                continue
            physical = residue if residue % 2 else residue + modulus
            actual = optimal_winner(physical, depth)
            word = forward_word(levels, depth, residue)
            check(actual.offset(physical) == entry.score, "physical maximum")
            check(word == actual.outward[::-1], "physical maximizing word")
            children.setdefault(word[:-1], []).append(word[-1])
            comparisons += 1
        for residue, degree in enumerate(widths[depth - 1]):
            word = forward_word(levels, depth - 1, residue)
            if word is not None:
                check(sorted(children.get(word, [])) == list(range(1, 2 * degree + 1)),
                      "continuation interval")
    return comparisons


def check_peeling(levels, widths):
    counts = Counter()
    depth = 9
    previous_modulus = 3 ** (depth - 1)
    modulus = 3 ** depth
    for root in range(1, 3000, 2):
        if root % 3 == 0:
            continue
        numerator = 3 * root + 1
        valuation = (numerator & -numerator).bit_length() - 1
        width = 2 * widths[depth - 1][root % previous_modulus]
        for part in range(1, 1 + min(width, valuation)):
            state = numerator >> part
            native = levels[depth][state % modulus].score
            for length in (3, 4, 5):
                if part + length <= width or length <= valuation - part or state <= 3**length:
                    continue
                virtual = state * pow(2, -length, modulus) % modulus
                candidate = levels[depth][virtual].score
                check(candidate > native / (1 << length), "failed extension is strict")
                word = raw_word(forward_word(levels, depth, virtual))
                bits, suffix = word[:-length], word[-length:]
                odd_suffix, carry_suffix = affine(suffix)
                source, remainder = divmod(state - carry_suffix, 3**odd_suffix)
                check(remainder == 0 and source > 0 and odd_suffix >= 1, "physical extraction")
                odd_prefix, carry_prefix = affine(bits)
                leaf, remainder = divmod((source << len(bits)) - carry_prefix, 3**odd_prefix)
                check(remainder == 0 and leaf > 0 and leaf % 2, "positive ordinary outer leaf")
                physical = leaf
                for bit in bits:
                    check(physical % 2 == bit, "physical prefix parity")
                    physical = shortcut(physical)
                check(physical == source, "physical prefix endpoint")
                prefix_score = Fraction(carry_prefix, 1 << len(bits))
                check(prefix_score / source > (native - carry_suffix) / (state - carry_suffix),
                      "normalized strict comparison")
                counts["total"] += 1
                counts["even_terminal" if state % 2 == 0 else "odd_terminal"] += 1
                counts["even_extraction" if source % 2 == 0 else "odd_extraction"] += 1
    return counts


def main():
    levels, widths = profile(10)
    comparisons = check_tables(levels, widths)
    for depth in range(1, 10):
        check(widths[depth][1] == 2, "standard branch count")
    for x in range(1, 244):
        state = x
        seen = set()
        while state != 1:
            check(state not in seen, "unexpected positive cycle through the small floor")
            seen.add(state)
            state = shortcut(state)
    print("Independent physical table comparisons", comparisons)
    print("Certified all ordinary starts through", 243)
    print("Standard half-degree at depths one through nine", [widths[q][1] for q in range(1, 10)])
    print("Physical false-suffix extractions", dict(sorted(check_peeling(levels, widths).items())))


if __name__ == "__main__":
    main()
