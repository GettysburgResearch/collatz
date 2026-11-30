"""Check one positive rational cycle and its ordinary-period necessary tests."""

import hashlib
import math
import random


def require(condition, message):
    if not condition:
        raise ValueError(message)


def unreduced_numerator(word):
    numerator = 0
    for position, bit in enumerate(word):
        if bit:
            numerator = 3 * numerator + (1 << position)
    return numerator


def rotation_distances(word):
    size = len(word)
    packed = sum(bit << index for index, bit in enumerate(word))
    mask = (1 << size) - 1
    for offset in range(1, size):
        rotated = ((packed << offset) | (packed >> (size - offset))) & mask
        yield (packed ^ rotated).bit_count()


def window_range(word, length):
    total = sum(word[:length])
    low = high = total
    for start in range(len(word)):
        total += word[(start + length) % len(word)] - word[start]
        low = min(low, total)
        high = max(high, total)
    return low, high


def main():
    size = 12 * 485
    weight = 12 * 306
    determinant = (1 << size) - 3**weight
    require(determinant > 0, "wrong real sign")
    for seed in range(100):
        word = bytearray(size)
        for slot in random.Random(seed).sample(range(size), weight):
            word[slot] = 1
        numerator = unreduced_numerator(word)
        divisor = math.gcd(numerator, determinant)
        denominator = determinant // divisor
        if denominator % 5 and denominator % 7 == 0:
            break
    else:
        raise ArithmeticError("no witness among the fixed seeds")

    initial = numerator // divisor
    state = minimum = initial
    for bit in word:
        require(state % 2 == bit, "parity mismatch")
        if bit:
            state = (3 * state + denominator) // 2
        else:
            state //= 2
        minimum = min(minimum, state)
    require(state == initial, "lap did not close")
    require(minimum > 25 * denominator, "floor check")
    min_distance = min(rotation_distances(word))
    require(min_distance * 4 > size, "small shift distance")

    common = math.gcd(size, weight)
    windows = []
    for multiplicity in range(2, common + 1):
        if common % multiplicity == 0:
            low, high = window_range(word, size // multiplicity)
            target = weight // multiplicity
            require(max(high - target, target - low) >= 2, "balanced scale")
            windows.append((multiplicity, low, high))

    print("length, weight, common factor", size, weight, common)
    print("seed, word SHA256", seed, hashlib.sha256(word).hexdigest())
    print("denominator bits and residues mod 5, 7", denominator.bit_length(),
          denominator % 5, denominator % 7)
    print("floor of minimum", minimum // denominator)
    print("least nonzero-shift Hamming distance", min_distance)
    print("multiplicity, least and greatest window weights", windows)


if __name__ == "__main__":
    main()
