"""Finite arithmetic examples for RankPacking.md, using exact integers."""

from itertools import combinations
from math import gcd


def det(rows):
    (a, b, c), (d, e, f), (g, h, i) = rows
    return a*(e*i-f*h) + d*(c*h-b*i) + g*(b*f-c*e)


def test_recurrences():
    checks = 0
    for a in range(-7, 8):
        for b in range(-5, 6):
            u = [2, 7]
            for j in range(12):
                u.append(b*u[-1]-a*u[-2])
            rows = [u[j:j+3] for j in range(12)]
            for t in combinations(rows, 3):
                assert det(t) == 0
                checks += 1
            d = [x*z-y*y for x, y, z in rows]
            assert all(v == a*w for w, v in zip(d, d[1:]))
    return checks


def test_primitive():
    checks = 0
    for a in range(1, 9):
        for b in range(-8, 9):
            for c in range(-8, 9):
                if gcd(gcd(a, b), c) > 1:
                    continue
                r, s = 2, b
                for t in range(1, 16):
                    assert gcd(gcd(a**t, s), c**t) == 1
                    r, s = s, b*s-a*c*r
                    checks += 1
    return checks


def test_wrap():
    checks = 0
    for p in range(2, 20):
        e = 3*p//5
        for n in (1, 7, 13):
            for r in range(p):
                for h in range(0, 7*p, 4):
                    q, u = divmod(r+h, p)
                    b = n+(r+n*e)//p
                    c = n+(u+n*e)//p
                    assert c+q == b+((r+n*e) % p + h)//p
                    checks += 1
    return checks


if __name__ == "__main__":
    print("minors", test_recurrences())
    print("primitive powers", test_primitive())
    print("winding counts", test_wrap())
