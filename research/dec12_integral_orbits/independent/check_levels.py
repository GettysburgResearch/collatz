"""Exact finite checks for FIRST_PASSAGE.md and LEVELS.md."""
from collections import Counter
from math import comb
from fractions import Fraction


def check(ok):
    if not ok:
        raise ArithmeticError("first-passage identity")


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def small():
    highest = 0
    for start in range(1, 401):
        x = start
        for i in range(1001):
            if x == 1:
                highest = max(highest, i)
                break
            x = step(x)
        check(x == 1)
    check((3**22) * 400**35 < 399**35 * 2**35)
    return highest


def hits(k, n):
    if n < k or k < 0 or (n - k) % 2:
        return 0
    if k == 0:
        return int(n == 0)
    p, rem = divmod(k * comb(n, (n + k) // 2), n)
    check(rem == 0)
    return p


def check_walk():
    for k in range(1, 81):
        for n in range(1, 161):
            check(hits(k, n) == hits(k - 1, n - 1) + hits(k + 1, n - 1))
            check(hits(k + 1, n + 1) * k * (n + k + 2)
                  == 2 * (k + 1) * n * hits(k, n))


def cut(n, x):
    count = total = 0
    negative = False
    max_d = 0
    early = 0
    for i in range(1, n + 1):
        count += x % 2
        total += 1 if x % 2 else -1
        negative = negative or total <= 0
        d = 22 * i - 35 * count
        if d > max_d:
            max_d = d
            early = i
        x = step(x)
    return x, total, early, negative


def inverse(u):
    yield 2 * u, 0
    if u % 3 == 2:
        yield (2 * u - 1) // 3, 1


def pieces(y, limit, kind):
    # N words have terminal minimum of D in reverse order.
    # B words are strict in D and first hits in reverse U.
    todo = [(y, 0, 0, 0, 0, -1)]
    while todo:
        u, n, q, du, min_d, max_before = todo.pop()
        d = 22 * n - 35 * q
        if (kind == "N" and d == min_d) or (kind == "B" and du > max_before):
            yield u, n, q, du
        if n < limit:
            for v, odd in inverse(u):
                dn = d + 22 - 35 * odd
                if kind == "B" and dn <= 0:
                    continue
                todo.append((v, n + 1, q + odd, du + 2 * odd - 1,
                             min(min_d, dn), max(max_before, du)))


def compare(y, limit):
    direct = Counter()
    weight = Fraction()
    front = [y]
    for n in range(limit + 1):
        for x in front:
            endpoint, k, r, bad = cut(n, x)
            check(endpoint == y)
            if not bad:
                direct[(x, n, k, r)] += 1
                weight += Fraction(3 ** ((n + k) // 2), 2**n)
        front = [v for u in front for v, _ in inverse(u)]
    split = Counter()
    weight2 = Fraction()
    for u, a, q0, h in pieces(y, limit, "N"):
        for x, r, q, l in pieces(u, limit - a, "B"):
            split[(x, a + r, h + l, r)] += 1
            weight2 += Fraction(3**q0, 2**a) * Fraction(3**q, 2**r)
    check(direct == split and weight == weight2)
    return sum(split.values())


if __name__ == "__main__":
    print(f"Shortcut times to 1 through 400 have maximum {small()}")
    check_walk()
    total = sum(compare(y, 18) for y in range(1, 129))
    print(f"{total} cut words over 128 positive targets through 18 dates")
