"""Bounded checks for PHASE.md. Run with python3 -B, assertions enabled."""

from collections import Counter
from fractions import Fraction
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def first_arrivals(limit, target):
    # Stop only at memoized states or repetitions.
    labels = {target: (0, 0)}
    for start in range(1, limit):
        path, seen = [], set()
        x = start
        while x not in labels and x not in seen:
            assert len(path) < 4096
            seen.add(x)
            path.append(x)
            x = step(x)
        mark = labels.get(x)
        for y in reversed(path):
            if mark is not None:
                mark = mark[0] + 1, mark[1] + y % 2
            labels[y] = mark
    for x in range(1, limit):
        if x != target:
            mark = labels[step(x)]
            expected = None if mark is None else (1 + mark[0], x % 2 + mark[1])
            assert labels[x] == expected
    return labels


def random_clock(n, target):
    # Exact empirical law on the right of (2), before the analytic error.
    N = 2**n
    ks = range((n + 7) // 8, n // 4 + 1)
    limit = 2 * N * 3**ks[-1] // 2**ks[-1]
    labels = first_arrivals(limit, target)
    hist = Counter()
    for column in (0, 1):
        # Track all possible shifts at each remaining state and label.
        mult = Counter()
        weights = Counter()
        for k in ks:
            for q in range(k + 1):
                h = 3**q * (N // 2**k)
                weight = Fraction(comb(k, q), 2**k * len(ks) * h)
                for v in range(h, 2 * h):
                    mark = labels[v]
                    if mark is None:
                        continue
                    atom = mark[column] + (k, q)[column]
                    mult[v, atom] += 1
                    weights[atom] += 1  # weighted at end of each block below
                for atom, size in weights.items():
                    hist[column, atom] += weight * size
                weights.clear()
        assert max(mult.values(), default=0) <= 2
    true = Counter(labels[x] for x in range(N, 2 * N) if labels[x] is not None)
    if target == 1:
        assert sum(hist.values()) == 2
    print("target", target, "labelled", sum(true.values()),
          "largest actual pair", max(true.values(), default=0),
          "mixture peak", float(max(hist.values(), default=0)))


def continued_fractions():
    # Bracket the irrational with rational endpoints using exact integer powers.
    convergents = [(1, 1), (2, 1), (3, 2), (8, 5), (19, 12), (65, 41),
                   (84, 53), (485, 306), (1054, 665)]
    for ((p, q), (r, s)) in zip(convergents, convergents[1:]):
        assert abs(p * s - q * r) == 1
        assert (3**q - 2**p) * (3**s - 2**r) < 0
        for m in (2, 3, 4, 7, 12, 31):
            cells = Counter(((q * l - p * g) % m, (s * l - r * g) % m)
                            for l in range(m) for g in range(m))
            assert len(cells) == m * m


def low_digit_check():
    for t in range(1, 9):
        for a in range(2**t):
            x = a
            q = 0
            for _ in range(t):
                q += x % 2
                x = step(x)
            for v in range(1, 129):
                y = 2**t * v + a
                for _ in range(t):
                    y = step(y)
                assert y == 3**q * v + x


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to check the assertions")
    continued_fractions()
    low_digit_check()
    for target in (1, 5, 7, 27):
        random_clock(13, target)
