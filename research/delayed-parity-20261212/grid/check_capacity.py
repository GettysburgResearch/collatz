"""Bounded tests for the finite-horizon carry formula in DEFECT_CAPACITY.md.

Counts and carry arithmetic use integers. The energy calculation uses
floating point with a checked equilibrium residual. These are diagnostics
over the stated cubes and are not asymptotic bounds.
"""

from functools import cache
from math import isqrt, sqrt


def check(condition):
    if not condition:
        raise ArithmeticError("finite carry check failed")


def valuation(x):
    check(x > 0)
    return (x & -x).bit_length() - 1


def carry_list(h):
    j, numerator, denominator, r = 0, h, 1, h
    carries = []
    start, anchor = 0, h
    while r:
        numerator *= 3
        denominator *= 4
        next_r = (2 * numerator + denominator) // (2 * denominator)
        if 4 * next_r != 3 * r:
            check(r % 4 != 0)
            t = 2 * j + valuation(r)
            check(3**(j - start) * anchor == 4**(j - start) * r)
            check(2 * abs(3**start * h - 4**start * anchor) <= 4**start)
            carries.append((j, t, start, anchor))
            start, anchor = j + 1, next_r
        j, r = j + 1, next_r
    check(carries[0][1] == valuation(h))
    return carries


def visible(carries, n):
    points = set()
    for j, t, _, _ in carries:
        points.update(range(t, min(n, t + isqrt(j) + 1)))
    return tuple(sorted(points))


def kernel(a, b):
    return 1 / sqrt(1 + abs(a - b))


@cache
def capacity(points):
    if not points:
        return 0.0
    # Solve K w = 1 and check positivity and the unit potential.
    matrix = [[kernel(a, b) for b in points] + [1.0] for a in points]
    for i, row in enumerate(matrix):
        check(row[i] > 1e-9)
        row[:] = [x / row[i] for x in row]
        for j, other in enumerate(matrix):
            if i != j:
                other[:] = [x - other[i] * y for x, y in zip(other, row)]
    w = [row[-1] for row in matrix]
    check(min(w) >= -1e-10)
    for a in points:
        check(abs(sum(v * kernel(a, b) for b, v in zip(points, w)) - 1) < 1e-9)
    return sum(w)


def tape(x, n):
    word = 0
    for i in range(n):
        b = x & 1
        word |= b << i
        x = (3**b * x + b) // 2
    return word


def small_cubes():
    ratios_h, ratios_v = [], []
    active = total = 0
    limit = 10
    tapes = [tape(x, limit) for x in range(2**limit)]
    check(len(set(tapes)) == 2**limit)
    for h in range(1, 2**(limit+1) + 1):
        carries = carry_list(h)
        caps = []
        previous = 0
        for n in range(1, limit + 1):
            cap = capacity(visible(carries, n))
            caps.append(cap)
            abel = sum(c / sqrt(n - i) for i, c in enumerate(caps))
            size = 1 << n
            mask = size - 1
            H = V = hamming = starts = 0
            for x in range(size):
                a = tapes[x] & mask
                b = tapes[(x + h) & mask] & mask
                delta = b.bit_count() - a.bit_count()
                H += abs(delta)
                V += delta**2
                hamming += (a ^ b).bit_count()
                last_a, last_b = a >> (n-1), b >> (n-1)
                starts += last_a != last_b and delta == last_b - last_a
            check(H == 2 * previous + starts)
            previous = H
            check(V == hamming)
            check((H == 0) == (cap == 0) == (V == 0) == (abel == 0))
            if cap:
                active += 1
                ratios_h.append(H / (size * cap))
                ratios_v.append(V / (size * abel))
            total += 1
    print("horizon-shift pairs", total, "active", active)
    print("sample H/capacity range", round(min(ratios_h), 6), round(max(ratios_h), 6))
    print("sample V/Abel range", round(min(ratios_v), 6), round(max(ratios_v), 6))


def isolated_lines():
    # Long leading or interior gaps, including release dates one step
    # later than the corresponding even date.
    count = lines = odd_dates = 0
    for power in (256, 512, 1024, 2048):
        for tail in (0, 1, 7, 43, 12345):
            for high in (1, 2, 3, 5, 14):
                h = (high << power) + tail
                for j, t, start, anchor in carry_list(h):
                    radius = isqrt(1 + j)
                    if j - start < 10 * (radius + 1) - 1:
                        continue
                    lines += 1
                    odd_dates += t & 1
                    for q in range(j - radius, j + radius + 1):
                        scaled, remainder = divmod(3**(q-start) * 4**start * anchor, 1 << t)
                        check(remainder == 0 and scaled & 1)
                        check(8 * abs(h * 3**q - (scaled << t)) <= 1 << t)
                        count += 1
    check(0 < odd_dates < lines)
    print("isolated lines", lines, "odd release dates", odd_dates, "grade checks", count)


if __name__ == "__main__":
    small_cubes()
    isolated_lines()
