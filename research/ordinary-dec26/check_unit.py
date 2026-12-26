"""Arithmetic replay of Unit.md. Requires Python 3.10+, no dependencies.

Verify the real controls for every date. To avoid searching N^2 centers
at every date we prove their separation once per size and check (1) on
the actual state and labeled date. No finite check assumes convergence.
"""

import argparse
from itertools import product
from random import Random


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def write_step(z, r, bit):
    lo = 3 * z // 2
    if not z & 1:
        return lo
    even = lo + (lo & 1)
    odd = 2 * lo + 1 - even
    if bit and ((r == 0 and even % 8) or r == 1):
        return even
    return odd


def ancestor(z, gap):
    assert gap >= 0
    return 2 * ((z << gap) // (2 * 3 ** gap)) + 1


def read_bit(z, gap):
    end = ancestor(z, gap)
    second = (2 * end + 1) // 3
    first = (2 * second + 1) // 3
    return int(not (first & second & 1))


def contract(x):
    z = (x + 1) // 2
    y = 3 * z - 1
    if z % 4 != 3:
        return y - y % 4 + 2
    if z % 8 == 7:
        return y
    return y + (1 if (9 * (z // 8) + 3) % 4 == 3 else -1)


def local_tests():
    for z in range(1, 8192, 2):
        for bit in (0, 1):
            s = z
            for r in range(3):
                v = write_step(s, r, bit)
                assert abs(2 * v - 1 - shortcut(2 * s - 1)) <= 1
                s = v
            assert s & 1 and read_bit(s, 0) == bit and ancestor(s, 3) == z
    for x in range(513, 32768, 2):
        z = (x + 1) // 2
        h = 2 if z % 4 != 3 else 3 if z % 8 == 7 else 5
        y = x
        for j in range(h):
            if y & 1:
                assert not j or y > x
                new = contract(y)
                assert abs(new - shortcut(y)) <= 1
                y = new
            else:
                y //= 2
        assert y & 1 and 8 * (y + 4) >= 3 * x and 7 * y <= 6 * x


def parameters(p):
    n = 1024 * p ** 3
    b = 3 << (n - 2)
    length = 3 * p * (2 * p + 1)
    h = (b >> length) * 3 ** length
    band = n ** 2 << (4 * p + 30)
    # Any two centers have ratio 3^j / 2^k or its reciprocal,
    # or differ by at least a factor two. Check both close k values.
    assert (band << (n // 8 + 4)) < b
    a = 1
    for _ in range(n):
        a *= 3
        k = a.bit_length()
        if k <= n + 2:
            assert (1 << (k - 1)) + (1 << max(0, k - 1 - n // 8)) <= a
            assert a <= (1 << k) - (1 << max(0, k - n // 8))
    return n, b, length, h, band


def write_or_read(i, z, b, length):
    initial = ancestor(z, i)
    v = (initial - b // 2 - 1) // 2
    w = v.bit_length() - 1
    m = (w // 2) * w

    def data(j):
        if j < 0:
            return 0
        if j < w:
            return v >> j & 1
        return read_bit(z, i - 3 * (j - w + 1))

    if i >= length:
        return data(m + w - 1)
    j, r = divmod(i, 3)
    if j < m:
        out = 110 >> (4 * data(j - 2) + 2 * data(j - 1) + data(j)) & 1
    else:
        out = 0
    return 2 * write_step(z, r, out) - 1


def odd_step(x, i, q, params):
    n, b, length, h, _ = params
    z = (x + 1) // 2
    if i < length:
        return write_or_read(i, z, b, length)
    if i == n - 1:
        y = shortcut(x)
        return y + ((y & 1) ^ (x < b))
    if i >= n - 4:
        rise = True
    elif x >= 2 * h:
        rise = x < 8 * h
    elif i == q:
        rise = not write_or_read(i, z, b, length)
    else:
        rise = x < b // 64
    return shortcut(x) | 1 if rise else contract(x)


def cone(row):
    while len(row) > 1:
        row = tuple(int((b or c) and not (a and b and c))
                    for a, b, c in zip(row, row[1:], row[2:]))
    return row[0]


def check(row, params):
    n, b, length, h, band = params
    v = (1 << len(row)) + sum(bit << j for j, bit in enumerate(row))
    initial = x = b + 4 * v + 1
    assert x.bit_length() == n
    q, power = 0, 1
    descent = False
    for i in range(n):
        assert b // 1024 <= x <= 256 * h
        assert abs((x << i) - ((3 * power) << (n - 2))) <= power * band
        if x & 1:
            y = odd_step(x, i, q, params)
            assert abs(y - shortcut(x)) <= 1
            q += 1
            power *= 3
        else:
            y = x // 2
        if i < length:
            assert y & 1
        x = y
        descent |= x < initial
    assert descent == (x & 1) == cone(row)
    return descent


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--long", action="store_true", help="include 65,536-bit paths")
    args = parser.parse_args()
    local_tests()
    rng = Random(310)
    for p in ((1, 2, 4) if args.long else (1, 2)):
        params = parameters(p)
        counts = [0, 0]
        for t in range(1, p + 1):
            w = 2 * t + 1
            cases = product(range(2), repeat=w) if p <= 2 else (
                (0,) * w, tuple(rng.randrange(2) for _ in range(w))
            )
            for row in cases:
                counts[check(row, params)] += 1
        print(f"Unit: {params[0]} bits, {counts[0]} no, {counts[1]} yes", flush=True)
