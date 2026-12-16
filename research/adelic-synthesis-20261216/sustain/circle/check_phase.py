"""Exact finite identities used by ALIASES, CENTER and PHASE."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import floor


def shortcut(x, length):
    odd = 0
    c = 0
    y = x
    for t in range(length):
        u = y % 2
        y = (3 ** u * y + u) // 2
        odd += u
        c = 3 ** u * c + u * 2 ** t
    g = Fraction(3 ** odd, 2 ** length)
    intercept = Fraction(c, 2 ** length)
    assert y == g * x + intercept
    return y, odd, g, intercept


def aliases():
    checked = merged = 0
    for bits in range(1, 6):
        for initial in range(1, 2 ** bits, 2):
            for d0 in range(1, 4):
                starts = [initial + (30 + i) * 2 ** bits * 3 ** d0 for i in range(3)]
                states = [shortcut(w, bits) for w in starts]
                assert len({(q, g, c) for _, q, g, c in states}) == 1
                _, q, g, c = states[0]
                h = [floor(g * w / 3 ** d0) for w in starts]
                assert h[2] - h[1] == h[1] - h[0] == 3 ** q
                for offset in range(-2, 3):
                    prev = None
                    for d in range(-d0, d0 + 1):
                        values = [floor(Fraction(3) ** d * (x - c)) + offset
                                  for x, _, _, _ in states]
                        assert values[1] - values[0] == 3 ** (q + d + d0)
                        if prev:
                            diffs = {y - 3 * y0 for y, y0 in zip(values, prev)}
                            assert len(diffs) == 1
                            assert abs(diffs.pop()) <= 2 * abs(offset) + 2
                        prev = values
                        for (x, _, _, _), y in zip(states, values):
                            ty, tx, level = y, x, d
                            for t in range(9):
                                yy, qy, gy, cy = shortcut(y, t)
                                xx, qx, gx, cx = shortcut(x, t)
                                assert (yy, xx) == (ty, tx)
                                assert level == d + qy - qx
                                if not level:
                                    e = y - Fraction(3) ** d * (x - c)
                                    assert yy - xx == cy - cx - gx * c + gy * e
                                    merged += yy == xx
                                level += ty % 2 - tx % 2
                                ty, tx = (shortcut(v, 1)[0] for v in (ty, tx))
                                checked += 1
    assert checked > 10000 and merged > 100
    return checked, merged


def clock_projection():
    # For each total clock, averaging lifts of the endpoint onto its b trits
    # keeps just the first b reversed letters and all clock contributions.
    for n in range(1, 5):
        for b in range(n + 1):
            earlier = Counter()
            full = Counter()
            for word in product(range(1, 5), repeat=n):
                value = 0
                for i in reversed(range(n)):
                    value = (3 * value + 1) * pow(2 ** word[i], -1, 3 ** n)
                    value %= 3 ** n
                full[sum(word), value % (3 ** b)] += 1
            for first in product(range(1, 5), repeat=b):
                v = 0
                for i, a in enumerate(first):
                    v += 3 ** i * pow(2 ** sum(first[:i + 1]), -1, 3 ** b)
                for rest in product(range(1, 5), repeat=n - b):
                    earlier[sum(first) + sum(rest), v % (3 ** b)] += 1
            assert earlier == full


def phases():
    # A finite nonzero terminal remainder U suffices for the level identity.
    tested = 0
    for w in (27, 31, 127, 193):
        path = [w]
        for _ in range(40):
            path.append(shortcut(path[-1], 1)[0])
        for sx in (12, 17, 25):
            for sy in (14, 19, 22):
                # Use two roots on a common trajectory with a common remote start.
                a = sx - sy
                x, qx, gx, cx = shortcut(w, sx)
                y, qy, gy, cy = shortcut(w, sy)
                b = qy - qx
                u, v = gx * w, gy * w
                assert v == Fraction(2) ** a * Fraction(3) ** b * u
                for t in range(min(sx, sy) + 1):
                    s = sx - t
                    yt = path[t]
                    q = shortcut(yt, s)[1]
                    qp = shortcut(yt, s - a)[1]
                    assert q + b - qp == 0
                    assert yt - Fraction(2) ** s * u / 3 ** q == shortcut(w, t)[3]
                    tested += 1
    return tested


if __name__ == "__main__":
    print("Candidate steps and counted equalities", aliases())
    clock_projection()
    print("Clock projections passed. Root comparisons", phases())
