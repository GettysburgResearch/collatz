"""Exact finite checks from SURVIVORS.  No claims about the limiting law."""

from collections import Counter
from math import sqrt


def shortcut(n, d):
    """Take a shortcut from n/3^d, retaining the displayed denominator."""
    if n % 2 == 0:
        return n // 2, d
    if d == 0:
        return (3 * n + 1) // 2, 0
    return (n + 3 ** (d - 1)) // 2, d - 1


def after(n, d, length):
    q = 0
    for _ in range(length):
        q += n % 2
        n, d = shortcut(n, d)
    return q, n, d


def success(n, d, count):
    assert count >= d
    for _ in range(count):
        while n % 2 == 0:
            n //= 2
        n, d = shortcut(n, d)
    return n & (n - 1) == 0


def signs(x):
    return (x > 0) - (x < 0)


def check(d):
    n = 2 * d
    start, mod = 1 << n, 3**d
    t = d
    histogram = Counter()
    for a in range(start, 2 * start):
        first, second = a, a + mod
        end = [after(b, d, n) for b in (first, second)]
        # Both tapes are the same as those of ordinary integer lifts.
        x = a * pow(mod, -1, start) % start
        lift = [after(x + i, 0, n) for i in (0, 1)]
        assert [e[0] for e in end] == [e[0] for e in lift]
        assert (end[0] == end[1]) == (lift[0] == lift[1])
        for b in (first, second):
            q, state, r = after(b, d, t)
            assert r == d - q
            v = a >> t
            # Equation (9), including exact unit change with the unread input.
            assert after(b + (1 << t), d, t) == (q, state + 1, r)
            assert state >= v
            for h in (0, 1, n):
                assert success(b, d, d + h) == success(state, r, r + h)
        if end[0] == end[1]:
            assert success(first, d, d + n) == success(second, d, d + n)
        else:
            histogram[signs(end[1][0] - end[0][0])] += 1
    assert sum(histogram.values()) > 0
    print(d, sum(histogram.values()), dict(sorted(histogram.items())))


def coefficients():
    # Check (1), (3), (11) from the four orientation and sign mixtures.
    split = 1 / sqrt(2)
    for i in range(9):
        p = i / 8
        for j in range(9):
            b = j / 8
            both = (1 - split) * (p * p + b * b) / 2 + split * p * b
            q = (p + b) / 2
            mismatch = p * (1 - p) + b * (1 - b) + split * (p - b) ** 2
            assert abs(2 * (q - both) - mismatch) < 1e-12
            assert abs(both - q * q + (sqrt(2) - 1) * (p - b) ** 2 / 4) < 1e-12


if __name__ == "__main__":
    coefficients()
    for d in range(1, 8):
        check(d)

