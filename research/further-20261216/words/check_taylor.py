"""Exact integer checks for the finite trees in TAYLOR.md."""
import json
from itertools import combinations_with_replacement
from math import gcd
from pathlib import Path

labels = range(6)
zero = (0,) * 6
columns = [(tuple(w.count(i) for i in labels), zero)
           for n in (2, 3) for w in combinations_with_replacement(labels, n)]
columns += [(zero, tuple(int(i == j) for j in labels)) for i in labels]


def fixed_row(tag, lo, hi, d, e):
    m = tuple(x - y for x, y in zip(d, e))
    kind, *indices = tag
    if kind == "a" and indices == [0]:
        return 63092 * d[0] - hi * m[0]
    if kind == "k" and len(indices) == 1 and 1 <= indices[0] <= 5:
        i = indices[0]
        return (lo * e[i] + (100000 - hi) * m[i - 1]
                - 36908 * (d[i] - d[i - 1]))
    if kind == "b" and len(indices) == 2 and 0 <= indices[0] < indices[1] < 6:
        i, j = indices
        return max(d[i] + d[j] - 1, 0) - e[i] - e[j]
    if kind == "w":
        if indices == [1, 2, 2, 2, 2, -2]:
            support = d[0] != 0 or sum(d[1:5]) != d[5]
            return m[0] + m[1] - int(support)
        if indices == [1, 1, 1, 1, 2, -1]:
            support = d[4] != 0 or sum(d[:4]) != d[5]
            return m[0] + m[4] - int(support)
    raise ValueError(("Invalid fixed row", tag))


def row_vector(tag, lo, hi):
    row = [fixed_row(tag, lo, hi, d, e) for d, e in columns]
    factor = gcd(*row)
    if not factor:
        raise ValueError("Zero row")
    return [v // factor for v in row]


def alternatives(tag):
    kind, j, S, r = tag
    if (kind != "T" or not 2 <= j < 6 or r < 1 or len(S) < 2
            or S != sorted(set(S)) or S[0] < 0 or S[-1] >= j):
        raise ValueError(("Invalid Taylor row", tag))
    rows = [[], [], [], []]
    for d, e in columns:
        total = sum(d[i] for i in S)
        q = min(total, d[j])
        gains = (d[j] - e[j], r * (d[S[0]] - e[S[0]]))
        costs = (d[j], total + (r - 1) * d[S[-1]])
        for a in range(2):
            for b in range(2):
                rows[2 * a + b].append(q + gains[a] - costs[b])
    return rows


def verify(tree, rows, path):
    if tree[0][0] == "T":
        if len(tree) != 5:
            raise ValueError("Each Taylor split needs all four children")
        return sum(verify(child, rows, path + [extra])
                   for extra, child in zip(alternatives(tree[0]), tree[1:]))
    values = [0] * len(columns)
    for index, weight in tree:
        if type(weight) is not int or weight <= 0:
            raise ValueError("Expected a positive integer coefficient")
        row = rows[index] if index >= 0 else path[-index - 1]
        for c, v in enumerate(row):
            values[c] += weight * v
    if min(values) <= 0:
        raise ValueError("Combination is not strictly positive")
    return 1


def main():
    if 3 ** 63092 >= 2 ** 100000:
        raise ValueError("Lower clock constant")
    filename = Path(__file__).with_name("taylor_certificates.json")
    tags, forest = json.loads(filename.read_text())
    start = 94000
    leaves = 0
    for lo, hi, tree in forest:
        if lo != start or hi <= lo:
            raise ValueError("Missing interval")
        start = hi
        rows = [row_vector(tag, lo, hi) for tag in tags]
        leaves += verify(tree, rows, [])
    if start != 96000:
        raise ValueError("Missing endpoint")
    print(f"Verified {len(forest)} trees, {leaves} leaves and "
          f"{len(columns)} columns per leaf.")


if __name__ == "__main__":
    main()
