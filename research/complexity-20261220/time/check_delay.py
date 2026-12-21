"""Exact small delayed-word lists and one-bit coding optimization for DELAY.md."""
from collections import Counter
from itertools import combinations_with_replacement
from math import log2


def require(condition, witness):
    if not condition:
        raise ArithmeticError(witness)


def words(n, t):
    h = n//2
    b = n-h
    for low in range(1 << b):
        row = []
        for high in range(1 << (h-1), 1 << h):
            z = (high << b) + low
            for _ in range(t):
                z = (3*z+1)//2 if z & 1 else z//2
            u = z % (1 << h)
            word = word2 = 0
            for j in range(h):
                word |= (z & 1) << j
                z = (3*z+1)//2 if z & 1 else z//2
                word2 |= (u & 1) << j
                u = (3*u+1)//2 if u & 1 else u//2
            require(word == word2, (n, low, high))
            row.append(word)
        yield row


def no_message(row, h):
    error = 0
    for j in range(h):
        ones = sum((x >> j) & 1 for x in row)
        error += min(ones, len(row)-ones)
    return error


def optimal_bit(row, h):
    # Optimize the decoder by listing all unordered pairs of reconstructions.
    via_decoder = min(sum(min((x ^ a).bit_count(), (x ^ b).bit_count()) for x in row)
                      for a, b in combinations_with_replacement(range(1 << h), 2))
    # Optimize the encoder independently, using per-message majorities.
    via_encoder = len(row)*h
    for mask in range(1 << len(row)):
        groups = [[x for i, x in enumerate(row) if (mask >> i) & 1 == side]
                  for side in range(2)]
        via_encoder = min(via_encoder, sum(no_message(group, h) for group in groups))
    require(via_encoder == via_decoder, (row, h))
    return via_encoder


def check():
    for n in [6, 8, 10, 12, 14, 16]:
        h = n//2
        err0 = err1 = 0
        mass = 0.0
        for row in words(n, 2*n):
            err0 += no_message(row, h)
            if n <= 8:
                err1 += optimal_bit(row, h)
            mass += sum(v*log2(v) for v in Counter(row).values())
        total = (1 << (n-1))*h
        print(f"n={n} h={h} H(D|W)={h-1-mass*h/total:.5f} "
              f"no-message accuracy={1-err0/total:.5f}",
              f"one-bit accuracy={1-err1/total:.5f}" if n <= 8 else "")
    for n in range(4, 12):
        h = n//2
        for row in words(n, n-h):
            require(len(set(row)) == 1 << (h-1), (n, row))


if __name__ == "__main__":
    check()
