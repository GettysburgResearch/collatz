"""Exact checks of the additive clock and a positive-weight comparison cycle."""
from fractions import Fraction as F

from check_fields import step


def w(x):
    return F(9*x - 10, 9*x**3)


def standard():
    assert w(1) == -w(2) == F(-1, 9)
    count = 0
    for x in range(1, 257):
        total = F(1, 8)
        seen = set()
        for _ in range(150):
            assert x in (1, 2) or x not in seen
            seen.add(x)
            total += w(x)
            assert 0 <= total < 1
            x = step(x)
            count += 1
    return count


def synthetic():
    # This comparison tests the clock algebra only.
    # The listed integers are not a claimed Collatz cycle.
    points = [5, 8, 3, 11]
    mean = sum(w(x) for x in points)/len(points)
    assert mean > 0
    count = 0
    for i in range(len(points)):
        partial = F(1, 8) + w(25) + w(16)
        start = partial
        for n in range(300):
            assert abs(int(partial) - n * mean) < 2
            assert int(partial) == int(start) + int(partial-start) or (
                int(partial) == int(start) + int(partial-start) + 1)
            partial += w(points[(i+n) % len(points)])
            count += 1
    return count


if __name__ == "__main__":
    print("Ordinary integer clock checks", standard())
    print("Synthetic positive-weight cycle checks", synthetic())
