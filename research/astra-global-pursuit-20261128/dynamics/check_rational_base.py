"""Independently rerun the rational-base halving algorithm and source charges."""

from collections import Counter
from fractions import Fraction
from itertools import product
import json

from check_growing_blocks import require


# Rows are the incoming carry; columns are the input digit.
TABLE = (
    ((0, 0), (2, 1), (1, 0)),
    ((2, 2), (1, 1), (0, 0)),
    ((1, 2), (0, 1), (2, 2)),
)


def scan(word, carry=0):
    output = []
    for digit in reversed(word):
        emitted, carry = TABLE[carry][digit]
        output.append(emitted)
    return tuple(reversed(output)), carry


def value(word):
    n = Fraction(0)
    for digit in word:
        n = (3 * n + digit) / 2
    return n


def encode(n):
    n = Fraction(n)
    digits = []
    while n > 0:
        digit = 2 * n.numerator * pow(n.denominator, -1, 3) % 3
        digits.append(digit)
        n = (2 * n - digit) / 3
    if n < 0:
        return None
    return tuple(reversed(digits))


def trimmed(word):
    first = next((i for i, digit in enumerate(word) if digit), len(word))
    return word[first:]


def word_controls(counts):
    for length in range(7):
        for word in product(range(3), repeat=length):
            v = value(word)
            require(encode(v) == trimmed(word), "independent representation")
            for j in range(3):
                out, after = scan(word, j)
                require(2 * value(out) == v - j + Fraction(3, 2)**length * after,
                        "finite word register")
                ref = encode((v - j) / 2)
                require((after == 0) == (ref is not None), "acceptance")
                if after == 0:
                    require(trimmed(out) == ref, "canonical output")
                counts["finite_word_registers"] += 1


def native_controls(counts):
    for source in range(1, 4097):
        current = source
        suffix = ()
        reg = source
        recovered = 0
        h = 0
        while h <= source.bit_length() + 2:
            if current % 2:
                current = (3 * current + 1) // 2
                suffix += (1,)
                continue
            suffix, j = scan(suffix)
            reg, remainder = divmod(reg - j, 2)
            require(reg >= 0 and remainder == 0, "integer prefix")
            recovered += (1 << h) * j
            h += 1
            current //= 2
            require(source == (1 << h) * reg + recovered, "positive prefix code")
            require(value(encode(reg) + suffix) == current, "native suffix")
            counts["native_halving_charges"] += 1
        require(reg == 0 and recovered == source, "source reconstruction")
        counts["fully_recovered_sources"] += 1


def noninteger_controls(counts):
    def explore(word, depth, even, wealth):
        v = value(word)
        require(Fraction(9, 5)**even <= 3 * wealth, "off-native budget")
        counts["off_native_paths"] += 1
        if depth == 0:
            return
        explore(word + (1,), depth - 1, even, wealth)
        child, tail = scan(word)
        if tail == 0:
            explore(trimmed(child), depth - 1, even + 1, wealth)

    for length in range(1, 5):
        for word in product(range(3), repeat=length):
            v = value(word)
            if not word[0] or v.denominator == 1:
                continue
            d = v.denominator.bit_length() - 1
            explore(word, 8, 0, Fraction(2, 3)**d * (v + 1))


def main():
    counts = Counter()
    word_controls(counts)
    native_controls(counts)
    noninteger_controls(counts)
    print(json.dumps(dict(sorted(counts.items())), sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
