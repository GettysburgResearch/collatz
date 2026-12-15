"""Exact finite checks for GAUSSIAN and INFORMATION. No asymptotic tests."""
from collections import Counter
from itertools import product


def path(start, length):
    grade = score = 0
    record = (0, 0)
    state = start
    bits = []
    for i in range(1, length + 1):
        bit = state % 2
        bits.append(bit)
        grade += bit
        state = (3 * state + 1) // 2 if bit else state // 2
        if 22 * i - 35 * grade > score:
            score, record = 22 * i - 35 * grade, (i, grade)
    return state, grade, record, tuple(bits)


def legal_multiplicities(s, y, lower, upper):
    for bits in product(range(2), repeat=s):
        x = y
        score = 0
        for bit in bits:  # inverse order, strict on all prefixes
            score += 22 - 35 * bit
            if score <= 0:
                break
            if bit:
                x, rem = divmod(2 * x - 1, 3)
                if rem:
                    break
            else:
                x *= 2
        else:
            if lower <= x < upper:
                yield sum(bits), x


def check_label_split(height, size, t):
    direct = Counter()
    by_label = Counter()
    for x in range(height, height + size):
        y, q, label, bits = path(x, t)
        direct[(x, label, q, y)] += 1
    # Every strict path has y <= x + s/2 because strict suffix slopes < 1.
    for s in range(t + 1):
        for y in range(1, height + size + s + 1):
            z, gain, last, bits = path(y, t - s)
            if last[0]:
                continue
            for k, x in legal_multiplicities(s, y, height, height + size):
                by_label[(x, (s, k), k + gain, z)] += 1
    assert direct == by_label


def check_period(r, d, modulus, offset):
    size = 2**r * 3**d * modulus
    cells = Counter()
    for y in range(offset, offset + size):
        z, gain, last, bits = path(y, r)
        cells[y % (3**d), bits, z % modulus] += 1
    assert len(cells) == size and set(cells.values()) == {1}


def main():
    labels = periods = 0
    for start in [1, 19, 72]:
        for t in range(9):
            check_label_split(start, 32, t)
            labels += 1
    for r, d, modulus in product(range(7), range(4), [1, 2, 5, 8, 14, 25]):
        check_period(r, d, modulus, 10**25 + 7)
        periods += 1
    print(f"checked {labels} record partitions and {periods} CRT periods")


if __name__ == "__main__":
    main()
