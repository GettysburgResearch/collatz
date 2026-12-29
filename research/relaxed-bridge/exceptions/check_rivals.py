"""Finite checks of Rivals and the scalar comparisons in Coincidence and Both.

No dependencies beyond the standard library. Run with assertions enabled.
The search is over finite endpoints. It makes no assumption on actual
escapes and cannot check an asymptotic assertion.
"""

from fractions import Fraction as F


def step(x):
    return (3 * x + 1 if x % 2 else x) // 2


def G(x):
    a = F(13, 2)
    u = F(1)
    while x < a * u:
        u /= 2
    while x >= a * 2 * u:
        u *= 2
    return min(3 * x - u, (3 * a - 1) * 2 * u)


def compare(x, times, final_j=1, final_c=1):
    """The last position in times can be a skip."""
    z = x
    y = x
    for t in times[:-1]:
        z = 3 * z - 2**t
        y = G(y)
    z = 3**final_j * z - final_c * 2**times[-1]
    for _ in range(final_j):
        y = G(y)
    assert z >= y, (x, times, final_j, z, y)
    return z


def scalar_checks():
    x = F(8)
    for _ in range(17):
        x = G(x)
    assert x == 539617664 and x > 2**26 * 8
    assert 2 ** (32 * 26 - 17) * 13 ** (32 * 17) < 37 ** (32 * 17)
    x = F(5)
    high = F(167, 27)
    for j in (1, 2, 3):
        times = [0, 1, 3][:j]
        compare(x, times, 2, 1)
        compare(x, times, 3, 9)
    assert compare(F(19, 3), [0, 1, 2, 3]) == 448
    times = [0, 1, 3, 4]
    assert compare(x, times, 3, 7) == 2912
    assert compare(x, times, 4, 27) == 8640
    assert compare(high, times, 2, 1) == 1280
    z = x
    for t in (0, 1, 3):
        z = 3 * z - 2**t
    z = 3 * (9 * z - 2**4) - 2**5
    for _ in range(6):
        x = G(x)
    assert z == 2944 >= x
    assert compare(high, times + [5], 2, 3) == 3648
    assert compare(high, times + [5, 6]) == 3584
    for m in range(1, 1 + 16 * 9):
        if m % 3 == 0 or m % 4 != 3:
            continue
        p = 3 * m - 2
        if m % 8 == 7:
            assert p % 8 == 3
            new_m = (9 * m + 1) // 8
            assert new_m % 9 == 8
            assert step(step(step(p))) == 3 * new_m - 2
            if m % 3 == 2:
                assert (m - 1) % 3 != 0 and step(step(step(m - 1))) == new_m
        elif step(step(step(m))) % 2:
            assert m % 16 == 11 and p % 16 == 15


