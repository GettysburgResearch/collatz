"""Exact controls for the rational-base Collatz drive language."""

from collections import Counter
from fractions import Fraction
from itertools import product
from random import Random


HALF = (
    ((0, 0), (2, 1), (1, 0)),
    ((2, 2), (1, 1), (0, 0)),
    ((1, 2), (0, 1), (2, 2)),
)


def require(condition, description):
    if not condition:
        raise ValueError(description)


def normalized(word):
    digits = list(word)
    while digits and digits[-1] == 0:
        digits.pop()
    return tuple(digits)


def value(word):
    result = Fraction()
    for digit in reversed(word):
        result = (3 * result + digit) / 2
    return result


def digits(value):
    """The only possible finite digits, or None after reaching a negative tail."""
    remaining = Fraction(value)
    result = []
    while remaining > 0:
        digit = (2 * remaining.numerator * pow(remaining.denominator, -1, 3)) % 3
        result.append(digit)
        remaining = (2 * remaining - digit) / 3
    return tuple(result) if not remaining else None


def half(word):
    carry = 0
    result = []
    for digit in word:
        output, carry = HALF[carry][digit]
        result.append(output)
    return None if carry else normalized(result)


def drive(word, runs):
    for index, count in enumerate(runs):
        if index:
            word = half(word)
            if word is None:
                return None
        word = (1,) * count + word
    return word


def check():
    table_cases = 0
    for state, row in enumerate(HALF):
        for digit, (output, end) in enumerate(row):
            require(3 * end == 2 * state - digit + 2 * output, (state, digit, output, end))
            table_cases += 1
    digit_cases = 0
    for length in range(7):
        for word in product(range(3), repeat=length):
            represented = value(word)
            require(digits(represented) == normalized(word), ("digit recovery", word))
            require(half(word) == digits(represented / 2), ("halving", word))
            require(value((1,) + word) == (3 * represented + 1) / 2, ("prepend", word))
            digit_cases += 1

    random = Random(369)
    cap_cases = 0
    for _ in range(5000):
        limit = random.randrange(1, 7)
        run_counts = [random.randrange(11) for _ in range(random.randrange(limit + 1) + 1)]
        seed = tuple(random.randrange(3) for _ in range(random.randrange(10)))
        capped = [min(count, limit) for count in run_counts]
        require((drive(seed, run_counts) is None) == (drive(seed, capped) is None),
                ("run capping", seed, run_counts, capped))
        cap_cases += 1

    budget_cases = 0
    for source in (19, 109, 2197, 999_983, 185_302_018_885_184):
        start = Fraction(source, 2) if source % 2 else Fraction(3 * source + 1, 2)
        max_lower_halves = 0
        while 3 ** (max_lower_halves + 1) <= start / 3:
            max_lower_halves += 1
        for _ in range(64):
            runs = [random.randrange(6) for _ in range(max_lower_halves + 1)]
            require(drive(digits(start), runs) is not None, ("lower bound", source, runs))
            budget_cases += 1
    exact_maximum_cases = 0
    for numerator in range(1, 92, 2):
        word = digits(Fraction(numerator, 2))
        for halves in range(5):
            attainable = any(drive(word, (*runs, 0)) is not None
                             for runs in product(range(halves + 1), repeat=halves))
            require(attainable == (numerator >= 3 ** halves), ("exact maximum", numerator, halves))
            exact_maximum_cases += 1

    print("carry entries", table_cases, "finite words", digit_cases,
          "run-capping comparisons", cap_cases, "all-spacing lower checks", budget_cases,
          "exact half-budget cases", exact_maximum_cases)

    for start in (1, 3, 7, 27):
        counts = Counter({digits(start): 1})
        profile = [1]
        for length in range(1, 25):
            future = Counter()
            for word, multiplicity in counts.items():
                future[(1,) + word] += multiplicity
                divided = half(word)
                if divided is not None:
                    future[divided] += multiplicity
            counts = future
            if length % 4 == 0:
                profile.append(sum(counts.values()))
        print(f"n={start} A_n(N) at N=0,4,...,24", profile)


if __name__ == "__main__":
    check()
