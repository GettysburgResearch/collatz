"""Replay the two finite prefix minima and the exact rational clock test."""

from fractions import Fraction


def first_record(source, horizon):
    state = source
    minimum = state
    odd = 0
    record = (minimum, 0, 0)
    for tick in range(1, horizon + 1):
        bit = state % 2
        odd += bit
        state = (3 * state + 1) // 2 if bit else state // 2
        if state < minimum:
            minimum = state
            record = (minimum, tick, odd)
    return record


def main():
    prime = 167
    bits = prime.bit_length()
    root = first_record(prime, 5 * bits)
    square = first_record(prime**2, 10 * bits)
    _, t1, k1 = root
    _, t2, k2 = square
    ratio = Fraction(2**t2 * 3 ** (2 * k1), 2 ** (2 * t1) * 3**k2)
    expected = ((5, 40, 22), (91, 59, 32), Fraction(531441, 2097152))
    if (root, square, ratio) != expected or ratio > Fraction(3, 2):
        raise RuntimeError((root, square, ratio))
    print(f"p={prime} root={root} square={square} ratio={ratio}")


if __name__ == "__main__":
    main()
