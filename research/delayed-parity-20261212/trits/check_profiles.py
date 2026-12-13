"""Finite tests for PROFILES.md. Infinite sums over gaps use periodicity."""
from fractions import Fraction


def require(test):
    if not test:
        raise AssertionError("finite profile identity failed")


def trit_rows(n):
    rows = [[Fraction(1)]]
    for j in range(n):
        old = 3**j
        size = 3 * old
        period = 2 * old
        row = [Fraction(0)] * size
        for x, density in enumerate(rows[-1]):
            y = 3 * x + 1
            for g in range(1, period + 1):
                y = (y + size * (y & 1)) // 2
                row[y] += density * Fraction(3 << (period - g), (1 << period) - 1)
        rows.append(row)
    return rows


def one_gap(rows):
    checks = 0
    # D replaced by W_(j+1), restriction to one chosen trit,
    # and the deeper variable rotated by an arbitrary inverse clock.
    for j in range(len(rows) - 1):
        old = 3**j
        period = 2 * old
        for y in range(1, 18, 2):
            for t in (1, 4, 9):
                parents = []
                for g in range(1, period + 1):
                    v = (y << g) - 1
                    if v % 3 == 0:
                        x = v // 3
                        c = Fraction(3 * x, 3 * x + 1)
                        scale = c / x * Fraction(1 << period, (1 << period) - 1)
                        parents.append((x, pow(2, g - t, old), scale))
                total = 0
                for z in range(old):
                    addr = (y + 3 * pow(2, -t, old) * z) % (3 * old)
                    lhs = rows[j + 1][addr] / y
                    rhs = sum(scale * rows[j][(x + rot * z) % old]
                              for x, rot, scale in parents)
                    require(lhs == rhs)
                    total += lhs
                    checks += 1
                require(total == old * rows[1][y % 3] / y)
    return checks


def orbit(x, n):
    t = 0
    weight = Fraction(1)
    result = [(x, t, weight)]
    for _ in range(n):
        v = 3 * x + 1
        weight *= Fraction(v - 1, v)
        e = (v & -v).bit_length() - 1
        x = v >> e
        t += e
        result.append((x, t, weight))
    return result


def offsets(n):
    paths = {x: orbit(x, n) for x in range(1, 100, 2)}
    checks = 0
    for a in (3, 7, 27, 31, 57):
        for b in range(-4, 6):
            previous = {}
            for k in range(max(0, -b), min(n, n - b) + 1):
                y, t, u = paths[a][k + b]
                current = {}
                for x, path in paths.items():
                    v, s, w = path[k]
                    if v != y:
                        continue
                    d = s - t
                    current[x] = d
                    ratio = Fraction(3) ** (-b) * Fraction(2) ** (-d)
                    require(w / x == u / a * ratio)
                    require(w / x == Fraction(3**k, y << s))
                    checks += 1
                require(previous.items() <= current.items())
                previous = current
    return checks


if __name__ == "__main__":
    print("Rotated conditional rows:", one_gap(trit_rows(4)))
    print("Aligned clocks:", offsets(16))
