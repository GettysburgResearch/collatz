"""Integer upper bounds for segments of the physical tag language."""
from collections import Counter
from functools import lru_cache
from itertools import product
from fractions import Fraction as F

DEN = 10**6
# j = 3 uses different eligibility in the short and long groups.
V = {
    3: (1000000, 184019, 165876, 120557, 59361, 36926, 23842, 11000,
        20867, 15319, 3101, 2758, 2275, 2981, 5215, 11140, 11086, 14860,
        60494, 134543, 64772, 154589, 225257, 306504),
    1: (1000000, 182920, 164944, 118800, 49443, 27207, 6645, 4657,
        3927, 3927, 1670, 1069, 1783, 2842, 5183, 11150, 11099, 14881,
        60599, 134709, 64845, 154767, 225452, 306732),
    2: (1000000, 253913, 210316, 146038, 72630, 58941, 57425, 22307,
        32633, 30105, 17120, 13581, 18514, 54193, 41799, 65008, 64436,
        78965, 179772, 304027, 200353, 597523, 475209, 418010)
}
# Units of 1/1000 bit
EXTRA = {1: 970, 2: 1790, 3: 970}
RATE = {1: 2226, 2: 2366, 3: 2285}


def weight(j, t):
    return V[j][abs(t)] if abs(t) < len(V[j]) else DEN


def group(j, n):
    if j == 3:
        j = 1 if n == 5 else 2
    return tuple((b, b == 1 and i < 2*j) for i, b in
                 enumerate((2, 1, 2, 1, 2, 1, 2)[:n]))


@lru_cache(None)
def histogram(w):
    b = [a for a, _ in w]
    choices = [(1, 2, 4) if extra else (2, 4) for _, extra in w]
    digits = []
    for path in product(*choices):
        if any((path[i+1] << b[i]) < 2*path[i] for i in range(len(b)-1)):
            continue
        r, v = 0, 1
        for c, m in zip(path, b):
            r, v = 3*r + v*c, v << m
        digits.append(r)
    return Counter(x-y for x in digits for y in digits)


def row(w, u):
    # Count the residue classes of the quadruple required by output u.
    d = histogram(w)
    h, m = 1 << sum(a for a, _ in w), 3**len(w)
    width = 2*max(d)
    for t in range((h*u-width)//m, (h*u+width)//m+1):
        r = h*u - m*t
        yield t, sum(n*d[r-k] for k, n in d.items())


def below(x, millibits):
    return x.numerator**1000 <= x.denominator**1000 << millibits


def test(j):
    v, r, a = V[j], RATE[j], EXTRA[j]
    assert v[0] == DEN and all(0 < x <= DEN for x in v)
    assert below(F(15), 3907)
    assert below(F(36, 15), 1264)
    if j == 3:
        d = F(169924, 10**6)
        assert F(3907, 2)+(632+a)*d+776*(1-5*d)/2 < r
        assert abs(632+a-5*776//2) < 500
    else:
        assert F(3907, 2) + (632+a)*F(169926, 10**6) < r
    for n in (5, 7):
        w = group(j, n)
        ratios = [F(sum(z*weight(j, t) for t, z in row(w, u)), v[u])
                  for u in range(len(v))]
        base = 6 * 15**((n-1)//2)
        assert below(max(ratios)/base, a+(776 if j == 3 and n == 7 else 0)), (j, n, float(max(ratios)/base))
        for k in range(n):
            end = w[:k]
            start = w[n-k:]
            # H_empty is supported on 0. The starting suffix acts on it.
            for u in range(len(v)):
                z = dict(row(start, u)).get(0, 0)
                assert below(F(z*DEN, v[u]), k*r + 1000), (n, k, u)
            z = sum(count*weight(j, t) for t, count in row(end, 0))
            assert below(F(z, DEN), k*r + (3000 if j == 3 else 1500)), (n, k, z)
        print(f"Grade bound {j}, length {n}: full and cut groups passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    for j in (1, 2, 3):
        test(j)
