"""Exact finite checks for the imbalance first-passage kernel."""

from fractions import Fraction
from math import comb


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def dyck_words(pairs, opened=0, closed=0, word=()):
    if closed == pairs:
        yield word
        return
    if opened < pairs:
        yield from dyck_words(pairs, opened + 1, closed, word + (1,))
    if closed < opened:
        yield from dyck_words(pairs, opened, closed + 1, word + (0,))


def check_word(word):
    numerator, offset, denominator = 1, 0, 1
    for bit in word:
        offset = (1 + 2 * bit) * offset + bit * denominator
        numerator *= 1 + 2 * bit
        denominator *= 2
    require(0 <= offset < denominator, "intercept outside [0,1)")
    level = 0
    for index, bit in enumerate(reversed(word), 1):
        level += 1 - 2 * bit
        require(level >= 0 or index == len(word), "premature lower hit")
    require(level == -1, "incorrect final level")
    residue = offset * pow(denominator, -1, numerator) % numerator
    target = residue if residue % 2 else residue + numerator
    for y in (target, target + 2 * numerator):
        dividend = denominator * y - offset
        require(dividend % numerator == 0, "nonintegral predecessor")
        x = dividend // numerator
        require(x > 0, "nonpositive predecessor")
        require((numerator * x + denominator - 1) // denominator == y,
                "incorrect ceiling")
        current = x
        for bit in word:
            require(current % 2 == bit, "incorrect parity itinerary")
            current = ((1 + 2 * bit) * current + bit) // 2
        require(current == y, "wrong physical endpoint")
    return 2


def check_cycle_threshold():
    cutoff = 4823
    steps = []
    for seed in range(1, cutoff, 2):
        value = seed
        for date in range(1000):
            if value == 1:
                steps.append(date)
                break
            value = (3 * value + 1) // 2 if value % 2 else value // 2
        else:
            raise RuntimeError(f"failed to reach 1 from {seed}")
    require(2**382 > 3**241, "escape threshold comparison failed")
    require((3 * cutoff + 1)**241 < 2**382 * cutoff**241,
            "cyclic threshold comparison failed")
    return len(steps), max(steps)


def main():
    word_count = 0
    endpoint_count = 0
    for pairs in range(10):
        words = 0
        for tail in dyck_words(pairs):
            endpoint_count += check_word((1,) + tail)
            words += 1
        require(words == comb(2 * pairs, pairs) // (pairs + 1),
                "incorrect Catalan count")
        word_count += words
    cumulative = Fraction()
    clipped = Fraction()
    for pairs in range(4):
        cumulative += Fraction(comb(2 * pairs, pairs),
                               (pairs + 1) * 2 ** (2 * pairs + 1))
        clipped += 1 - cumulative
    require(clipped == Fraction(187, 128), "incorrect clipped Haar mean")
    require(2**502 > 3**315, "growth threshold comparison failed")
    seeds, max_date = check_cycle_threshold()
    print(f"{word_count} first-passage words, {endpoint_count} ordinary endpoints, "
          f"clipped Haar mean {clipped}, {seeds} ordinary starts reached 1 "
          f"within {max_date} raw steps")


if __name__ == "__main__":
    main()
