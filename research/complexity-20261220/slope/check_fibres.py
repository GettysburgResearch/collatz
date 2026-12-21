"""Exact finite checks for FIBRES.md. Python 3.10+ with assertions enabled."""
from collections import Counter
from fractions import Fraction
from itertools import combinations


def T(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def direct(y, cap):
    # Enumerate actual incoming edges, including arbitrary leading halvings.
    result = Counter()
    row = [(y, 0)]
    for t in range(1, cap + 1):
        row = ([(2 * x, j) for x, j in row] +
               [((2 * x - 1) // 3, j + 1) for x, j in row if x % 3 == 2])
        for x, j in row:
            if not j:
                continue
            weight = Fraction(3**j, 2**t)
            z = x
            for _ in range(t):
                z = T(z)
            assert z == y
            result[j, x * weight] += weight
    return result


def trits(y, cap):
    # Enumerate all gap vectors via the successive partial sums.
    result = Counter()
    for j in range(1, cap + 1):
        for dates in combinations(range(1, cap + 1), j):
            t = dates[-1]
            intercept = sum(3**i << (t - s) for i, s in enumerate(dates))
            value = (y << t) - intercept
            if value % 3**j:
                continue
            x = value // 3**j
            assert x > 0 and x & 1
            z = x
            for _ in range(t):
                z = T(z)
            assert z == y
            linear = Fraction(value, 2**t)
            assert y - linear == Fraction(intercept, 2**t)
            mass = Fraction(3**j, 2**t)
            # The complete factor is 2. At the time cap we keep just
            # 0,...,cap-t leading halvings, with this exact geometric sum.
            result[j, linear] += mass * (2 - Fraction(1, 2**(cap - t)))
    return result


def check_intervals():
    total = 0
    for y in range(1, 14):
        left = direct(y, 12)
        right = trits(y, 12)
        assert left == right
        total += len(left)
        for a, b in [(Fraction(1, 8), Fraction(1, 2)), (1, 2),
                     (Fraction(21, 10), Fraction(23, 10)), (2, 5)]:
            hits = sum(w for (_, z), w in left.items() if a <= z < b)
            mass = sum(w for (_, z), w in right.items() if y - b < y - z <= y - a)
            assert hits == mass
    return total


def check_minimum():
    changes = 0
    cuts = 0
    for x in range(1, 769):
        path = [x]
        for _ in range(64):
            path.append(T(path[-1]))
        for t in (8, 16, 32, 64):
            y = path[t]
            old_min = min(path[:t + 1])
            for h in range(1, t + 1):
                R = min(path[:h])
                tail = min(path[h:t + 1])
                cuts += 1
                assert old_min == min(R, tail)
                if old_min != tail:
                    changes += 1
                    # For delta=1/2, sqrt(tail)/y <= 1/sqrt(R).
                    assert R * tail <= y * y
                assert tail <= y
    assert changes
    return cuts, changes


def check_laps():
    checked = 0
    a, b = Fraction(1, 8), Fraction(5, 4)
    bound = 1
    while b * Fraction(3, 4)**bound >= a:
        bound += 1
    for x in range(1, 200):
        z = x
        linear = Fraction(x)
        bins = {1: [], 2: []}
        for _ in range(300):
            if z in bins:
                bins[z].append(linear)
            linear *= Fraction(3 if z & 1 else 1, 2)
            z = T(z)
        for values in bins.values():
            assert values
            assert all(4 * v == 3 * u for u, v in zip(values, values[1:]))
            count = sum(a <= v < b for v in values)
            assert count <= bound
            checked += count
    return checked


if __name__ == "__main__":
    print("Matched grade and linear-value atoms", check_intervals())
    print("Cuts and minimum changes", check_minimum())
    print("Visits inside the lap window", check_laps())
