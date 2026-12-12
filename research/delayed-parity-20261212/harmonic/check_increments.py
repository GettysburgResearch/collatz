"""Exact trit martingale and raw-date increments. Use python3 -B."""
from fractions import Fraction

from check_current import require, step
from check_trit import trit


def geometric_depth(n):
    """Compare forward trit evolution with outermost-gap inversion."""
    grid = [Fraction(1)]
    checks = 0
    for j in range(n):
        old = len(grid)
        size = 3 * old
        period = 2 * old
        row = [Fraction(0) for _ in range(size)]
        for x, value in enumerate(grid):
            y = 3 * x + 1
            for g in range(1, period + 1):
                y = (y + size * (y & 1)) // 2
                weight = Fraction(3 << (period - g), (1 << period) - 1)
                row[y] += weight * value
            require(y == 3 * x + 1)
        for x, value in enumerate(grid):
            require(sum(row[x::old]) == 3 * value)
        for y, value in enumerate(row):
            target = y if y % 2 else y + size
            back = 0
            for g in range(1, period + 1):
                num = (target << g) - 1
                if num % 3:
                    continue
                start = num // 3
                require(start > 0 and start % 2 == 1)
                raw = 3 * start + 1
                require(raw >> g == target and raw % (1 << g) == 0)
                survival = Fraction(raw - 1, raw)
                back += (grid[start % old] * survival / start
                         * Fraction(1 << period, (1 << period) - 1))
            require(value / target == back)
            checks += 1
        if j == 0:
            require(row == [0, 1, 2])
        grid = row
    return checks


def raw_rows(n):
    grid = [1]
    checks = 0
    for j in range(n):
        size = 3 ** j
        row = [0] * (3 * size)
        for w in range(1 << (j + 1)):
            first = trit(w, j + 1)
            stride = 3 ** w.bit_count()
            for k in range(first % stride, len(row), stride):
                row[k] += stride
        require(sum(row) == (1 << (j + 1)) * len(row))
        for y in range(1, len(row) + 1):
            expected = grid[2 * y % size]
            if y % 3 == 2:
                expected += 3 * grid[((2 * y - 1) // 3) % size]
            require(expected == row[y % len(row)])
            if y <= 12:
                stack = [(y, j, Fraction(1))]
                total = 0
                while stack:
                    x, steps, factor = stack.pop()
                    if not steps:
                        total += factor * Fraction(3 * (x % 3 == 2) - 1, 2 * x)
                    else:
                        stack.append((2 * x, steps - 1, factor))
                        if x % 3 == 2:
                            z = (2 * x - 1) // 3
                            require(step(z) == x)
                            stack.append((z, steps - 1, factor * Fraction(3 * z, 2 * x)))
                require(total == Fraction(expected - 2 * grid[y % size],
                                          (1 << (j + 1)) * y))
            checks += 1
        grid = row
    return checks


if __name__ == '__main__':
    print("Geometric trit entries:", geometric_depth(5))
    print("Raw-date trit entries:", raw_rows(8))
