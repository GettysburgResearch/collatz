"""Finite checks for FOUR, TRANSFER, RENEWAL and the two clock identity."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import floor


def path(x, n):
    q = 0
    for _ in range(n):
        b = x % 2
        q += b
        x = ((3 if b else 1) * x + b) // 2
    return x, q


def require(ok):
    if not ok:
        raise ArithmeticError("failed identity")


def short_tapes():
    count = 0
    for l in range(1, 7):
        for h in range(-4, 5):
            for c in (0, 1, 3):
                for x in range(1 << l):
                    y = 3**c * x + h
                    z, i = path(x, l)
                    w, j = path(y, l)
                    u, v = path(x + (7 << l), l)
                    a, b = path(y + 3**c * (7 << l), l)
                    require(v == i and b == j)
                    require((u - z, a - w) == (7 * 3**i, 7 * 3**(j + c)))
                    if i == j + c:
                        require(a - u == w - z)
                    count += 1
    return count


def negative_lines():
    count = 0
    for p, q in product(range(1, 9), repeat=2):
        for slope in (-p, q):
            a = abs(slope)
            lag = (a & -a).bit_length() - 1
            for f in (F(0), F(1, 7), F(1, 2)):
                for z in (F(13, 6), F(-4, 3)):
                    b = floor(f + z)
                    d, j = path(b, lag)
                    for u in range(1, 25):
                        x = floor(f + slope * u + z)
                        require(path(x, lag) == (d + 3**j * (slope // 2**lag) * u, j))
                        count += 1
    return count


def crossing():
    count = 0
    for n in range(1, 13):
        for bits in product((0, 1), repeat=n):
            scales = [F(1)]
            for b in bits:
                scales.append(scales[-1] * F(2, 3**b))
            reversed_min = min(scales[-1] / s for s in scales[:-1])
            for level in [F(2), F(7, 4), F(8, 3), max(F(1), scales[-1])]:
                direct = max(scales[:-1]) < level <= scales[-1]
                reverse = 1 <= scales[-1] / level < reversed_min
                require(direct == reverse)
                count += 1
    return count


def two_clocks():
    count = 0
    records = {}
    for x in range(1, 513):
        y = x
        t = q = 0
        correction = F(1)
        while y != 1 and t < 2000:
            if y % 2:
                correction *= F(3 * y, 3 * y + 1)
                q += 1
            y = path(y, 1)[0]
            t += 1
        require(y == 1 and correction == F(x * 3**q, 2**t))
        records[x] = t, q, correction
    for n in range(2, 258):
        marginal = Counter()
        for x in range(1, n):
            t, q, a = records[x]
            u, r, b = records[n - x]
            require(F(2**(t+u), 3**(q+r)) == F(x * (n - x)) / (a*b))
            require(F(2**t * 3**r, 2**u * 3**q) == F(x, n-x) * b / a)
            marginal[(t + q - u - r) % 7] += 1
            count += 1
        require(all(marginal[i] == marginal[-i % 7] for i in range(7)))
    return count


if __name__ == "__main__":
    print("Counted lifts and signed line lags", short_tapes(), negative_lines())
    print("Reversed first crossings and positive splits", crossing(), two_clocks())
