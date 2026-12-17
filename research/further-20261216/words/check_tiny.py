"""Exact finite certificates for TINY.md. Python standard library only."""
from fractions import Fraction
from itertools import combinations
import json
from pathlib import Path


class Row(tuple):
    def __add__(self, v):
        return Row(x + y for x, y in zip(self, v, strict=True))

    def __sub__(self, v):
        return Row(x - y for x, y in zip(self, v, strict=True))

    def __rmul__(self, k):
        return Row(k * x for x in self)


def inequalities():
    """Rows are nonpositive. The final row of each branch asserts failure."""
    unit = [Row(int(i == j) for j in range(9)) for i in range(9)]
    a, c, d, f, g, q, u, v, w = unit
    x, y, z = 2 * a + c + d, c + 2 * f + g, d + g + 2 * q
    deg, order = [x, y, z], [u, v, w]
    rows, disjunctions = [], []
    for i, loop in enumerate([a, f, q]):
        rows += [order[i] + loop - deg[i], 200 * deg[i] - 317 * order[i]]
    for (i, j), edge in zip(combinations(range(3), 2), [c, d, g], strict=True):
        r, s = deg[i], deg[j]
        h, k = order[i], order[j]
        rows += [r - s, 200 * (s - r) - 317 * (k - h), edge + h - s]
        if j == i + 1:
            disjunctions.append([
                317 * (s - k) - 117 * (s - r),
                200 * (s - k) + 117 * (h + edge) - 117 * (s - r),
            ])
    for i, j in [(2, 1), (3, 1), (3, 2)]:
        disjunctions.append([g + r - s for r in [i * v, j * w]
                            for s in [i * y, j * z]])
    for k in (2, 3):
        rho = (k + 1) * v - w
        extra = 2 * (y - g) - f + a + c + f + z - w - q
        disjunctions.append([rho] + [r - s - extra for r in [u, rho]
                            for s in [k * y - w, z - w - y]])
    failures = [
        u + c - (y - v), v + g - (z - w),
        5 * x - z, 50 * y - 13 * z, 13 * z - 20 * y,
        19 * z - 50 * x, z - x - y, 25 * q - 3 * z,
    ]
    return rows, disjunctions, failures, [-1 * r for r in unit], z


def verify_combination(rows, target, indices):
    """Solve the indicated column system and check the nonnegative witness."""
    assert all(type(i) is int and 0 <= i < len(rows) for i in indices)
    cols = [rows[i] for i in indices]
    system = [list(map(Fraction, line)) for line in zip(*cols, target, strict=True)]
    for j in range(len(cols)):
        i = next(i for i in range(j, len(system)) if system[i][j])
        system[i], system[j] = system[j], system[i]
        pivot = system[j][j]
        system[j] = [x / pivot for x in system[j]]
        for i, line in enumerate(system):
            if i != j and line[j]:
                system[i] = [x - line[j] * y for x, y in zip(line, system[j], strict=True)]
    weights = [line[-1] for line in system[:len(cols)]]
    assert all(w >= 0 for w in weights)
    for j, t in enumerate(target):
        assert sum(w * col[j] for w, col in zip(weights, cols, strict=True)) == t


def verify_box():
    base, options, failures, negative, target = inequalities()
    roots = json.loads(Path(__file__).with_name("tiny_box.json").read_text())

    def verify(rows, tree):
        if isinstance(tree, list):
            verify_combination(rows + negative, target, tree)
            return 1
        i = tree["b"]
        assert type(i) is int and 0 <= i < len(options)
        return sum(verify(rows + [option], child)
                   for option, child in zip(options[i], tree["t"], strict=True))

    leaves = sum(verify(base + [f], root)
                 for f, root in zip(failures, roots, strict=True))
    print(f"Verified {leaves} nonnegative combinations covering {len(failures)} failures.")


def verify_volume():
    N = 400
    B = 634 * N * 20
    count = 0
    for i in range(N // 5, 19 * N // 50):
        for j in range(max(i, 13 * N // 50), min(N - i, 13 * N // 20)):
            count += 1
            a, b, c = i + 1, j + 1, N - j - 1
            needed = [
                (400 * a, 951 * a + 83 * c),
                (200 * a, (317 if 2 * i + j > N else 234) * c),
                (200 * b + 117 * a, 634 * c),
            ]
            P, Q = 317 * a - 83 * c, 234 * (N - j)
            num = 200 * (200 * b + 117 * i) * (200 * N + 117 * j)
            den = 317**3 * b * N * B**4
            # A=t/20. The shorter cap is used only on x+y <= 18/25.
            for t in ([30, 24] if 25 * (a + b) <= 18 * N else [30]):
                r, s = B - t * P, B - t * Q
                assert min(r, s) > 0
                F = t * (B // 20) * (r + s) * (r*r + s*s) + 2 * s**4
                if all((num * F - den) * v > den * u for u, v in needed):
                    break
            else:
                raise ArithmeticError((i, j))
    print(f"Verified the volume inequality on {count} rectangles.")


if __name__ == "__main__":
    verify_box()
    verify_volume()
