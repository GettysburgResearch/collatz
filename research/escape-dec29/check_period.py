"""Finite recurrence, pole and period checks for Period.md. Python 3.12."""
from itertools import combinations


def next_table(previous):
    height = len(previous)
    modulus = 3*len(previous[0])
    table = [[0] * modulus]
    doubled = [(2*y) % modulus for y in range(modulus)]
    for n in range(1, height):
        old, lower = table[-1], previous[n-1]
        table.append([old[dy] + (lower[dy//3] if dy % 3 == 1 else 0)
                      for dy in doubled])
    return table


def forward_replay(table, d, r, a):
    """Enumerate compositions using the closed affine relation and re-run S."""
    modulus = 3**(r+d)
    for n in range(d, 11):
        for w in range(1, modulus):
            if w % 3 == 0:
                continue
            y = w + (0 if w % 2 else modulus)
            seen = set()
            for cuts in combinations(range(1, n), d-1):
                starts = (0,) + cuts
                C = sum((1 << i) * 3**(d-j-1) for j, i in enumerate(starts))
                x, rem = divmod((y << n) - C, 3**d)
                if rem or x % (3**r) != a:
                    continue
                z, g = x, 0
                assert z > 0 and z % 2
                for _ in range(d):
                    z = 3*z+1
                    gap = (z & -z).bit_length()-1
                    z >>= gap
                    g += gap
                assert z == y and g == n and x not in seen
                seen.add(x)
            assert len(seen) == table[n][w]


def certify(table, d, r, a, parent):
    modulus = 3**(r+d)
    q = 2 * (modulus//3)
    length = len(table)
    count = 0
    for y in range(1, modulus):
        if y % 3 == 0:
            assert not any(row[y] for row in table)
            continue
        count += 1
        vals = [row[y] for row in table]
        step = [vals[i] - (vals[i-q] if i >= q else 0) for i in range(length)]
        for _ in range(d-1):
            step = [x-y0 for x, y0 in zip(step, [0]+step)]
        assert not any(step[q+d:])
        assert sum(step) == 1
        sign = 1 if d == 1 else (-1)**d
        assert (sum(step[::2]) - sum(step[1::2]) - sign*y) % 3 == 0
        if r:
            # Equidistribution error, multiplied by 3.
            base = parent[d]
            err = [3*vals[i] - base[i][y % (modulus//3)] for i in range(length)]
            assert err[1:-q] == err[q+1:]
    if r+d <= 3:
        forward_replay(table, d, r, a)
    return count


if __name__ == "__main__":
    N = 5
    rows = 4*3**(N-1) + N + 4
    saved = {}
    for r in range(N):
        count = 0
        for a in range(3**r):
            parent = saved[r-1, a % (3**(r-1))] if r else None
            base = [int(i == a) for i in range(3**r)]
            tables = {0: [base] + [[0]*len(base)]*(rows-1)}
            for d in range(1, N-r+1):
                tables[d] = next_table(tables[d-1])
                count += certify(tables[d], d, r, a, parent)
            if r+1 < N:
                saved[r, a] = tables
        print("source trits", r, "unit cases", count, "lengths 0..", rows-1)
