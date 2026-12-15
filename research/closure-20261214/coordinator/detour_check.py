"""Exact finite calculations used in DETOUR.md. Python 3.10+."""
from fractions import Fraction as F
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "algebra"))
from leading import K, L, branch, member, project  # noqa: E402


def step(s):
    if s.numerator % 2:
        return (3*s - 1)/2
    return s/2


def small_table():
    z = -F(2**10, 3**8)
    x = 16*(64*z-29)/81
    y = 32*z-14
    hits = {(0, 3): [(2, 3)], (0, 4): [(1, 2), (3, 6), (6, 30)],
            (1, 1): [(1, 2), (3, 6), (5, 22)],
            (2, 9): [(2, 3)], (2, 10): [(1, 2)]}
    for h, (base, count) in enumerate(((x, 4), (y, 1), (z, 10))):
        for i in range(1, count + 1):
            s = 1 - (F(3, 2)**i)*base
            a, c = s.numerator, s.denominator
            assert 0 < a < 2**22 and c <= 3**11 and c % 2
            r = s
            for _ in range(17):
                assert r > 0
                r = step(r)
            assert r in (5, 7, 10)
            if c == 1:
                assert a in (5, 7, 10)
            out = []
            for j in range(1, 80):
                m = 1 + (a * pow(c, -1, 1 << j) - 1) % (1 << j)
                if member(j, m):
                    out.append((j, m))
            assert out == hits.get((h, i), [])
    assert 3**42 > 2**42 * 3**11
    print("Checked the 15 rational trajectories and all grades 1 through 79.")


def lifts(h):
    mod = 2**(18*h)
    t = (-9 * pow(3, -10, mod)) % mod
    t += mod * ((191*pow(2, -16, 243)-t)*pow(mod, -1, 243) % 243)
    lo, hi = 2**(20*h-1), 2**(20*h)
    t += ((lo - t + 243*mod - 1)//(243*mod)) * 243*mod
    if t < hi:
        yield t
        if t + 243*mod < hi:
            yield t + (hi - 1 - t)//(243*mod) * 243*mod


def test(t, h):
    z = t << 10
    y, a, b = 32*z-14, 24*z-10, 6*z-2
    x = 16*((64*z-29)//81)
    assert 81*x == 16*(64*z-29)
    q = (3**10*t+1)//2
    assert all(r % 6 == 2 for r in (x, y, z, a, q))
    assert b % 6 == 4
    assert z < b < x < a < q < y < (9*q+4)//8
    assert K(x) == {y, z} and K(y) == {a, b}
    assert K(z) == {q} and not K(a) and not K(b)
    assert L(y) == {y, z} and L(a) == {a} and L(q) == {q}
    assert project(b) is None
    s = x-1
    for _ in range(10):
        assert s >= x-1
        s = (3*s+1)//2 if s%2 else s//2
    assert s == 9*z-4 < x-1
    for _ in range(h):
        assert q % 6 == 2 and q % 8 == 4
        r = (q+4)*9//8-4
        assert K(q) == {r} and branch(q) == r
        q = r
    assert q**125 > x**126


if __name__ == "__main__":
    small_table()
    n = 0
    for h in (6, 8, 12, 20, 40):
        for t in lifts(h):
            test(t, h)
            n += 1
    assert n == 10
    print("Checked the original and projected rows on", n, "integer lifts.")
