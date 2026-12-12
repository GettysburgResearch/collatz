"""Exact finite checks for the record and stopping conventions.

Run from this directory with python -X utf8 -B check_cones.py.
No assertion of an asymptotic estimate is tested here.
"""
from collections import Counter
from fractions import Fraction
from itertools import product


def update(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def data_until_four(x):
    vals, z, d = [x], [0], [0]
    while x != 4:
        assert len(vals) <= 500
        z.append(z[-1] + 1 - 2 * (x % 2))
        d.append(d[-1] + 22 - 35 * (x % 2))
        x = update(x)
        vals.append(x)
    return vals, z, d


def strict_records(scores):
    ans = [0]
    for t, s in enumerate(scores[1:], 1):
        if s > scores[ans[-1]]:
            ans.append(t)
    return ans


def first_positive_after_four(deficit, m):
    # Score scaled by m. After s positive dates at 4 it increases by
    # m+s if s odd and 2m+s if s even.
    assert deficit >= 0
    candidates = []
    for first in (1, 2):
        need = deficit - m * first + 1
        candidates.append(first + 2 * max(0, (need - first + 1) // 2))
    return min(candidates)


def check_paths():
    total, ties, empty, after_four = 0, 0, 0, 0
    counts = Counter()
    for x in range(3, 16385):
        path, z, d = data_until_four(x)
        records = strict_records(d)
        for left, right in zip(records, records[1:]):
            assert max(d[left:right]) == d[left] < d[right]
            assert 1 <= d[right] - d[left] <= 22
            assert z[right] - z[left] <= 1
        for m in (4, 5, 6, 9, 12, 17):
            total += 1
            s = [m * value + i for i, value in enumerate(z)]
            reverse = records[::-1]
            backward = [s[reverse[0]] - s[i] for i in reverse]
            # The minimum must be the last such minimum in reversed time.
            minimum = min(backward)
            k = max(i for i, a in enumerate(backward) if a == minimum)
            if backward.count(minimum) > 1:
                ties += 1
            time = reverse[k]
            if time == 0:
                empty += 1
            assert time == s.index(max(s))
            assert all(i in records for i in strict_records(s))
            assert all(s[i] <= s[time] for i in range(time, len(s)))
            assert all(s[i] < s[time] for i in range(time))
            assert (time == 0) == (max(s) == 0)
            if time == 0:
                after_four += 1
                lag = first_positive_after_four(-s[-1], m)
                date, y, v = 0, 4, s[-1]
                while v <= 0:
                    v += m * (1 - 2 * (y % 2)) + 1
                    y = update(y)
                    date += 1
                assert lag == date
                first = len(path) - 1 + lag
            else:
                first = next(t for t, a in enumerate(s) if a > 0)
            # At c=2 the comparison uses integer arithmetic, including ties.
            finite = 4 ** first > (3 ** first) * (x ** 4)
            y, v, j = x, 0, 0
            ok = True
            while 4 ** (j + 1) <= 3 ** (j + 1) * x ** 4:
                j += 1
                v += m * (1 - 2 * (y % 2)) + 1
                y = update(y)
                if v > 0:
                    ok = False
                    break
            assert finite == ok
            counts[m] += int(ok)
    assert ties and empty and after_four
    return total, ties, empty, dict(counts)


def reversed_legal(y, t, m):
    # For a fixed endpoint, take legal inverse words in reverse order.
    active = [(y, 0)]
    for i in range(1, t + 1):
        nxt = []
        for z, j in active:
            if m * (i - 2 * j) + i > 0:
                nxt.append((2 * z, j))
            if z % 3 == 2 and m * (i - 2 * j - 2) + i > 0:
                nxt.append(((2 * z - 1) // 3, j + 1))
        active = nxt
    return active


def check_haar():
    rows = 0
    for t in range(1, 9):
        for m in (4, 5, 9):
            weighted = 0
            for y in range(3, 3 + 3 ** t):
                for x, j in reversed_legal(y, t, m):
                    weighted += 3 ** j
                    a, z = x, 0
                    for _ in range(t):
                        z += a % 2
                        a = update(a)
                    assert a == y and z == j
            fair = 0
            for bits in product((0, 1), repeat=t):
                if all(m * (i - 2 * sum(bits[:i])) + i > 0
                       for i in range(1, t + 1)):
                    fair += 1
            assert Fraction(weighted, 3 ** t * 2 ** t) == Fraction(fair, 2 ** t)
            rows += 1
    return rows


if __name__ == "__main__":
    print("path/parameter pairs, backward ties, stopped roots, finite pass counts")
    print(check_paths())
    print("exact Haar rows", check_haar())
