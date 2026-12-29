"""Finite exact check of the disjoint cell construction in Intervals.md."""

from fractions import Fraction as F


def valuation(n):
    return (n & -n).bit_length() - 1


def check_word(x, n):
    v = [x]
    g = []
    for _ in range(n):
        m = 3 * v[-1] + 1
        g.append(valuation(m))
        v.append(m >> g[-1])
    y = v[-1]
    a, b = F(1), F(0)
    count = 0
    for i in range(n - 1, -1, -1):
        gap = g[i]
        r = v[i + 1]
        assert a * r + b == y
        cell = a / 2**gap
        # q=3/2^(7/4)<9/10, so B_0=q/(3-3q)<3.
        assert 3**4 * 10**4 < 9**4 * 2**7
        for ratio in (F(1), F(2, 3), F(1, 13), F(3, 4096)):
            size = ratio * cell
            k = gap + 1
            while a * 10 > size * 2**k:
                k += 1
            legal = [j for j in range(k, k + 6)
                     if (r * 2**j - 1) % 9 in (3, 6)]
            assert len(legal) == 2
            offset = a / 2**legal[0]
            assert size / 640 <= offset and 10 * offset <= size
            assert b < b + offset <= b + 10 * offset <= b + cell
            count += 1
        b += cell
        a = 3 * cell
    assert a * x + b == y
    return count


if __name__ == "__main__":
    tests = sum(check_word(x, 15) for x in range(1, 1024, 2))
    print(f"OK: {tests} interval replacements")
