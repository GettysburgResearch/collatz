"""Finite exact controls for the central grade and first visit to 4."""

from fractions import Fraction as F
from math import comb


def need(p):
    if not p:
        raise ArithmeticError("finite check failed")


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def tree(depth):
    row = [(4, 0)]
    yield row
    for _ in range(depth):
        new = []
        for x, h in row:
            new.append((2 * x, h))
            if x % 3 == 2:
                new.append(((2 * x - 1) // 3, h + 1))
        row = new
        yield row


def profile(y, bound):
    return int(y <= bound)


def check_identity(rows):
    """The unscaled identity (4), with boundary term included."""
    count = edge = 0
    for cut in (F(1), F(31, 32), F(4, 5), F(2, 3), F(3, 4), F(5, 6)):
        forcing = []
        for t, row in enumerate(rows):
            direct = [F(0)] * (t + 1)
            source = [F(0)] * (t + 1)
            for v, h in row:
                scale = F(3**h, 4 << t)
                x = profile(scale * v, cut)
                direct[h] += F(x, v)
                source[h] -= F(x, 2 * v)
                if v % 3 == 2:
                    x2 = profile(scale * (v - F(1, 2)), cut)
                    source[h] += F(3 * x2, 2 * v - 1)
                    edge += int(x != x2 and t + 1 < len(rows))
            for h in range(t + 1):
                val = F(comb(t, h) * profile(1, cut), 4 << t)
                for j, prev in enumerate(forcing):
                    s = t - 1 - j
                    for g, u in enumerate(prev):
                        if 0 <= h - 1 - g <= s:
                            val += u * F(comb(s, h - 1 - g), 1 << s)
                need(val == direct[h])
                count += 1
            forcing.append(source)
    need(edge > 0)
    return count, edge


def check_lattice(rows):
    """Exact lattices including parity, and half-open endpoint tiling."""
    count = 0
    for t, row in enumerate(rows):
        for x, h in row:
            v = x
            grade = 0
            for _ in range(t):
                need(v != 4)
                grade += v % 2
                v = step(v)
            need(v == 4 and grade == h)
            for j in range(1, 11):
                grade += v % 2
                v = step(v)
                m = 2 * grade - (t + j)
                b = j % 2
                need(2 * h - t == m + 2 - b)
                need(F(4 << t, 3**h) == F(4, 3)**h * F(2)**(b - m))
                count += 1
    for m in range(-6, 7):
        for b in range(2):
            bins = [F(4, 3)**h * F(2)**(b - m) for h in range(-40, 41)]
            for u in (F(1, 8), F(1, 3), F(1, 2), F(3, 4), F(1)):
                for lo in [F(1), F(2), *[u * r for r in bins[30:50]]]:
                    need(sum(lo < u * r <= F(4, 3) * lo for r in bins) == 1)
                    count += 1
    return count


def check_cut():
    """First score maximum gives a strict cell and a constrained tail."""
    count = 0
    for t in range(14):
        for w in range(1 << t):
            s = [0]
            for i in range(t):
                s.append(s[-1] + 3 - 5 * ((w >> i) & 1))
            m = s.index(max(s))
            need(all(v < s[m] for v in s[:m]))
            need(all(v <= s[m] for v in s[m:]))
            if 20 * w.bit_count() <= 11 * t:
                need(12 * m >= t)
            count += 1
    return count


if __name__ == "__main__":
    data = list(tree(13))
    print("First-visit identities and nonzero edges", check_identity(data))
    print("Grade and lattice checks", check_lattice(data))
    print("Word cuts", check_cut())
