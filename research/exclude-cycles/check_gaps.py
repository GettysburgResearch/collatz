"""Integer checks for the finite coefficient bound in Adjacent.md."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter, defaultdict
from functools import lru_cache


BOUNDS = (64, 668452, 37680, 126496, 299680, 589824, 1032976, 1668640)


def alphabet(q):
    m = 3 ** len(q)
    a = (0,)
    for v in reversed(q):
        a = tuple((1 + 3 * x) * pow(2, -v - g, m) % m
                  for g in (1, 2) for x in a)
    return tuple(sorted(a))


def sample(q):
    """Independent check at selected shifts, with depth-bounded recursion."""
    m = 3 ** len(q)
    a = alphabet(q)
    assert len(set(a)) == 2 ** len(q)

    def slices(row):
        by_difference = defaultdict(list)
        for x, y in product(row, repeat=2):
            by_difference[(x - y) % m].append(x)
        return (tuple(x - w[0] for x in w) for w in by_difference.values())

    @lru_cache(None)
    def rec(row, depth):
        if len(row) == 1 or depth == 1:
            return (len(row)**2,) * depth
        tail = (rec(b, depth - 1) for b in slices(row))
        return (len(row)**2,) + tuple(map(sum, zip(*tail)))

    diffs = Counter((x - y) % m for x, y in product(a, repeat=2))
    out = (len(a), sum(n**3 for n in diffs.values())) + rec(a, 7)[1:]
    rec.cache_clear()
    return out


def coefficients():
    c = [Q(1)]
    for s in (2, 2, 2, 2, 2, 3):
        z = c[0] / s
        c = [(1 - z - sum(c[1:])) / 2, z / 2] + [x / 2 for x in c[1:]]
    return c


def main():
    assert __debug__
    for q in ((0,)*6, (0, 0, 26, 0, 2, 0), (0, 0, 37, 9, 4, 1)):
        v = sample(q)
        assert len(v) == len(BOUNDS) and all(x <= y for x, y in zip(v, BOUNDS))
        assert v == sample((23, 58, q[2] + 54, q[3] + 18, q[4] + 6, q[5] + 2))

    c = coefficients()
    assert [6144 * x for x in c] == [2218, 341, 255, 126, 60, 24, 48]
    used = BOUNDS[:2] + BOUNDS[3:]
    size = 1
    for e, n in zip(c, used):
        size *= n ** int(e * 6144)
    # P/(6 gamma) < 0.4988, with P = log2(size) / 6144.
    assert (size**16).bit_length() * 2500 < (3 ** (16 * 6 * 6144)).bit_length() * 1247 - 1247
    print("Sample checks and 0.4988 cost bound passed.")


if __name__ == "__main__":
    main()