def phase_checks():
    """Both §4, all endpoint inequalities, with exact margins."""
    columns = [(2, 1), (3, 1), (3, 7), (4, 19), (4, 25), (5, 81)]
    rows = [
        (3, [], [F(3, 4), F(25, 4), F(1, 4), F(43, 4), F(19, 4), F(161, 4)]),
        (F(13, 3), [0], [F(k, 2) for k in (7, 39, 21, 53, 255, 223)]),
        (F(55, 9), [0, 2], [52, 60, 412, 52, 348, 284]),
        (F(1343, 243), [0, 1, 3, 4], [0, 256, 512, 768, 5120, 4864]),
    ]
    for t, (x, earlier, margins) in zip((0, 2, 4, 6), rows):
        X = x
        for u in earlier:
            X = 3 * X - 2**u
        for (j, c), expected in zip(columns, margins):
            Z = 3**j * X - c * 2**t
            e = 1 if t and c in (1, 7, 25) and (j, c) != (3, 1) else 0
            if t == 4 and e and j in (2, 3):
                e = 2
            if e:
                assert (3**j + c) % 4 == 2
            if e == 2:
                assert (3**j * 5 + c) % 8 == 6
            for u in range(1, e + 1):
                Z = 3 * Z - 2 ** (t + u)
            y = x
            for _ in range(len(earlier) + j + e):
                y = G(y)
            assert Z - y == expected >= 0
    for m in range(7, 7 + 32 * 9, 2):
        for b, r in [(2, 3), (4, 1)]:
            p = b * m - r
            if not p % 3 or not m % 3 or p % 8 != 3 or m % 4 != 3:
                continue
            v = step(step(step(p)))
            assert v % 9 == 4
            if v % 2 == 0:
                assert step((v - 1) // 3) == v // 2
                continue
            for bp, rp in [(2, 1), (2, 3), (4, 1)]:
                w, rem = divmod(v + rp, bp)
                if rem or w % 2 == 0:
                    continue
                if (bp, rp) == (2, 1):
                    if b == 4:
                        assert step(step(m)) == w + 1
                    else:
                        assert m % 16 == 7
                        if w % 4 == 1:
                            assert step(step(step(m))) == 4 * ((3 * w + 1) // 4 + 1)
                else:
                    assert w % 9 == 8
                    z = 4 * (w + 1) // 9 - 1
                    assert step(step(z)) == w and z % 2
                    if bp == 4:
                        assert z < m and z % 3
                    elif b == 2:
                        assert z < m and (m % 3 == 1 or z % 3)


def levels(y, depth):
    rows = [{y: 0}]
    for _ in range(depth):
        prev = {}
        for x, q in rows[-1].items():
            prev[2 * x] = q
            if x % 3 == 2:
                prev[(2 * x - 1) // 3] = q + 1
        rows.append(prev)
    return rows[::-1]


def finite_checks():
    checked = 0
    slips = set()
    n = 15
    for y in range(2, 129, 3):
        if y % 9 == 5:  # Need a unit odd predecessor for the final comparison.
            continue
        rows = levels(y, n)
        p, m, h, gains = [], [], [], []
        # Scale all normalized weights and defects by Z=2^n y.
        Z = (2**n) * y
        P, M = [], []
        contact = []
        for i, row in enumerate(rows):
            units = [x for x in row if x % 3]
            v = min(units, key=lambda x: x * 3 ** row[x])
            b = min(row, key=lambda x: (-row[x], x))
            p.append(v)
            m.append(b)
            h.append(row[b])
            P.append(2**i * 3 ** row[v])
            M.append(2**i * 3 ** row[b])
            contact.append(v == min(units) and v % 2 == 1)
        for i in range(n):
            g = P[i + 1] * p[i + 1] - P[i] * p[i]
            gains.append(g)
            j = rows[i][p[i]] - rows[i + 1][p[i + 1]]
            c = 2 * p[i + 1] - 3**j * p[i]
            assert j >= 0
            if p[i] % 2:
                assert j >= 1 and 0 < c <= 3 ** (j - 1) and c % 3
                assert g > 0 and 3 * g <= P[i]
                if not contact[i]:
                    assert 3 * P[i] <= M[i]
            else:
                assert j == c == g == 0
        for x in rows[0]:
            if x % 3 == 0:
                continue
            z = x
            coverage = 0
            for i in range(n):
                q = rows[i][z]
                if P[i] >= (2**i) * 3**q:
                    assert p[i] <= z
                    coverage += gains[i]
                z = step(z)
            assert z == y
            delta = Z - P[0] * p[0]
            assert 3 * coverage >= 3 * delta - 2 * (Z - x * 3 ** rows[0][x]) >= delta
            checked += 1
        U = R = B = 0
        for i in reversed(range(n)):
            k = h[i] - h[i + 1]
            assert k in (0, 1)
            if contact[i]:
                R += M[i]
            if k:
                U += M[i]
                drop = step(m[i]) - m[i + 1]
                assert m[i] % 2 and drop >= 0
                slips.add(drop)
                if drop:
                    assert m[i + 1] % 3 != 2
                if drop == 1:
                    assert m[i + 1] % 2 and i + 2 <= n
                    assert h[i + 1] == h[i + 2]
                    assert 2 * m[i + 2] - m[i + 1] == 1
                if drop >= 2:
                    B += drop * M[i]
            else:
                assert 2 * m[i + 1] >= m[i]
            assert 3 * (Z - M[i] * m[i]) >= U - 2 * B
            assert U <= 5 * R + 15 * B
            if m[i] % 3:
                assert U <= 2 * R + 6 * B
    assert {0, 1, 2} <= slips
    print(f"{checked} finite paths, {n} shortcuts each, replacement sizes {sorted(slips)}")


if __name__ == "__main__":
    scalar_checks()
    phase_checks()
    finite_checks()
