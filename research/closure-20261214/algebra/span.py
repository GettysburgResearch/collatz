"""Check SPAN clock duality and the critical cut on finite inverse trees."""

from collections import defaultdict
from fractions import Fraction


def tx(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def v2(x):
    return (x & -x).bit_length() - 1


def check(y, n):
    # Give the terminal a positive artificial deficit. The common scale
    # recurs by the same homogeneous rule on all earlier dates.
    rows = [{y: 0}]
    for _ in range(n):
        row = {}
        for x, q in rows[-1].items():
            row[2 * x] = q
            if x % 3 == 2:
                row[(2 * x - 1) // 3] = q + 1
        rows.append(row)
    rows.reverse()
    total = max(rows[0].values())
    Q = [total - max(row.values()) for row in rows]
    assert all(v - u in (0, 1) for u, v in zip(Q, Q[1:]))
    groups = defaultdict(list)
    for x, q in rows[0].items():
        groups[total - q].append(x)

    count = 0
    pairs = 0
    for k, starts in groups.items():
        X = Fraction((y + 2) << n, 3**(total - k))
        r = max(i for i, value in enumerate(Q) if value == k)
        assert max(min(n, v2(x)) for x in starts) == r
        for j in range(n + 1):
            assert {x >> j for x in starts if x % (1 << j) == 0} == {
                u for u, q in rows[j].items() if total - q == k
            }
        if 2 <= r < n:
            z = next(u for u, q in rows[r].items() if total - q == k)
            assert z & 1
            a, b = z << r, (4 * z + 1) << (r - 2)
            assert a in starts and b in starts and b - a == 1 << (r - 2)
            pairs += 1
        for x in starts:
            sites, heights = [x], [X]
            for _ in range(n):
                heights.append(heights[-1] * (3 if sites[-1] & 1 else 1) / 2)
                sites.append(tx(sites[-1]))
            assert sites[-1] == y and heights[-1] == y + 2
            for m in range(min(n, v2(x)) + 1):
                j = min(range(m, n + 1), key=heights.__getitem__)
                q = sum(t & 1 for t in sites[m:j])
                W = X / heights[j]
                assert W == Fraction(1 << j, 3**q)
                beta = sites[j] - Fraction(3**q, 1 << (j - m)) * sites[m]
                assert 0 <= 3 * beta <= j - m
                assert W <= X - x == W * (heights[j] - sites[j] + beta)
                count += 1
    return count, pairs


def main():
    totals = [check(y, 14) for y in range(3, 160)]
    print("origin cuts, spacing pairs", *map(sum, zip(*totals)))


if __name__ == "__main__":
    main()

