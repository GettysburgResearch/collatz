"""Exact short-grade and lift tests for MASKED.md. Python 3.10+."""
from fractions import Fraction as F
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "algebra"))
from leading import K, L, branch, member, project  # noqa: E402


def short_table():
    rows = [(1101*F(2, 3)**r, []) for r in range(13, 1, -1)]
    rows += [(734, [(2, 3), (13, 735)]),
             (1101, [(1, 2), (3, 6), (8, 78), (13, 1102)]),
             (825, [(1, 2), (7, 58), (12, 826)]),
             (6, [(2, 3)]),
             (618, [(2, 3), (4, 11), (6, 43), (11, 619)]),
             (9, [(1, 2)]),
             (57, [(1, 2), (7, 58)]),
             (42, [(2, 3), (4, 11), (6, 43)]), (0, [])]
    for b, hits in rows:
        s = F(b+1)
        a, c = s.numerator, s.denominator
        assert 0 < a < 2**26 and c <= 3**13 and c % 2
        for _ in range(32):
            assert s > 0
            s = (3*s-1)/2 if s.numerator % 2 else s/2
        assert s in (1, 5, 7, 10)
        out = []
        for j in range(1, 121):
            m = 1 + (a*pow(c, -1, 1 << j) - 1) % (1 << j)
            if member(j, m):
                out.append((j, m))
        assert out == hits
    assert 3**58 > 2**58 * 3**13
    print("Checked", len(rows), "negative trajectories and grades 1 through 120.")


def lifts(h):
    step = 3**15 << (18*h)
    Z = ((1101 + 2*3**14)*pow(2, -18*h-8, 3**15) % 3**15) << (18*h)
    lo, hi = 2**(20*h-1), 2**(20*h)
    Z += ((lo - Z + step - 1)//step)*step
    if Z < hi:
        yield Z
        if Z + step < hi:
            yield Z + (hi - 1 - Z)//step*step


def check(Z, h):
    x = ((256*Z - 1101)//3**14) << 14
    q, u = Z-4, Z//48
    y, w = 128*Z-550, 96*Z-412
    d, e, f = 36*Z-154, 9*Z-38, 27*Z//4-28
    g, p = 81*Z//32-10, 81*Z//128-2
    assert 3**14 * x == (256*Z - 1101)*2**14
    assert K(x) == {y, q, u}
    assert K(y) == {w}
    assert K(w) == {d, e, (Z//8)*9-4}
    assert not K(d) and K(e) == K(2*e) == {f}
    assert K(f) == {g, p} and not K(g)
    assert project(e) == 2*e and project(p) is None
    assert max(2*u, p) < x < min(q, y, w, d, e, f, g)
    assert set(s % 6 for s in [x, q, y, w, d, f, g]) == {2}
    r = x-1
    for _ in range(31):
        assert r >= x-1
        r = (3*r+1)//2 if r%2 else r//2
    assert r == 243*Z//512-2 < x-1
    for compressed in (False, True):
        s = {x}
        v = q
        for j in range(1, h+2):
            t = set()
            for a in s:
                if compressed:
                    b = branch(a)
                    t ^= L(b) if b else set()
                else:
                    t ^= K(a)
            s = {a for a in t if a >= x}
            other = {1: {y}, 2: {w}, 3: {d, 2*e if compressed else e},
                     4: {f}, 5: {g}}
            extra = {8*(v+4)//9 - 4} if j >= 3 else set()
            assert s == {v} | extra | other.get(j, set())
            if j <= h:
                v = 9*(v+4)//8 - 4
        assert v**125 > x**126


if __name__ == "__main__":
    short_table()
    n = 0
    for h in (14, 15, 18, 24, 30):
        for Z in lifts(h):
            check(Z, h)
            n += 1
    assert n == 10
    print("Checked both masked iterations on", n, "integer lifts.")
