"""Finite exact checks for Conditional first passage. Python 3.10+."""

from collections import Counter
from fractions import Fraction as F
from functools import lru_cache


def first_hits(t, n, m, i=0, s=0, a=F(1), b=F(0)):
    """Enumerate all lists ending at first passage."""
    if a > t:
        q = 3**i
        yield i, b.numerator * pow(b.denominator, -1, q) % q, a, b
    elif i < n:
        for g in range(1, m - s + 1):
            y = 3 * a / 2**g
            yield from first_hits(t, n, m, i + 1, s + g, y, b + y / 3)


@lru_cache(maxsize=None)
def walk(t, n, m):
    """Auxiliary probability from the recursion on the next gap."""
    if t < 1:
        return F(1)
    if not n or not m:
        return F(0)
    return sum(F(3, 4**g) * walk(t * 2**g / 3, n - 1, m - g)
               for g in range(1, m + 1))


def prediction(t, n, m, d):
    result = Counter()

    def add_prefix(length, time, slope, offset):
        if length == d:
            z = offset.numerator * pow(offset.denominator, -1, 3**d) % 3**d
            result[z] += (slope/t)**2 * walk(t/slope, n-d, m-time)
            return
        for g in range(1, m - time + 1):
            y = 3 * slope / 2**g
            add_prefix(length + 1, time + g, y, offset + y/3)

    add_prefix(0, 0, F(1), F(0))
    return result


def check(t, n, m, d):
    # This sufficient condition applies on every trit class.
    assert t >= max(1, 3 * (F(3, 2)**d - 1))
    assert d < min(n, m)
    hit, kept = Counter(), Counter()
    union = set()
    mass, pred = Counter(), Counter()
    for i, z, a, b in sorted(first_hits(t, n, m)):
        assert i > d and t < a <= F(3, 2) * t
        key = z % 3**d
        cell = F(1, 3**(i - d))
        mass[key] += cell
        pred[key] += (a/t)**2 * cell
        if all((j, z % 3**j) not in union for j in range(d + 1, i + 1)):
            hit[key] += cell
            union.add((i, z))
        if b <= 6 * t:
            kept[key] += cell
    assert prediction(t, n, m, d) == pred
    for z, r in pred.items():
        assert r / 189 <= hit[z] <= mass[z] <= r
        assert kept[z] >= F(2, 9) * r
    return len(pred), sum(hit.values()) < sum(mass.values())


def main():
    tests = cells = overlaps = 0
    for d in range(5):
        for t in map(F, [1, F(3, 2), 2, 4, 8, 16, 32]):
            if t < 3 * (F(3, 2)**d - 1):
                continue
            for n, m in [(5, 9), (9, 13), (14, 16)]:
                count, overlap = check(t, n, m, d)
                tests += 1
                cells += count
                overlaps += overlap
    assert overlaps
    print(f"OK: {tests} settings, {cells} nonzero cells, {overlaps} settings with overlaps")


if __name__ == "__main__":
    main()
