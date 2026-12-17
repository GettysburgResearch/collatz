"""Finite checks for EFFECTIVE.md. No attempt to test the asymptotic onset."""

from itertools import combinations, product
from math import cos, gcd, log, log2, pi


def centered(value, modulus):
    return (value + modulus // 2) % modulus - modulus // 2


def track(bits, b):
    m = len(bits)
    d, counts, carries = {}, {}, {}
    q = 0
    for i in range(0, m + 1, 2):
        counts[i] = q
        n = 1 << (m - i)
        d[i] = centered(b * pow(3, -1 - q, n), n)
        if i:
            g = q - counts[i - 2]
            num = 3**g * d[i] - d[i - 2]
            assert num % n == 0
            carries[i - 2] = num // n
            assert abs(carries[i - 2]) <= 6
            if 16 * abs(d[i]) < n and 16 * abs(d[i - 2]) < 4 * n:
                assert not carries[i - 2]
        q += sum(bits[i : i + 2])
    return d, counts, carries


def collision(bits, table, s, t, b, bp):
    m = len(bits)
    d, q, c = table[b]
    dp, _, cp = table[bp]
    assert all(c[i] == cp[i] for i in range(s, t, 2))
    assert d[s] - dp[s] == 3 ** (q[t] - q[s]) * (d[t] - dp[t])
    x = 3 ** (q[t] + 1) * (d[t] - dp[t])
    y = x - (b - bp)
    assert y % (1 << (m - s)) == 0
    assert abs(x) <= 3 ** (q[t] + 1) * (1 << (m - t))
    return x, y


def check_short():
    # Use small frequency sets and a single pair per block here so that
    # collisions are frequent. Test the theorem's overlap ratio separately.
    count = 0
    for bits in product(range(2), repeat=8):
        table = {b: track(bits, b) for b in range(1, 9)}
        for b, bp in combinations(table, 2):
            for s in range(0, 8, 2):
                if table[b][2][s] == table[bp][2][s]:
                    collision(bits, table, s, s + 2, b, bp)
                    count += 1
    assert count > 1000
    return count


def check_overlap():
    # A nondegenerate example, including a change of collision pair.
    # The local overlap argument does not need the m/2 endpoint cutoff.
    bits = [1] * 53 + [0] * 33
    table = {b: track(bits, b) for b in range(1, 5)}
    step, m, s, t = 2, 86, 56, 66
    x1, y1 = collision(bits, table, s, t - step, 3, 1)
    x2, y2 = collision(bits, table, s + step, t, 3, 2)
    divisor = (1 << (m - s - step)) * 3 ** (table[1][1][t - step] + 1)
    det = x1 * y2 - x2 * y1
    assert det % divisor == 0 and abs(det) < divisor
    assert x1 * y2 == x2 * y1 and x1 == 2 * x2 and x1 * y1 != 0
    common = gcd(x1, y1)
    u, v = x1 // common, y1 // common
    assert 0 < abs(u - v) <= 1 << step
    assert v % (1 << (m - s - step)) == 0
    assert u % 3 ** (table[1][1][t] + 1 - step) == 0


def check_constants():
    p = 1 / 8000
    h = -p * log2(p) - (1 - p) * log2(1 - p)
    assert 2 * (h + p * log2(12)) < 0.006
    assert cos(pi / 16) < 0.99
    assert 0.00375 * 400 > log(2)
    assert 2**-4 + (3 / 8) ** 2 < 1
    assert 24 * 3 * 2 * 4 / (2 * log(3) ** 3) < 300
    assert 4 * (3 * 10**26 + 1) < 2**100
    assert log2(3 * 17 * 1.000002) + 101 * 64_000_001 < 10**12
    assert 0.01 * 1.000002 + 1e-6 < 0.02


if __name__ == "__main__":
    count = check_short()
    check_overlap()
    check_constants()
    print(f"Checked {count} local collisions, the overlapping pair, and constants.")
