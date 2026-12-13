"""Small exact checks of the suffix encoding and the mask second moment."""
from collections import Counter
from itertools import combinations
from math import isqrt, prod

from check_fields import chi, step
from check_symbols import readings


def require(value):
    if not value:
        raise AssertionError()


def sample(x, n, times):
    q = 0
    tape = []
    t = 0
    while t <= n or q <= times[-1]:
        if t == n:
            label = (q, x)
        if x % 2:
            if q in times:
                tape.append((t, x))
            q += 1
        x = step(x)
        t += 1
    return label, tape


def support():
    checks = 0
    for times in combinations(range(7), 4):
        for date in (0, 2, 7, 14, 37):
            for prime in (7, 65537):
                registry = {}
                for x in range(64, 128):
                    label, tape = sample(x, date, times)
                    word = tuple(chi(z, prime) for _, z in tape)
                    for i, (t, z) in enumerate(tape):
                        if t < date:
                            code = (i, word[:i], t, z)
                        else:
                            code = (i, word[:i], label)
                        output = word, label
                        require(registry.setdefault(code, output) == output)
                        checks += 1
    return checks


def square():
    tests = 0
    for index in combinations(range(6), 3):
        selected = [tuple(path[i] for i in index)
                    for x in range(32, 64) for path in (readings(x, 6),)]
        counts = Counter()
        for x in selected:
            for y in selected:
                a = [i*j for i, j in zip(x, y)]
                for length in (1, 2, 3):
                    for mask in range(1, 2**length):
                        z = prod(u for i, u in enumerate(a) if mask >> i & 1)
                        if isqrt(z)**2 == z:
                            first = (mask & -mask).bit_length() - 1
                            counts[length, first] += 1
                    tests += 1
        for length in (1, 2, 3):
            for first in range(length):
                require(counts[length, first] >= len(selected)*2**(length-first-1))
    return tests


if __name__ == "__main__":
    print("Suffix and label recoveries", support())
    print("Square mask comparisons by prefix", square())
