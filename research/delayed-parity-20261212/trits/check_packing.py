"""Exact controls for the collision test and the single-seed progression."""

from itertools import product


def check(flag):
    if not flag:
        raise AssertionError("packing control failed")


def state(n, x):
    q = 0
    for _ in range(n):
        if x & 1:
            x = (3 * x + 1) // 2
            q += 1
        else:
            x //= 2
    return q, x


def table(n, seed):
    values = set()
    for bits in product((0, 1), repeat=n):
        u = seed
        for j, b in enumerate(bits):
            u = 3**b * u + b * 2**j
        check(bool(u & 1) == (bits[0] != seed % 2))
        values.add((sum(bits), u))
    check(len(values) == 2**n)
    return values


def collisions():
    tests = hits = 0
    for n in range(1, 10):
        values = {a: table(n, a) for a in range(1, 7)}
        for x in range(2**n):
            q, t = state(n, x)
            for a, b in product(values, repeat=2):
                u = 2**n * t + (a - x) * 3**q
                for h in range(q + 1):
                    y = 3**h * (x - a) + b
                    found = (q - h, u) in values[b]
                    check((state(n, y) == (q - h, t)) == found)
                    hits += found
                    tests += 1
    return tests, hits


def progression():
    tests = 0
    for h in range(1, 26):
        step = 3**h - 1
        e = (step & -step).bit_length() - 1
        for x in range(2**e):
            d, t = state(e, x)
            for a in range(16):
                y = 3**h * (x - a) + a
                target = (d, t + 3**d * (step >> e) * (x - a))
                check(state(e, y) == target)
                tests += 1
    return tests


if __name__ == "__main__":
    count, hits = collisions()
    print("packing", count, "alignments", hits, "equalities",
          progression(), "progression terms")
