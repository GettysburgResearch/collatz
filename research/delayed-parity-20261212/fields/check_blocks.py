"""Small checks of residue fibres and the transported clock obstruction."""
from collections import Counter
from itertools import product
from math import prod

from check_symbols import readings


def check(value):
    if not value:
        raise AssertionError()


def fibres():
    p, horizon = 65537, 8
    count = 0
    for h in (1, 2, 3):
        by_word = {}
        for start in range(1, 512, 2):
            path = readings(start, h+1)
            word = tuple(((3*a+1)//b).bit_length()-1
                         for a, b in zip(path, path[1:]))
            if sum(word) <= horizon:
                by_word.setdefault(word, []).append(path)
        for e in product((-1, 0, 1), repeat=h+1):
            degree = sum(abs(k) for k in e)
            if not degree:
                continue
            for group in by_word.values():
                values = Counter(prod(pow(x, k, p) for x, k in zip(path, e)) % p
                                 for path in group)
                check(max(values.values()) <= degree)
                count += 1
    return count


def clock():
    tested = 0
    for start in range(1, 32, 2):
        xs = readings(start, 12)
        scales = [1]
        for u, v in zip(xs, xs[1:]):
            scales.append(scales[-1]*((3*u+1)//v))
        for a, e, f in product((-1, 1), (-1, 0, 1), (-1, 0, 1)):
            for j in range(1, 8):
                # Cross-multiplied values on actual states at dates 0 and j.
                factors = ((scales[j], a), (xs[j], e), (xs[j+1], f),
                           (xs[0], -e), (xs[1], -f))
                left = prod(x for x, k in factors if k > 0)
                right = prod(x for x, k in factors if k < 0)
                check(left % 2 != right % 2)
                tested += 1
    return tested


if __name__ == "__main__":
    print("Residue fibre bounds", fibres())
    print("Clock twist parity obstructions", clock())
