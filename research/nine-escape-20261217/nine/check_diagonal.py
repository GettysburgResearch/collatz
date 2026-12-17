"""Finite controls for DIAGONAL.md. Run with python3 -B check_diagonal.py."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache

from check_transfer import require, shortcut, words, numerator, strict


@lru_cache(None)
def legal(y, n, s):
    """Triples (positions, real intercept, odd starting integer) at fixed total."""
    if n == s == 0:
        return [((), F(0), y)]
    if not 1 <= n <= s:
        return []
    result = []
    for p in words(n, s):
        d = numerator(p, s)
        if ((y << s) - d) % 3**n:
            continue
        x = ((y << s) - d) // 3**n
        require(x > 0 and x % 2, y, p, x)
        result.append((p, F(d, 1 << s), x))
    return result


def check_words():
    tested = records = 0
    for y in range(1, 22):
        for n in range(1, 12):
            for s in range(n, 13):
                for p, z, x in legal(y, n, s):
                    v = x
                    seen = []
                    for j in range(s):
                        if v % 2:
                            seen.append(s - j)
                        v = shortcut(v)
                    require(v == y and tuple(reversed(seen)) == p, x, y, p)
                    weight = F(3**n, 1 << s)
                    require(weight / (y - z) == F(1, x))
                    ell = [0] + [4 * u - 7 * j for j, u in enumerate(p, 1)]
                    d = ell.index(min(ell))
                    cuts = []
                    for j in range(n + 1):
                        u = p[j - 1] if j else 0
                        tail = tuple(a - u for a in p[j:])
                        if all(ell[j] < t for t in ell[:j]) and strict(tail):
                            cuts.append(j)
                    require(cuts == [d], p, cuts)
                    u = p[d - 1] if d else 0
                    z0 = F(numerator(p[:d], u), 1 << u)
                    a0 = F(3**d, 1 << u)
                    v0 = (y - z0) / a0
                    require(v0.denominator == 1 and v0 > 0)
                    tail = tuple(a - u for a in p[d:])
                    z1 = F(numerator(tail, s - u), 1 << (s - u))
                    require(z0 + a0 * z1 == z)
                    require((v0 - z1) / F(3**(n - d), 1 << (s - u)) == x)
                    tested += 1
                    records += d == n
    require(tested and records)
    return tested, records


@lru_cache(None)
def mass(y, n, bound):
    table = Counter()
    for s in range(n, bound + 1):
        for _, z, _ in legal(y, n, s):
            table[z] += F(3**n, 1 << s)
    return table


def push(table, a, z=0):
    return Counter({a * x + z: a * v for x, v in table.items()})


def check_recursion():
    splits = laps = 0
    for n in range(1, 10):
        for h in range(max(n, 2), 13):
            for y in range(1, 13):
                shifted = push(mass(2 * y, n, h - 1), F(1, 2))
                if y % 3 == 2:
                    shifted += push(mass((2 * y - 1) // 3, n - 1, h - 1),
                                    F(3, 2), F(1, 2))
                require(shifted == mass(y, n, h), n, h, y)
                splits += 1
            # A two-edge finite lap needs a positive grade still unread
            # after its first edge. The limiting recursion has no such issue.
            if n < 2:
                continue
            for y in (1, 2):
                shift = 2 if y == 1 else 1
                side = push(mass(4, n, h - shift), F(y, 4))
                lap = push(mass(y, n - 1, h - 2), F(3, 4), F(y, 4))
                require(side + lap == mass(y, n, h), n, h, y)
                laps += 1
    return splits, laps


def slope(y, b, delta, a):
    """Scalar contribution of a unit atom of E_y, summed as a geometric tail."""
    m = 0
    while a**m * (y - b) > delta:
        m += 1
    require(m >= 1)
    reduced = a**m * (y - b) / delta
    require(a < reduced <= 1)
    return a**m / (delta * (1 - a))


def check_kernel():
    checked = 0
    for y in (1, 2):
        a = F(3, 4)
        for b in mass(4, 2, 10):
            z = y * b / 4
            for m in range(1, 13):
                for r in [a**m, F(7, 8) * a**m]:
                    delta = (y - z) * r
                    g = slope(y, z, delta, a)
                    require(slope(y, z, delta * a, a) == g)
                    require(a < g * (1 - a) * (y - z) <= 1)
                    checked += 1
    require(checked)
    return checked


if __name__ == "__main__":
    w, r = check_words()
    s, l = check_recursion()
    print(f"Legal inverse words: {w}, full records: {r}")
    print(f"Finite first-bit splits: {s}, lap splits: {l}")
    print(f"Exact periodic slope comparisons: {check_kernel()}")
