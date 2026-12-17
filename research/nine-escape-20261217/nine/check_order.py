"""Finite controls for ORDER.md. Run with python3 -B check_order.py."""
from fractions import Fraction as F
from functools import lru_cache

from check_transfer import require, shortcut


@lru_cache(None)
def path(x, t):
    if not t:
        return x, 0
    y, q = path(shortcut(x), t - 1)
    return y, q + x % 2


def check_compression():
    labels = updates = 0
    arms = [(d, u) for d in range(4) for u in range(-2 * 3**d, 2 * 3**d + 1)]
    for s in range(8):
        for v in range(1 << s):
            table = {}
            for d, u in arms:
                c, q0 = path(3**d * v + u, s)
                q = d + q0
                r = F(c) - F(3**q * v, 1 << s)
                table[q, c] = r
                for next_bit in (0, 1):
                    v1 = v + (next_bit << s)
                    c1, q1 = path(3**d * v1 + u, s + 1)
                    e = (c + next_bit * 3**q) % 2
                    require(q1 == q0 + e)
                    require(F(c1) - F(3**(q + e) * v1, 1 << (s + 1))
                            == (3**e * r + e) / 2)
                    updates += 1
            labels += len(table)
            ordered = sorted(table)
            for z1, z2 in zip(ordered, ordered[1:]):
                q, a = z1
                h, b = z2
                require((table[z2] - 3**(h - q) * table[z1]) == b - 3**(h - q) * a)
                if q == h:
                    require(table[z2] - table[z1] >= 1)
            for later in range(4):
                keys = []
                for h, b in ordered:
                    y, i = path(b, later)
                    keys.append((h + i, y))
                cuts = sum(a != b for a, b in zip(keys, keys[1:]))
                require(len(set(keys)) - 1 <= cuts)
    return labels, updates


def check_alignment():
    checked = fused = 0
    for x in range(5, 95):
        for d in range(4):
            for p in range(-2, 7):
                base = (3**d * x << max(-p, 0)) >> max(p, 0)
                for y in range(max(1, base - 3), base + 4):
                    if p < 0:
                        v = y - (3**d * x << -p)
                        z, q = path(y, -p)
                        u, qv = path(v, -p)
                        require(q == qv and z == 3**(d + q) * x + u)
                    else:
                        z, q = y << p, 0
                        require(path(z, p) == (y, 0))
                    for s in range(max(0, p), 10):
                        v1, r1 = path(x, s)
                        v2, r2 = path(z, s)
                        # Labels start at (40,20) and (40-p,20-d).
                        # After alignment and a common s they reach these values.
                        require(path(y, s - p) == (v2, q + r2))
                        if v1 == v2 and r1 == d + q + r2:
                            require((40 - s, 20 - r1)
                                    == (40 - p - (s - p), 20 - d - q - r2))
                            fused += 1
                    checked += 1
    require(fused)
    return checked, fused


def check_crossing():
    # Rational a,b test the algebra with all error terms retained.
    a, b = F(6931, 10000), F(10986, 10000)
    nu = a - b / 2
    tested = 0
    for x in range(1, 61):
        for d in range(6):
            p = round(b * d / a)
            y = max(1, round(F(x * 3**d, 1 << p)))
            for s in range(p, 14):
                l, h = s + x % 5, s + y % 4
                g, j = path(x, l)[1], path(y, h)[1]
                q, r = path(x, s)[1], path(y, s - p)[1]
                d0 = d - g + j
                gap = d + path(y << p, s)[1] - q
                errors = F(2 * (g - q) - l + s, 2) - F(2 * (j - r) - h + s - p, 2)
                mismatch = (a * (l - h) - b * (g - j) - a * p + b * d) / (2 * a)
                require(gap == (nu / a) * d0 + mismatch + errors,
                        x, y, d, p, s, gap, d0, mismatch, errors)
                tested += 1
    return tested


if __name__ == "__main__":
    labels, steps = check_compression()
    arms, fused = check_alignment()
    print(f"Compressed labels: {labels}, affine updates: {steps}")
    print(f"Signed alignments: {arms}, equal-label checks at fusion: {fused}")
    print(f"Crossing comparisons with exact errors: {check_crossing()}")
