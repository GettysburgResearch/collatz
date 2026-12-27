"""Check the exact digit identities and maximality arguments in DigitBands.md.

No asymptotic estimate or Subspace Theorem is tested. Run with Python 3.10+.
"""

from itertools import combinations, product


def maximal_intervals(digits, bound):
    """Use the definition directly, including intervals shorter than a period."""
    candidates = {}
    for lower in range(len(digits)):
        for upper in range(lower + 1, len(digits) + 1):
            for period in range(1, bound + 1):
                if all(
                    digits[k] == digits[k + period]
                    for k in range(lower, upper - period)
                ):
                    candidates.setdefault((lower, upper), []).append(period)
    return {
        key: periods
        for key, periods in candidates.items()
        if not any(
            other[0] <= key[0] and key[1] <= other[1] and other != key
            for other in candidates
        )
    }


def exact_order(number, base):
    assert number > 0
    order = 0
    while number % base == 0:
        order += 1
        number //= base
    return order


def check_digits(base, max_length):
    words = positions = tops = trailing_zeros = pairs = 0
    for length in range(1, max_length + 1):
        for digits in product(range(base), repeat=length):
            if digits[-1] == 0:
                continue
            words += 1
            value = sum(digit * base**k for k, digit in enumerate(digits))
            for bound in (1, 2, 3):
                intervals = maximal_intervals(digits, bound)
                for (lower, upper), periods in intervals.items():
                    for period in periods:
                        if upper - lower < period:
                            continue
                        high = value // base**upper
                        block = value // base ** (upper - period) % base**period
                        coefficient = base**period - 1
                        test = (coefficient * high + block) * base**upper
                        correction = coefficient * value - test
                        assert abs(correction) <= coefficient * base**lower
                        order = exact_order(test, base)
                        assert upper <= order < upper + period
                        if upper != length:
                            assert order == upper
                        if upper == length and order > upper:
                            tops += 1
                        if lower == 0 and digits[0] == 0:
                            trailing_zeros += 1
                        positions += 1
                for left, right in combinations(sorted(intervals), 2):
                    assert left[0] < right[0] and left[1] < right[1]
                    for p, q in product(intervals[left], intervals[right]):
                        assert left[1] - right[0] < p + q
                        pairs += 1
    assert tops > 0 and trailing_zeros > 0
    print(base, words, positions, tops, trailing_zeros, pairs)


if __name__ == "__main__":
    print("base words witnesses extra_top_zeros trailing_zeros pairs")
    check_digits(2, 11)
    check_digits(3, 7)
