"""Replay positive horizontal words, odd-column reset dates, and vertical output."""

from itertools import product

from check_rational_base_front import half


def horizontal_value(word):
    return sum(digit << index for index, digit in enumerate(word))


def vertical_numerator(word):
    result = 0
    for index, digit in enumerate(word):
        result = 3 * result + (digit << index)
    return result


def column(trit, word):
    output = []
    for digit in word:
        [trit], outgoing = half([trit], digit)
        output.append(outgoing)
    return tuple(output), trit


def valuation_two(n):
    return (n & -n).bit_length() - 1


def main():
    tested = 0
    for length in range(10):
        distinct_vertical = {
            vertical_numerator(digits) % 3**length
            for digits in product(range(3), repeat=length)
        }
        assert len(distinct_vertical) == 3**length
        for word in product(range(3), repeat=length):
            n = horizontal_value(word)
            horizontal = word
            vertical = ()
            target = (1,) * length
            first = max(0, length - valuation_two(n + 1))
            for depth in range(length + 1):
                numerator = vertical_numerator(vertical)
                scaled_input = (1 << depth) * (n + 1) - 3**depth
                scaled_output = 3**depth * horizontal_value(horizontal)
                scaled_output -= (1 << length) * numerator
                assert scaled_input == scaled_output
                assert (horizontal == target) == (depth >= first)
                if depth < length:
                    horizontal, final_trit = column(1, horizontal)
                    vertical = (final_trit,) + vertical
            assert vertical_numerator(vertical) == 3**length - n - 1
            tested += 1
    assert column(1, (0, 1)) == column(1, (2, 0)) == ((1, 0), 0)
    print(f"{tested} horizontal words of lengths 0 through 9 passed")
    print("All reset dates, vertical residues and the cancellation example passed")


if __name__ == "__main__":
    main()
