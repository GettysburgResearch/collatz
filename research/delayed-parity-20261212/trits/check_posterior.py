"""Exact tests of the arm description and the diagonal kernel."""

from collections import defaultdict
from itertools import product
from math import comb


def require(ok):
    if not ok:
        raise AssertionError("posterior control failed")


def step(x):
    b = x % 2
    return b, (3**b * x + b) // 2


def word(x, n):
    for _ in range(n):
        b, x = step(x)
        yield b


def grade(bits, seed):
    q = sum(bits)
    u = seed
    for j, b in enumerate(bits):
        u = 3**b * u + b * 2**j
    return q, u


def posterior():
    classes = comparisons = 0
    for n in range(1, 9):
        modulus = 2**n
        for a in (1, 3, 10, 77, 1003):
            direct = defaultdict(set)
            for bits in product((0, 1), repeat=n):
                q, u = grade(bits, a)
                direct[u].add(q)
            for x in range(modulus):
                q, u = grade(tuple(word(x, n)), a)
                found = set()
                for d in range(q - n, q + 1):
                    y = a + pow(3, d, modulus) * (x - a)
                    r, v = grade(tuple(word(y, n)), a)
                    require((x - y) % 2 == 0)
                    if q == d + r:
                        # Clearing negative powers of three gives integer lifts.
                        x0 = x + (-(x - a) * pow(modulus, -1, 3**max(-d, 0))
                                  % 3**max(-d, 0)) * modulus
                        y0 = a + 3**max(d, 0) * ((x0 - a) // 3**max(-d, 0))
                        for _ in range(n):
                            _, x0 = step(x0)
                            _, y0 = step(y0)
                        require((x0 == y0) == (u == v))
                        comparisons += 1
                        if x0 == y0:
                            found.add(r)
                require(found == direct[u])
                classes += 1
    return classes, comparisons


def diagonal():
    checks = 0
    # Count independent walks stopped at equality, then couple their bits.
    for gap in range(9):
        pairs = {(0, gap): 1}
        for n in range(1, 13):
            moved = defaultdict(int)
            for (i, j), count in pairs.items():
                for b, c in product((0, 1), repeat=2):
                    moved[i + b, j + (b if i == j else c)] += count
            pairs = moved

            def p(u):
                return comb(n, u) if 0 <= u <= n else 0

            for j in range(n + 1):
                predicted = (p(j) * sum(p(i) for i in range(j - gap + 1))
                             + p(j - gap) * sum(p(i) for i in range(j+1, n+1)))
                require(predicted == pairs.get((j, j), 0))
                checks += 1
    return checks


if __name__ == "__main__":
    count, tests = posterior()
    print("posterior", count, "grade sets", tests, "ties",
          diagonal(), "kernel entries")
