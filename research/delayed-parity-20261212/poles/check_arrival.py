"""Finite identities in ARRIVAL.md and RESONANCES.md, including the exact first maximum.

The times are complete through N by backward generation. The series
identities are checked by rational reduction modulo a prime exceeding
all denominators before addition. No limiting statements are checked.
"""

from collections import defaultdict

N = 32
P = 2**61 - 1


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def inverse(x):
    yield 2 * x
    if x % 3 == 2:
        yield (2 * x - 1) // 3


def reciprocal(x, q=1):
    assert 0 < x < P
    return pow(x, -q, P)


def arrivals():
    paths = [{1}]
    for _ in range(N):
        row = {x for v in paths[-1] for x in inverse(v) if x != 1}
        assert all(x <= 2 ** len(paths) for x in row)
        paths.append(row)
    return paths


def signed(rows):
    count = 0
    odds = {1: 0}
    for row in rows[1:]:
        for x in row:
            odds[x] = (x % 2) + odds[step(x)]
    for s in range(3):
        for v in (1, -1, 2, 3, 17):
            def mass(x):
                return pow(v, odds[x], P) * reciprocal(x, 1 + s)

            coeff = [sum(mass(x) for x in row) % P for row in rows]
            base = (1 + v * 3**s) * reciprocal(2, 1 + s)
            for n in range(1, N + 1):
                lhs = coeff[n] - base * coeff[n - 1]
                rhs = -v * (n == 2)
                for x in rows[n - 1]:
                    rhs += v * pow(v, odds[x], P) * 3**s * (
                        (3 * reciprocal(2 * x - 1, 1 + s) if x % 3 == 2 else 0)
                        - reciprocal(2 * x, 1 + s)
                    )
                assert (lhs - rhs) % P == 0
                count += 1
    return count


def cut(x):
    # The last odd departure is exactly the hit of Y.
    a = []
    while x > 1:
        a.append(x)
        x = step(x)
    last = max(i for i, v in enumerate(a) if v % 2)
    assert 3 * a[last] + 1 == 4 ** ((len(a) - last) // 2)
    scores = [0]
    for v in a[:last]:
        scores.append(scores[-1] + 11 - 20 * (v % 2))
    pos = scores.index(max(scores))
    return a[pos], pos


def strict_rows(z, count):
    row = {z: 0}
    for _ in range(count):
        yield row
        row = {x: score + 11 - 20 * (x % 2) for v, score in row.items()
               for x in inverse(v) if score + 11 - 20 * (x % 2) > 0}


def decomposition(rows):
    by_root = defaultdict(set)
    lengths = {}
    for n, row in enumerate(rows):
        assert 2**n in row
        for x in row - {2**n}:
            z, a = cut(x)
            assert lengths.setdefault(z, n - a) == n - a
            by_root[z, a].add(x)
    coeff = [reciprocal(2**n) for n in range(N + 1)]
    cells = 0
    for z, t in lengths.items():
        for a, row in enumerate(strict_rows(z, N - t + 1)):
            assert set(row) == by_root[z, a]
            h = sum(z * reciprocal(x) for x in row) % P
            coeff[t + a] += h * reciprocal(z)
            cells += 1
    for n, row in enumerate(rows):
        assert (coeff[n] - sum(reciprocal(x) for x in row)) % P == 0
    return len(lengths), cells


if __name__ == "__main__":
    assert __debug__
    rows = arrivals()
    checked = signed(rows)
    roots, cells = decomposition(rows)
    print(f"{sum(map(len, rows))} arrivals through shortcut time {N}, "
          f"{roots} roots, {cells} strict cells, {checked} signed coefficients")
