"""Finite arithmetic checks for Spikes and the repeated-block windows."""
from collections import Counter
from functools import lru_cache


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def first_hit(x, cap=50000):
    count = 0
    for t in range(cap + 1):
        if x == 1:
            return t, count
        count += x % 2
        x = step(x)
    raise ValueError("finite check exceeded its cap")


def read_record(x, cap):
    """Read the last strict record above 2 using only the path to one."""
    assert x > 2
    y, j, q = x, 0, 0
    score = peak = 0
    for t in range(1, cap+1):
        score += 11 - 20*(x % 2)
        x = step(x)
        if score > peak:
            peak = score
            if x > 2:
                assert x < y
                y, j, q = x, t, (11*t-score)//20
        if x == 1:
            return t, y, j, q
    return None


@lru_cache(None)
def terminal(y):
    result = read_record(y, 2000)
    assert result and result[1:] == (y, 0, 0)
    return result[0]


def check_records():
    counts = Counter()
    nonunit = set()
    for n in range(3, 15):
        window = Counter()
        for x in range(2**n, 2**(n+1)):
            complete = read_record(x, 2000)
            short = read_record(x, 6*n)
            assert complete is not None
            t, y, j, q = complete
            assert short == (complete if t <= 6*n else None)
            assert t == j + terminal(y)
            if y % 3 == 0:
                assert q == 0 and x == y << j
                if y > 4:
                    nonunit.add(y)
            if 5*n < t <= 6*n:
                window[y] += 1
            counts["records"] += 1

        counts["late"] += sum(window.values())
        counts["maxima"] += max(window.values(), default=0)

    for y in nonunit:
        assert y % 2 == 1
        z = step(y)
        t, w, h, q = read_record(z, 2000)
        assert w % 3 and w <= 2*y
        assert 0 <= 11*h-20*q <= 9
        assert terminal(y) == 1 + h + terminal(w) == 1 + t
    counts["nonunit"] = len(nonunit)
    assert counts["late"] > 0 and counts["nonunit"] > 0
    return counts


def check_copies():
    counts = Counter()
    for n, m in [(5, 90), (7, 210), (9, 360)]:
        h = 0
        while (h+1)**3 <= m*m:
            h += 1
        for z in range(2**n, 2**(n+1)):
            x = (z << m) + z
            t, q = first_hit(x)
            e = z
            j = 0
            for _ in range(m):
                j += e % 2
                e = step(e)
            rem, grade = first_hit(3**j*z+e)
            assert (t, q) == (m+rem, j+grade)
            d = t+h-m
            if t <= 5*m:
                counts["early"] += 1
            elif 4**d < 3**d * 4**m:
                counts["middle"] += 1
            elif t <= 9*m:
                counts["last"] += 1
            else:
                counts["excluded"] += 1
    return counts


if __name__ == "__main__":
    print("record and window totals", dict(check_records()))
    print("repeated-block totals", dict(check_copies()))
