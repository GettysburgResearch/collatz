"""Small exact checks for SIGNED_MESH.md. No analytical limit is tested."""

from collections import defaultdict
from fractions import Fraction as Q
from functools import cache
from math import comb


def gap(x):
    assert x
    return (x & -x).bit_length() - 1


def remove(x):
    return x >> gap(x) if x else 0


@cache
def clear(r, x):
    assert x == 0 or x % 2
    if not r or not x:
        return x
    return clear(r - 1, remove(x + 3 ** (r - 1)))


def odd(x):
    return remove(3 * x + 1) if x else 0


@cache
def raw_mark(n, x):
    """N times the clipped mark."""
    if x <= 0:
        return 0
    s = 0
    for _ in range(n):
        t = 3 * x + 1
        s += 2 - min(3, gap(t))
        x = remove(t)
    return max(0, min(n, 4 * s))


def images(l, i, lo, hi):
    # Compare all legal signed images at length i to the full interval,
    # including the possibility of zero absorption before the last gap.
    rows = defaultdict(list)
    vanished = 0
    for p in range(lo, hi):
        if p % 2 != 1:
            continue
        q = p
        word = []
        for j in range(l, l - i, -1):
            t = q + 3 ** (j - 1)
            if t == 0:
                vanished += 1
                break
            word.append(gap(t))
            q = remove(t)
        else:
            rows[tuple(word)].append(q)
    for word, actual in rows.items():
        # q = (p + offset) / 2**total
        total, offset = 0, 0
        for j, g in zip(range(l, l - i, -1), word):
            offset += 3 ** (j - 1) << total
            total += g
        first = -((-(lo + offset)) >> total)
        end = -((-(hi + offset)) >> total)
        predicted = list(range(first | 1, end, 2))
        assert predicted == actual
        assert abs(len(actual) * (2 << total) - (hi - lo)) <= 2 << total
    return len(rows), vanished


def sieve(h, p):
    return sum(
        (-1) ** (h - j) * comb(h, j) * 3**j
        for j in range(h + 1)
        if p % 3**j == 0
    )


def main():
    n_map = n_mark = n_rows = n_zero = n_sieve = 0
    for r in range(9):
        for j in range(r + 1):
            for p in range(-301, 302, 2):
                q = clear(r - j, p)
                x = q
                for _ in range(j):
                    x = odd(x)
                assert clear(r, 3**j * p) == x
                n_map += 1
                for n in (1, 7, 100):
                    assert abs(raw_mark(n, x) - raw_mark(n, q)) <= 8 * j
                    n_mark += 1
        for i in range(1, r + 1):
            for lo, hi in ((-10000, 0), (-511, -3), (-100, 121), (0, 4000)):
                rows, vanished = images(r, i, lo, hi)
                n_rows += rows
                n_zero += vanished

    # The finite test in (5) before logarithmic smoothing.
    for r in range(1, 8):
        for h in range(1, min(r, 4) + 1):
            n = r ** (h + 1)
            for width in (200, 4**r, 4**r + 1):
                lhs = sum(
                    sieve(h, p) * raw_mark(n, clear(r, -p))
                    for p in range(1, width + 1, 2)
                )
                rhs = exact = bound = 0
                for j in range(h + 1):
                    a = (-1) ** (h - j) * comb(h, j) * 3**j
                    for p in range(1, width // 3**j + 1, 2):
                        q = clear(r - j, -p)
                        rhs += a * raw_mark(n, q)
                        for _ in range(j):
                            q = odd(q)
                        exact += a * raw_mark(n, q)
                        bound += 8 * j * abs(a)
                assert lhs == exact and abs(lhs - rhs) <= bound
                n_sieve += 1

    # The one-dimensional weight at a=0, multiplied by log(2).
    # Include a deliberately truncated test to exhibit a negative sign
    # unrelated to any claim about a limit.
    values = []
    short_values = []
    for r in range(1, 7):
        x = 4**r
        n = r * r
        raw = sum(
            (Q(2, max(x, p)) - Q(1, x)) * sieve(1, p)
            * Q(raw_mark(n, clear(r, -p)), n)
            for p in range(1, 2 * x, 2)
        )
        values.append((raw > 0) - (raw < 0))
        short = sum(
            (Q(2, max(x, p)) - Q(1, x)) * sieve(1, p)
            * raw_mark(1, clear(r, -p))
            for p in range(1, 2 * x, 2)
        )
        short_values.append((short > 0) - (short < 0))
        if r == 4:
            assert short == -Q(1, 128)
    print("signs with a one-step mark for r=1,...,6:", short_values)
    print(f"{n_map} shifts, {n_mark} clipped bounds, {n_rows} image intervals")
    print(f"{n_zero} zero absorptions, {n_sieve} finite sieves")
    print("signs of log(2) D_{1,r}(0) for r=1,...,6:", values)


if __name__ == "__main__":
    main()
