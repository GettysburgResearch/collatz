"""Exact finite tests for the reflected word construction in CARRIES.md."""

from collections import defaultdict
from itertools import combinations


def lead(word):
    total = 0
    for i, bit in enumerate(word):
        if bit:
            total = 3 * total + 2**i
    return total


def walk(x, t):
    word = []
    row = [x]
    for _ in range(t):
        e = x % 2
        word.append(e)
        x = ((3 if e else 1) * x + e) // 2
        row.append(x)
    return word, row


def checks(t):
    j = t // 2
    v = 3**j
    table = defaultdict(set)
    assert 15**20 > 3**11 * 8**20  # 3^(11/20) < 15/8, hence C_0 < 8.
    N = 2 ** ((10 * 2**t - 1) // v).bit_length()
    assert N < 2**t
    for ones in combinations(range(t), j):
        word = [int(i in ones) for i in range(t)]
        if any(20 * sum(word[i:]) >= 11 * (t - i) for i in range(t)):
            continue
        d = lead(word)
        b = d % v
        u = 1 + d // v
        assert 0 < d <= 8 * 2**t and b % 3
        assert d == b + v * (u - 1)
        assert u not in table[b]
        table[b].add(u)
        y = v + (pow(2**t, -1, v) * b % v)
        e = next(a for a in range(2, 8) if 2**a * y % 9 == 4)
        z = (2**e * y - 1) // 3
        suffix, suffix_states = walk(z, e)
        assert z % 3 == 1 and suffix == [1] + [0] * (e - 1) and suffix_states[-1] == y
        h = (2**t * y + v - 1) // v
        x = h - u
        assert x > 0 and h - N <= x < h
        assert x * v + d == 2**t * y
        actual, row = walk(x, t)
        assert actual == word and row[-1] == y and y not in row[:-1]
        lifted, other = walk(x + 2**t, t)
        assert lifted == word
        for i in range(t + 1):
            assert other[i] - row[i] == 2 ** (t - i) * 3 ** sum(word[:i])
        assert other[-1] == y + v
        assert (2**t * other[-1] + v - 1) // v - (x + 2**t) == u
    return sum(map(len, table.values())), len(table)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    rows = [checks(t) for t in range(8, 17)]
    assert min(a for a, _ in rows) > 0
    print("Checked", sum(a for a, _ in rows), "strict paths in",
          sum(b for _, b in rows), "nonempty cells")


if __name__ == "__main__":
    main()
