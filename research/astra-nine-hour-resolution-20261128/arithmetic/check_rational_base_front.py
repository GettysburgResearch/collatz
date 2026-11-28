"""Exact checks for rational-base halving and the strand extinction clock."""

from collections import Counter


def digits(n):
    """Return canonical base-3/2 digits in least-significant-first order."""
    out = []
    while n:
        n, digit = divmod(2 * n, 3)
        out.append(digit)
    return out


def trim(word):
    word = list(word)
    while word and word[-1] == 0:
        word.pop()
    return word


def half(word, carry=0):
    out = []
    for digit in word:
        out_digit = (2 * (digit - 2 * carry)) % 3
        carry = (2 * carry + 2 * out_digit - digit) // 3
        assert 0 <= carry <= 2
        out.append(out_digit)
    return out, carry


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def check_front(start):
    n = start
    old = start
    suffix = []
    even = 0
    weighted_carries = 0
    first_zero = None
    while even < start.bit_length() + 2:
        if n % 2:
            suffix.insert(0, 1)
        else:
            suffix, carry = half(suffix)
            assert 0 <= carry <= old and (old - carry) % 2 == 0
            weighted_carries += (1 << even) * carry
            old = (old - carry) // 2
            even += 1
            if old == 0 and first_zero is None:
                first_zero = even
        n = step(n)
        n_digits = digits(n)
        actual_suffix = n_digits[:len(suffix)]
        actual_suffix.extend([0] * (len(suffix) - len(actual_suffix)))
        assert suffix == actual_suffix
        assert digits(old) == n_digits[len(suffix):]
        assert start == (old << even) + weighted_carries
        assert old in {start >> even, (start >> even) - 1}
    assert weighted_carries == start
    assert first_zero in {start.bit_length() - 1, start.bit_length()}
    return first_zero - (start.bit_length() - 1)


def main():
    for n in range(2, 20001, 2):
        out, carry = half(digits(n))
        assert carry == 0 and trim(out) == digits(n // 2)
    for n in range(1, 20000, 2):
        assert digits(step(n)) == [1] + digits(n)
    assert all(half([1], carry)[1] == 1 for carry in range(3))
    histogram = Counter(check_front(n) for n in range(1, 2049))
    assert set(histogram) == {0, 1}
    print("10000 even and 10000 odd updates, 2048 complete extinction checks")
    print("extinction offsets", sorted(histogram.items()))


if __name__ == "__main__":
    main()
