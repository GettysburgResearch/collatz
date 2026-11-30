"""Exact parity-word and modular identities for the inverse-shell residue argument."""

from collections import Counter
from itertools import product
from math import gcd


def require(condition, explanation):
    if not condition:
        raise AssertionError(explanation)


def endpoint(bits):
    numerator = 0
    grade = 0
    power_two = 1
    for bit in bits:
        if bit:
            numerator = 3 * numerator + power_two
            grade += 1
        power_two *= 2
    return grade, numerator


def genuine_bits(n, steps):
    bits = []
    for _ in range(steps):
        bit = n & 1
        bits.append(bit)
        n = (3 * n + 1) // 2 if bit else n // 2
    return tuple(bits), n


def check_words():
    total = 0
    for t in range(14):
        rows = set()
        for bits in product((0, 1), repeat=t):
            grade, numerator = endpoint(bits)
            require(numerator + 2**t <= 3**t, "prefix numerator exceeds its range")
            key = (grade, numerator)
            require(key not in rows, "two words have the same grade and numerator")
            rows.add(key)
            modulus = 2**t
            residue = -pow(3**grade, -1, modulus) * numerator % modulus
            native_bits, output = genuine_bits(residue + modulus, t)
            require(native_bits == bits, "the reconstructed ordinary residue has different bits")
            require(modulus * output == 3**grade * (residue + modulus) + numerator,
                    "native output differs from the formal affine word")
            total += 1
    return total


def check_moduli():
    affine_tests = 0
    row_tests = 0
    for modulus in (5, 7, 11, 25, 35, 101, 251, 1009, 6563):
        inverse_two = pow(2, -1, modulus)
        inverse_four = pow(4, -1, modulus)
        for value in range(modulus):
            even = value * inverse_two % modulus
            odd = (3 * value + 1) * inverse_two % modulus
            base = even * inverse_two % modulus
            first = odd * inverse_two % modulus
            second = (3 * even + 1) * inverse_two % modulus
            require(first == (3 * base + inverse_four) % modulus, "first two-step comparison")
            require(second == (first + inverse_four) % modulus, "two-step translation")
            affine_tests += 1
        for start in {0, 1, 2, modulus // 2, modulus - 1}:
            paths = [start]
            for t in range(1, 10):
                paths = [res for z in paths for res in
                         (z * inverse_two % modulus, (3 * z + 1) * inverse_two % modulus)]
                if 3**t <= modulus:
                    require(max(Counter(paths).values()) <= t + 1,
                            "short modular transition has too many words at one target")
                    row_tests += 1
    return affine_tests, row_tests


def check_affine_progressions():
    tests = 0
    for t in range(1, 8):
        for residue in range(2**t):
            bits, base = genuine_bits(residue, t)
            grade, _ = endpoint(bits)
            for modulus in (5, 7, 11, 25):
                require(gcd(3**grade, modulus) == 1, "nonunit progression slope")
                outputs = [genuine_bits(residue + 2**t * k, t)[1] for k in range(modulus)]
                require(outputs == [base + 3**grade * k for k in range(modulus)],
                        "high parameter failed to give the physical endpoint progression")
                require(len({y % modulus for y in outputs}) == modulus,
                        "ordinary endpoint progression omitted a residue")
                tests += 1
    return tests


if __name__ == "__main__":
    words = check_words()
    affine, rows = check_moduli()
    grids = check_affine_progressions()
    print(f"native words {words}, two-step modular comparisons {affine}, "
          f"short modular transition rows {rows}, full physical progressions {grids}")
