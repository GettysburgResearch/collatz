"""Integer replay for RECORDS.md. Keep all minimizers, including ties."""
from functools import lru_cache
from fractions import Fraction
from collections import Counter


def separate(value):
    k = 0
    while value % 3 == 0:
        value //= 3
        k += 1
    return value, k


@lru_cache(None)
def minimizers(y, depth):
    if not depth:
        return y, (y,)
    a, first = minimizers(2*y, depth-1)
    if y % 3 != 2:
        return a, first
    b, second = minimizers((2*y-1)//3, depth-1)
    if a == 3*b:
        return a, tuple(sorted(first+second))
    if a < 3*b:
        return a, first
    return 3*b, second


def follow(x, n):
    q = 0
    for _ in range(n):
        if x % 2:
            q += 1
            x = 3*x+1
        x //= 2
    return x, q


def records(y, depth):
    last = y
    prior = None
    for n in range(1, depth+1):
        h, origins = minimizers(y, n)
        assert h <= 2*last
        if h < 2*last:
            s, v = separate(h)
            vs = []
            for x in origins:
                z, q = follow(x, n)
                assert z == y and 3**q*x == h and x % 2
                sx, a = separate(x)
                assert s == sx and a+q == v
                vs.append(a)
            if prior:
                n0, s0, v0, vs0 = prior
                d = n-n0
                k = v-v0
                r = max(vs)
                x = origins[-1]
                assert k >= 1+r
                b = 2**d*s0-3**k*s
                assert 1 <= b <= 3**(k-1-r)
                assert b % 2 and b % 3
                assert Fraction(2*last, h) == 1+Fraction(b, 3**k*s)
                if min(vs0):
                    case = "nonunit"
                    assert k >= 2+r and k-r+max(vs0) >= 3
                else:
                    assert d <= (1 if s0 % 3 == 2 else 2)
                    if b == 1:
                        case = "ordinary"
                        assert k == 1+r and 2**d*s0 == 3*x+1
                    else:
                        case = "unit switch"
                        assert b >= 5 and k >= 3+r and 4*s0 > 27*x
                yield n, case, (s, s0, d, k, b, k-r+max(vs0))
            prior = (n, s, v, vs)
        last = h


def test():
    counts = Counter()
    for y in range(3, 10003):
        counts.update(case for _, case, _ in records(y, 13))
        if y % 250 == 0:
            minimizers.cache_clear()
    print("Depths through 13 on 3..10002", counts)
    for y, n in ((151877, 19), (27218, 15), (7535, 16)):
        rows = list(records(y, n))
        print(y, "depth", n, rows[-1], "origins", minimizers(y, n)[1])
        assert rows[-1][0] == n
        if y == 151877:
            assert rows[-1][2][:5] == (149831, 1011361, 2, 3, 7)
            assert minimizers(y, 17)[1] == (1011361,)
            assert follow(1348481, 2)[0] == 1011361
        elif y == 27218:
            assert rows[-1][2][2] == 6 and rows[-1][2][-1] == 5
        else:
            assert len(minimizers(y, n)[1]) > 1


if __name__ == "__main__":
    test()
