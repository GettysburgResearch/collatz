"""Finite checks for Exit.md. Keep check_unit.py alongside this replay."""

from bisect import bisect_right
from itertools import product
from random import Random

from check_unit import ancestor, cone, contract, odd_step, parameters, read_bit, shortcut, write_step


def action(x, i, q, params):
    n, b, length, h, _ = params
    if i == -1 or (i < length and q != i):
        return shortcut(x)
    read = i < length or (i < n - 4 and i == q and x < 2 * h)
    if not read:
        return odd_step(x, i, q, params)
    z = (x + 1) // 2
    v, r = divmod(ancestor(z, i) - b // 2 - 3, 6)
    w = v.bit_length() - 1
    m = (w // 2) * w
    if r or v <= 0 or w < 3 or w % 2 == 0 or 3 * m > length:
        return shortcut(x)

    def data(j):
        if j < 0:
            return 0
        if j < w:
            return v >> j & 1
        return read_bit(z, i - 3 * (j - w + 1))

    if i >= length:
        if data(m + w - 1):
            return contract(x)
        return shortcut(x) | 1
    j, r = divmod(i, 3)
    digit = 0
    if j < m:
        digit = 110 >> (4 * data(j - 2) + 2 * data(j - 1) + data(j)) & 1
    return 2 * write_step(z, r, digit) - 1


def hard(row, params):
    n, b, length, h, band = params
    v = (1 << len(row)) + sum(bit << j for j, bit in enumerate(row))
    x = b + 12 * v + 5
    initial = 2 * x - 1
    assert initial.bit_length() == n + 1 and initial % 3 == 0
    assert shortcut(shortcut(initial)) < initial
    assert abs(3 * (initial // 3) - 2 * b) <= 2 * band
    assert 3 * action(initial // 3, -1, -1, params) == 3 * x
    q, power = 0, 1
    drop = False
    for i in range(n):
        assert b // 1024 <= x <= 256 * h
        assert abs((x << i) - ((3 * power) << (n - 2))) <= power * band
        if x & 1:
            y = action(x, i, q, params)
            assert 3 * y - shortcut(3 * x) in (-2, 1, 4)
            q += 1
            power *= 3
        else:
            y = x // 2
            assert shortcut(3 * x) == 3 * y
        x = y
        drop |= 3 * x < initial
    assert ((3 * x) & 1) == drop == cone(row)


def accidental(params):
    n, b, _, h, band = params
    intervals = [((2 * (b - band) + 2) // 3, 2 * (b + band) // 3, -1, -1)]
    for i in range(n):
        den = 1 << i
        # A relevant center is above B/2048 and 3^5 < 2^8.
        q = max(0, 5 * (i - 11) // 8)
        power = 3 ** q
        while q <= i:
            lo = max(b // 1024, ((b - band) * power + den - 1) // den)
            hi = min(256 * h, ((b + band) * power) // den)
            if lo <= hi:
                intervals.append((lo, hi, i, q))
            if lo > 256 * h:
                break
            q += 1
            power *= 3
    intervals.sort()
    starts = [t[0] for t in intervals]
    assert all(a[1] < b[0] for a, b in zip(intervals, intervals[1:]))
    rng = Random(251)
    for _ in range(120):
        lo, hi, _, _ = rng.choice(intervals)
        x = 3 * (rng.randrange(lo, hi) | 1)
        prev = None
        for date in range(3 * n):
            if x % 3:
                break
            if not x & 1:
                x //= 2
                continue
            z = x // 3
            j = bisect_right(starts, z) - 1
            if j < 0 or intervals[j][1] < z:
                x = shortcut(x)
                continue
            _, _, i, q = intervals[j]
            if prev is not None:
                d, ip, qp = prev
                assert i == ip + date - d and q == qp + 1
            prev = date, i, q
            new = 3 * action(z, i, q, params)
            assert new - shortcut(x) in (-2, 1, 4)
            x = new
        assert x % 3
    return len(intervals)


if __name__ == "__main__":
    count = 0
    for p in (1, 2):
        params = parameters(p)
        if p == 1:
            print("Exit: 120 accidental entries checked across a table of",
                  accidental(params), "intervals")
        for t in range(1, p + 1):
            for row in product(range(2), repeat=2 * t + 1):
                hard(row, params)
                count += 1
    print(f"Exit: {count} simultaneous reductions")
