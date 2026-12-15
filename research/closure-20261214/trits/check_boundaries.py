"""Finite arithmetic from BOUNDARIES. No test of the limiting assertions."""

from fractions import Fraction as Fr
from math import comb


def word(x, j):
    pos = []
    for i in range(j):
        if x & 1:
            pos.append(i)
            x = (3 * x + 1) // 2
        else:
            x //= 2
    return x, pos


def first_passage(x, k, c, L, horizon):
    a = 3**k * x + c
    grade = k
    for t in range(1, horizon + 1):
        grade += a & 1
        a = (a * (3 if a & 1 else 1) + (a & 1)) // 2
        if 8 * grade - 4 * t <= L:
            assert 4 * t >= 7 * L
            residual = Fr(a) - Fr(3**grade * x, 1 << t)
            assert 0 <= residual <= 6
            return t, grade, residual
    return None


def check_first_passages():
    counts = {}
    for L in range(1, 5):
        for x in range(8):
            for k in range(L, 2 * L + 1):
                for c in range(2 * 3**k + 1):
                    result = first_passage(x, k, c, L, 22)
                    if result:
                        t, grade, residual = result
                        counts.setdefault((L, x, t), set()).add((grade, residual))
    assert counts and max(map(len, counts.values())) <= 7


def check_descendants():
    for j in range(13):
        counts = [0] * (j + 1)
        for c in range(2**j + 1):
            end, pos = word(c, j)
            q = len(pos)
            assert 0 <= end <= 2 * 3**q
            assert Fr(c, 2**j) == Fr(end, 3**q) - sum(
                Fr(1, 3**i * 2**(j - a)) for i, a in enumerate(pos, 1)
            )
            for x in (3, 7):
                assert word(2**j * x + c, j) == (3**q * x + end, pos)
            if c < 2**j:
                counts[q] += 1
        assert counts == [comb(j, q) for q in range(j + 1)]


if __name__ == "__main__":
    check_first_passages()
    check_descendants()
    for v in range(128):
        assert word(8*v + 4, 3)[0] == word(8*v + 5, 3)[0] == 3*v + 2
    print("First passage, affine lift, count and forbidden-bracket checks passed")

