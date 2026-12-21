"""A two-stage XOR example on ordinary positive integers.

Each gate is compiled from the three 59-step Stérin rows in
../../descent/Collatz_first_descent.md, section 2. The state description
changes at the stage boundary, one step into an identity instruction.
Python 3.10+, standard library.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


OFF = (0, 1, 3, 7, 10)
ROWS = (
    (481830689072578523, 13939505713147609, (0, 1, 2, 3, 4)),
    (186625194282217882, 5399122598275177, (1, 2, 0, 3, 4)),
    (183098079513016552, 5297082114779110, (1, 2, 3, 4, 0)),
)
B, M = 1 << 59, 3**34
P = 6000


def step(z):
    return (3 * z + 1 if z & 1 else z) // 2


def trajectory(z, k):
    """Keep every departure, including the minimum-multiplier date."""
    x, q, c, m, t, count, low = z, 0, 0, Fraction(1), 0, 0, z
    power = 1
    for j in range(k):
        p = x & 1
        c = c * 3**p + (p << j)
        power *= 3**p
        q += p
        x = step(x)
        if power * m.denominator < (m.numerator << (j + 1)):
            m, t, count, low = Fraction(power, 1 << (j + 1)), j + 1, q, x
    assert x << k == power * z + c
    assert 0 <= low - m * z <= Fraction(t, 2)
    assert 0 <= c * m <= Fraction(k * power, 2)
    return x, q, c, m, t, count, low


def instructions():
    for r, w, g in ROWS:
        for i, dx in enumerate(OFF):
            y, q, *_ = trajectory(r + dx, 59)
            assert (y, q) == (w + OFF[g[i]], 34)
    words = {ROWS[0][2]: ()}
    for _ in range(8):
        words = {tuple(g[i] for i in f): word + (j,)
                 for f, word in words.items()
                 for j, (_, _, g) in enumerate(ROWS)}
    assert len(words) == 60
    return [words[tuple(u ^ i for i in range(4)) + (4,)] for u in range(4)]


def backwards(word, target):
    """Produce the anchor giving the common prescribed endpoint mod 2^P."""
    mod = 1 << P
    inv = pow(M, -1, mod)
    for i in reversed(word):
        r, w, _ = ROWS[i]
        target = r + B * ((target - w) * inv % mod)
        inv += mod * (-(M * inv - 1) // mod * inv % B)
        mod *= B
        assert M * inv % mod == 1
    return target


def main():
    words = instructions()
    r = ROWS[0][0]
    a = [(r + dx) & 1 for dx in OFF[:4]]
    mid = [step(r + dx) for dx in OFF[:4]]
    assert a == [1, 0, 0, 0]
    first, second = {}, {}
    k0 = 8 * 59 + 1
    k1 = [58 + 59 * (8 + (u == 0)) for u in range(4)]
    for u in range(4):
        initial = backwards(words[u], r)
        # The second stage begins one step into the identity. The zero
        # mask uses an extra complete identity to vary time and count.
        chain = (0,) + words[u] + (0,) * (u == 0)
        combined = backwards(chain, 0)
        assert combined % B == r
        shift = (combined - r) // 2
        for x in range(4):
            z = x ^ u
            first[u, x] = trajectory(initial + OFF[x], k0)
            y, q = first[u, x][:2]
            assert (y - mid[z]) % (1 << (P - 1)) == 0
            assert q == 34 * 8 + a[z]
            start = mid[x] + 3**a[x] * shift
            assert start == step(combined + OFF[x])
            second[u, x] = trajectory(start, k1[u])
            y, q = second[u, x][:2]
            assert (y - OFF[z]) % (1 << P) == 0
            assert q == 34 * len(chain) - a[x]

    classes = defaultdict(list)
    for u in range(4):
        color = (k0, first[u, 0][1], a[u], second[0, u][1],
                 k1[u], second[u, 0][1])
        classes[color].append(u)
    group = max(classes.values(), key=len)
    assert group == [1, 2, 3]
    for x, y in combinations(group, 2):
        v = x ^ y
        assert a[x] == a[y]
        for table, k, vals in ((first, k0, mid), (second, k1[x], OFF)):
            # The four source-control pairs map to x, y, y, x.
            num = (table[x, 0][2] - table[y, 0][2]
                   - table[x, v][2] + table[y, v][2])
            assert num == (2 << k) * (vals[x] - vals[y])
        dx, dy = mid[x] - mid[y], OFF[x] - OFF[y]
        maxima = []
        for u, sign in ((0, 1), (v, -1)):
            p, q = second[u, x], second[u, y]
            assert p[1] == q[1]
            assert sign * (dy << k1[u]) == 3**p[1] * dx + p[2] - q[2]
            maxima.extend(Fraction(k1[u]) / row[3] for row in (p, q))
        assert abs(dx) <= max(maxima)

    ordered = sorted(group, key=mid.__getitem__)
    median = mid[ordered[1]]
    crossing = 0
    for x in ordered[:1]:
        for y in ordered[1:]:
            v = x ^ y
            size = abs(mid[x] - mid[y])
            delta = 1 << (size.bit_length() - 1)
            rows = [(second[u, i], u, i) for u in (0, v) for i in (x, y)]
            row, u, i = min(rows, key=lambda item: item[0][3])
            assert abs(mid[i] - median) < 2 * delta
            assert row[3] * delta <= max(k1)
            crossing += 1
    print("two stages, 32 trajectories, colors", list(classes.values()),
          "crossing pairs", crossing, "K", max(k1))


if __name__ == "__main__":
    main()
