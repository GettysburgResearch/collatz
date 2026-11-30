"""Exact optimization over finite unit odd inverse paths."""
from fractions import Fraction
from functools import cache


@cache
def maximum_intercept(target, depth):
    if depth == 0:
        return Fraction(0), (), target
    best_score = Fraction(-1)
    best_word = ()
    best_source = None
    exponent = 1
    upper_previous = Fraction(3, 2) ** (depth - 1) - 1
    while (1 + 3 * upper_previous) / 2**exponent >= best_score:
        source, remainder = divmod(2**exponent * target - 1, 3)
        if remainder == 0 and source % 3:
            score, word, root = maximum_intercept(source, depth - 1)
            candidate = (1 + 3 * score) / 2**exponent
            if candidate > best_score:
                best_score = candidate
                best_word = (exponent, *word)
                best_source = root
            elif candidate == best_score:
                raise ValueError("distinct unit roots must have distinct finite survival")
        exponent += 1
    return best_score, best_word, best_source


def main():
    base = 19
    for lift in (0, 2, 24, 126):
        target = base + lift * 3**5
        low_score, low_word, low_source = maximum_intercept(target, 3)
        high_score, high_word, high_source = maximum_intercept(target, 4)
        if (low_score, low_word) != (Fraction(313, 1024), (2, 4, 4)):
            raise ValueError("three-step extremizer changed")
        if (high_score, high_word) != (Fraction(85, 256), (4, 1, 2, 1)):
            raise ValueError("four-step extremizer changed")
        if low_source != 12 * high_source + 1:
            raise ValueError("integer switch identity failed")
        print(f"target {target}, four-step source {high_source}, three-step source {low_source}")


if __name__ == "__main__":
    main()
