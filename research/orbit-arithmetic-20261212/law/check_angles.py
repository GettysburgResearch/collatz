"""Finite independent arithmetic and normalization checks for ANGLES.md.

Run with Python 3. No third-party packages. The word sum uses modular
residues. Its comparison uses direct forward steps on signed integers.
Both sums retain precisely the words with total gap time at most LIMIT.
The integer sum also omits |m| > BOUND. An elementary tail bound covers
these omissions. The floating-point tests are numerical cross-checks.
"""

import cmath
import math
from itertools import combinations
from collections import Counter

LIMIT = 16
BOUND = 1 << 17
U, V = 0.125j, 1.375j
PI = math.pi


def all_words(depth):
    """Return each chronological list of positive gaps whose sum fits."""
    for ends in combinations(range(1, LIMIT + 1), depth):
        gaps = [b - a for a, b in zip((0, *ends), ends)]
        t = sum(gaps)
        mark, date = 0, 0
        for gap in gaps:
            mark = 3 * mark + (1 << date)
            date += gap
        period = 2 << t
        a = ((1 << t) - mark) * pow(3**depth, -1, period) % period
        assert a % 2 == 1
        yield tuple(gaps), t, a


def gap(x):
    n = 3 * x + 1
    assert n and not (n & 1)
    k = (n & -n).bit_length() - 1
    return k, n >> k


def forward(x, depth):
    word = []
    for _ in range(depth):
        k, x = gap(x)
        word.append(k)
    return tuple(word), x


def check(depth):
    scales = ((4 / 3) ** depth, (11 / 10) ** depth)
    words = list(all_words(depth))
    assert len(words) == math.comb(LIMIT, depth)
    index = {}
    law = [0.0] * 2
    kernel = [0.0j] * 2
    total = 0.0
    for word, t, a in words:
        period = 2 << t
        assert forward(a, depth)[0] == word
        assert forward(a - period, depth)[0] == word
        assert forward(a + period, depth)[0] == word
        assert forward(a + period // 2, depth)[0] != word
        index[word] = (t, a)
        theta = a / period
        prob = 3**depth / 4**t
        total += prob / (3**depth * math.sin(PI * theta) ** 2)
        for i, scale in enumerate(scales):
            eps = scale / (2 * 4**depth)
            # cosh(2x) - cos(2y) = 2 sinh(x)^2 + 2 sin(y)^2.
            den = 2 * (math.sinh(PI * eps) ** 2 + math.sin(PI * theta) ** 2)
            law[i] += prob * PI * math.sinh(2 * PI * eps) / (4 * 3**depth * eps * den)
            arg = PI * (theta - U / period - eps * V)
            kernel[i] += prob * PI**2 / (4 * 3**depth * cmath.sin(arg) ** 2)
    direct = [0.0] * 2
    hol = [0.0j] * 2
    weight = 0.0
    counts = Counter()
    for m in range(-BOUND + 1, BOUND, 2):
        word, y = forward(m, depth)
        t = sum(word)
        assert y % 2 == 1 and m * y > 0
        if t > LIMIT:
            continue
        assert index[word] == (t, m % (2 << t))
        counts[word] += 1
        weight += 4 / (PI**2 * m**2)
        for i, scale in enumerate(scales):
            shift = scale * 2**t / 4**depth
            direct[i] += 1 / (m * m + shift * shift)
            hol[i] += 1 / (m - U - shift * V) ** 2
    for word, (t, _) in index.items():
        assert counts[word] == BOUND >> t
    # The partial integer sums omit a subset of the terms beyond BOUND.
    # U and V are imaginary so each omitted summand has norm <= 1/m².
    slack = 1e-9
    assert -slack <= total - weight <= 8 / (PI**2 * BOUND) + slack
    for i in range(2):
        assert -slack <= law[i] - direct[i] <= 2 / BOUND + slack
        assert abs(kernel[i] - hol[i]) <= 2 / BOUND + slack
    print(f"D={depth}   words={len(words):5}   counts={sum(counts.values()):6}   OK")


if __name__ == "__main__":
    for d in range(1, 7):
        check(d)
