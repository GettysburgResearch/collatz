"""Finite examples and exact consistency tests for TARGETS.md.

Standard Python only. These examples make no assertion about rates of
convergence, missing basins or the onset of any asymptotic theorem.
"""

from collections import Counter
from math import gcd


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def path(x, t):
    out = [x]
    for _ in range(t):
        out.append(shortcut(out[-1]))
    return out


def word(xs):
    return tuple(x % 2 for x in xs[:-1])


def grade(xs):
    return sum(word(xs))


def cap(x, y, m, t):
    return 0 < 8 * (y * 2**t - 3**m * x) < 2**t


def first_hit(xs, y, m):
    return xs[-1] == y and grade(xs) == m and all(v > y for v in xs[:-1])


def factors(x):
    out = Counter()
    assert x
    x = abs(x)
    p = 2
    while p * p <= x:
        while x % p == 0:
            out[p] += 1
            x //= p
        p += 1 if p == 2 else 2
    if x > 1:
        out[x] += 1
    return out


def record(x, bound):
    return tuple((p, v) for p, v in factors(x).items() if p <= bound or v >= 2)


def squarefree(x):
    return all(a == 1 for a in factors(x).values())


def check_replay():
    for x in range(1, 128):
        for s in range(8):
            xs = path(x, s)
            for v in (1, 7, 13):
                ys = path(x + 2**s * v, s)
                assert word(xs) == word(ys)
                for i, (a, b) in enumerate(zip(xs, ys)):
                    assert b - a == 2 ** (s - i) * 3 ** grade(xs[: i + 1]) * v


def check_caps():
    seen = 0
    for x in range(1, 4097):
        xs = path(x, 60)
        m = 0
        for t, y in enumerate(xs[1:], 1):
            m += xs[t - 1] % 2
            if 4 * (y * 2**t - 3**m * x) < 2**t:
                assert min(xs[:t]) > y
                seen += 1
    assert seen
    return seen


def candidates(prefix, y, m):
    s = len(prefix)
    t = s + 2 * (m - sum(prefix))
    residue, = (x for x in range(2**s) if word(path(x, s)) == prefix)
    lo = ((8 * y - 1) * 2**t) // (8 * 3**m) + 1
    hi = (y * 2**t - 1) // 3**m
    for x in range(lo + (residue - lo) % 2**s, hi + 1, 2**s):
        assert cap(x, y, m, t)
        xs = path(x, t)
        if xs[-1] == y and grade(xs) == m:
            assert first_hit(xs, y, m) and word(xs)[:s] == prefix
            yield xs


def find_common():
    prefix = (1, 0, 1, 1)
    targets = (1, 5, 7)
    bound = len(prefix)
    for m in range(32, 77, 2):
        rows = []
        for y in targets:
            row = {}
            for xs in candidates(prefix, y, m):
                key = tuple(record(x, bound) for x in xs[: bound + 1])
                row.setdefault(key, xs[0])
            rows.append(row)
        common = set(rows[0]).intersection(*rows[1:])
        if common:
            key = min(common)
            return m, key, tuple(row[key] for row in rows)
    raise AssertionError("common record not found")


def check_common(m, key, starts):
    prefix, targets = (1, 0, 1, 1), (1, 5, 7)
    r, t = len(prefix), 2 * m - 2
    assert len(starts) == len(targets)
    for x, y in zip(starts, targets):
        xs = path(x, t)
        assert cap(x, y, m, t) and first_hit(xs, y, m)
        assert word(xs)[:r] == prefix
        assert tuple(record(a, r) for a in xs[: r + 1]) == key


def find_lift():
    # The first two odd gaps of 3 are 1 and 4, taking it through 5 to 1.
    prefix = word(path(3, 6))
    assert prefix == (1, 1, 0, 0, 0, 1)
    for m in range(32, 74, 2):
        for xs in candidates(prefix, 7, m):
            lifted = xs[0], xs[1], xs[5]
            quotients = []
            for y, x in zip(lifted, (3, 5, 1)):
                q, rem = divmod(y, x)
                if rem or q <= 1 or gcd(q, 2 * 3 * 5 * 7) != 1:
                    break
                if not squarefree(q) or any(gcd(v, q) != 1 for v in quotients):
                    break
                quotients.append(q)
            if len(quotients) == 3:
                return m, lifted, tuple(quotients)
    raise AssertionError("lift not found")


if __name__ == "__main__":
    check_replay()
    print("strict-cap tests", check_caps())
    common = find_common()
    check_common(*common)
    print("common record (m, record, starts)", common)
    print("lift (m, lifted states, quotients)", find_lift())
