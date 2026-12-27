"""Exact bounded checks for PositiveOverlap.md, using rational weights 1/y."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations


def step(x):
    v = 3 * x + 1
    g = (v & -v).bit_length() - 1
    return g, v >> g


def clocks(x, depth):
    y, n = x, 0
    yield y, n, F(1)
    for j in range(1, depth + 1):
        g, y = step(y)
        n += g
        yield y, n, F((1 << n) * y, 3**j * x)


def inverse_grid(cap, k):
    # At any contribution, 2^n y <= 4^k x and y >= 1.
    bound = (4**k * cap).bit_length() - 1
    for dates in combinations(range(1, bound + 1), k):
        n = dates[-1]
        power = 1 << n
        mod = 3**k
        intercept = sum(3**i << (n - t) for i, t in enumerate(dates))
        y0 = (intercept * pow(power, -1, mod)) % mod
        if y0 % 2 == 0:
            y0 += mod
        for y in range(y0, (mod * cap + intercept) // power + 1, 2 * mod):
            x = (power * y - intercept) // mod
            if 0 < x <= cap:
                yield x, y, n, F(power * y, mod * x)


def bin_mass(row, ratio, scale, mult):
    out = defaultdict(F)
    for position, weight in row.items():
        z = position / ratio
        out[z if scale is None else int(z * scale)] += weight * mult
    return out


def overlap(row, other):
    return sum((min(v, other.get(z, 0)) for z, v in row.items()), F(0))


def main():
    cap = 255
    for k in range(1, 4):
        actual = sorted(inverse_grid(cap, k))
        expected = [(x, *list(clocks(x, k))[-1]) for x in range(1, cap + 1, 2)]
        assert actual == expected
    print("Forward and inverse grid points:", 3 * ((cap + 1) // 2))

    depth, cap = 13, 1023
    paths = {x: list(clocks(x, depth)) for x in range(1, cap + 1, 2)}
    rows = [defaultdict(F) for _ in range(depth + 1)]
    adjusted = [dict() for _ in rows]
    for x, path in paths.items():
        for k, (y, n, z) in enumerate(path):
            assert z / y == F(1 << n, 3**k * x)
            rows[k][z] += F(1, x * y)
            assert z / y not in adjusted[k]
            adjusted[k][z / y] = (x, F(1, x * y))

    tests, aliases, aligned = 0, 0, 0
    for k in range(1, depth):
        for target in (1, 5, 7, 11, 13, 17, 19, 23, 25, 31):
            g, nxt = step(target)
            ratio = F(3 * target + 1, 3 * target)
            due = sum((F(1, x) for x, path in paths.items()
                       if path[k][0] == target), F(0))
            previous = None
            for scale in (1, 8, 64, None):
                common = overlap(bin_mass(rows[k], 1, scale, target),
                                 bin_mass(rows[k + 1], ratio, scale, nxt))
                assert common >= due
                if previous is not None:
                    assert common <= previous
                previous = common
                tests += 1
            aliases += int(previous > due)
            # At exact adjusted locations the odd source is identifiable.
            for pos, (x, _) in adjusted[k].items():
                other = adjusted[k + 1].get(pos * F(1 << g, 3))
                expected = paths[x][k + 1][1] - paths[x][k][1] == g
                assert bool(other) == expected
                if other:
                    assert other[0] == x
                aligned += 1
    print("Overlap comparisons:", tests)
    print("Target/date pairs with extra exact finite overlaps:", aliases)
    print("Adjusted clock comparisons:", aligned)


if __name__ == "__main__":
    main()
