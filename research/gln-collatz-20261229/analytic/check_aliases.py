"""Independent finite counts for Aliases (A6), Python 3.10+."""

from itertools import product
from math import comb


def departures(x, length):
    total = 0
    for _ in range(length):
        bit = x % 2
        total += bit
        x = (3**bit * x + bit) // 2
    return total


def counts(l, h, j, k, w):
    values = [0] * (1 << h)
    modulus = 1 << h
    for bits in product((0, 1), repeat=l + h):
        if sum(bits) != j:
            continue
        num = w
        for i, bit in enumerate(bits):
            num = 3**bit * num + (bit << i)
        b = num * pow(3, -k-j, modulus) % modulus
        values[b] += 1
        residue = w - 3**k * b
        for bit in bits[:h]:
            assert bit == residue % 2
            residue = (3**bit * residue + bit) // 2
    return values


def check():
    cases = 0
    for l, h, k, w in product(range(1, 6), range(6), (1, 2, 5), (-5, -1, 1, 2, 5, 8)):
        for j in range(l + h + 1):
            for b, n in enumerate(counts(l, h, j, k, w)):
                c = j - departures(w - 3**k * b, h)
                assert n == (comb(l, c) if 0 <= c <= l else 0)
                cases += 1
    print(f"{cases} exact exterior counts including signed and zero inputs")


if __name__ == "__main__":
    check()
