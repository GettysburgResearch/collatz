"""Integer/rational certificate for CEILING.md. Run Python 3 without -O.

The high-segment estimate and small direct check are local.
The external delay record through 46,645791,847966,786687 is NOT checked.
"""

from array import array
from bisect import bisect_right
from fractions import Fraction as F
from itertools import accumulate


DEPTH = 5
MOD = 3 ** (DEPTH + 1)
K = 6 * MOD
N0 = 53
X = K << N0
STOP = 600
D = 36
WEIGHTS = {0: 40, 3: 13, 6: 13, 12: 13, 21: 11, D: 10}
RATE = 22
SCALE = 1 << 64
PRECISION = 12
TRITS = [3**i for i in range(STOP + 1)]


def backward():
    """Optimal factor 3^j / 2^s at every trit unit, j from 0 to DEPTH."""
    table = [F(0), F(1), F(1)]
    for j in range(1, DEPTH + 1):
        modulus = 3 * len(table)
        out = [F(0)] * modulus
        for y in range(modulus):
            if y % 3 == 0:
                continue
            z = y
            for g in range(1, 24):
                z = 2 * z % modulus
                if z % 3 == 1:
                    v = table[(z - 1) // 3] * F(3, 2**g)
                    out[y] = max(out[y], v)
            # All omitted g >= 24 give <= 3^j / 2^(24+j-1).
            assert out[y] >= F(3**j, 2 ** (23 + j))
        table = out
    return table


def harmonic_weights(n, table, levels):
    """Harmonic upper bounds for each superlevel set, then differences."""
    factor = pow(2, -n - 1, MOD)
    weights = [[], []]
    for level in levels:
        t = sorted(i * factor % MOD for i, k in enumerate(table) if k >= level)
        p = len(t)
        min_sum = sum(t) + min(i * MOD - p * h for i, h in enumerate(t))
        for e, starts in enumerate(((3 * MOD,), (4 * MOD, 5 * MOD))):
            bound = sum(F(p, a) - F(min_sum, a * (a + MOD)) for a in starts)
            weights[e].append(bound)
    for e in range(2):
        row = weights[e] + [F(0)]
        weights[e] = [a - b for a, b in zip(row, row[1:])]
        assert min(weights[e]) >= 0
    return weights


def suffix(e):
    """Downward-rounded integer encoding for all 2^(D+1) suffixes."""
    states = {SCALE * WEIGHTS[0] * e: 1}
    for d in range(D + 1):
        out = {}
        constant = SCALE * (WEIGHTS.get(d, 0) + e * WEIGHTS.get(d + 1, 0))
        for t, count in states.items():
            for r in (2 * t, 2 * t // 3):
                h = constant + r
                shift = max(0, h.bit_length() - PRECISION)
                h = (h >> shift) << shift
                out[h] = out.get(h, 0) + count
        states = out
    keys = sorted(states)
    cum = list(accumulate((states[k] for k in keys), initial=0))
    sums = list(accumulate((k * states[k] for k in keys), initial=0))
    assert cum[-1] == 1 << (D + 1)
    return keys, cum, sums


def prefix(m, bound):
    """Counts by odd count q, requiring a first 1 and optional upper bound."""
    f = [0, 1]
    if bound is None:
        for q in range(2, m + 1):
            f.append(f[-1] * (m - q + 1) // (q - 1))
        assert sum(f) == 1 << (m - 1)
        return f
    assert bound >= 1
    for i in range(2, m + 1):
        f = [0] + [
            f[q - 1] + f[q]
            if (1 << i) * bound.denominator <= TRITS[q] * bound.numerator
            else 0
            for q in range(1, i)
        ] + [1]
    return f


def subtotal(n, e, levels, weights, dist):
    m = n - D
    bound = None
    if n < N0 + 16:
        bound = (1 << (n - N0)) * (F(4, 3), F(2))[e] * (1 + F(1, 2**28))
    f = prefix(m, bound)
    keys, counts, sums = dist
    num = 0
    y = 2**m * RATE * 2**24
    for level, weight in zip(levels, weights):
        b = 2**24 * level
        assert b.denominator == 1
        a = (b.numerator + 1) * 10000
        total = 0
        for q in range(1, m + 1):
            z = a * TRITS[q] * SCALE
            if z < keys[0] * y:
                continue
            i = bisect_right(keys, z // y)
            total += f[q] * (z * counts[i] - y * sums[i]) * TRITS[m - q]
        num += total * weight
    return num / (SCALE * 2**24 * TRITS[m] * 10000 * 2 ** (n + 1))


def high_certificate():
    assert sum(WEIGHTS.values()) == 100
    assert X == 39_397_489_540_237_099_008
    table = backward()
    levels = sorted(set(table) - {0})
    assert levels == [F(243, 2**g) for g in range(14, 4, -1)]
    dist = [suffix(e) for e in range(2)]
    total = F(0)
    for n in range(N0, STOP):
        weights = harmonic_weights(n, table, levels)
        for e in range(2):
            total += subtotal(n, e, levels, weights[e], dist[e])
    assert total < F(12222, 100000)
    print("Rational positive-part upper sum, rounded up to 9 decimals")
    print(-(-total * 10**9 // 1), "/ 1000000000")
    rate = F(RATE, 100) / (1 - F(1, 2**28))
    ratio = F(9761, 10000)
    assert (3 / ratio) ** 50 < 2**81
    tail = 8 * ratio**STOP / (1 - ratio)
    assert tail < F(17, 100000)
    denominator = 3 - rate * (4 + F(3, X))
    assert denominator > 0
    assert (total + tail + F(1, 10**12)) / denominator < F(58, 1000)
    print("High segment correction < 0.058")


def low_certificate():
    # Path lengths through first arrival at 1 by induction in the start.
    bound = 1 << 22
    steps = array("H", [0]) * bound
    odds = array("H", [0]) * bound
    powers = [1]
    for x in range(2, bound):
        y, s, q = x, 0, 0
        while y >= x:
            if y & 1:
                y = 3 * y + 1
                q += 1
            y //= 2
            s += 1
        s += steps[y]
        q += odds[y]
        steps[x] = s
        odds[x] = q
        while len(powers) <= q:
            powers.append(powers[-1] * 3)
        assert 100000 << s <= 125315 * x * powers[q]
    print("Small residue <= 1.25315 below", bound)
    x = 46_645_791_847_966_786_687
    assert x > X
    delay = 0
    while x > 1:
        x = 3 * x + 1 if x & 1 else x // 2
        delay += 1
    assert delay == 2480
    print("Record-holder delay", delay, "(maximality is an external input)")
    # exp(0.2257) > 1.25315 by a positive finite Taylor sum.
    term = taylor = F(1)
    for j in range(1, 8):
        term *= F(2257, 10000 * j)
        taylor += term
    assert taylor > F(125315, 100000)
    assert F(2257, 10000) + F(2480, 3 * bound) + F(58, 1000) < F(284, 1000)


if __name__ == "__main__":
    assert __debug__
    high_certificate()
    low_certificate()
