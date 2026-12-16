"""Finite consistency checks for EDGE.md, using only the Python standard library."""
from cmath import exp, pi
from fractions import Fraction as F
from functools import lru_cache
from math import log
from itertools import product


def circular(a, p):
    """Return the p-adic fractional part of a rational."""
    b, c = a.denominator, 1
    while b % p == 0:
        b //= p
        c *= p
    return F(a.numerator * pow(b, -1, c) % c, c)


def character(z):
    return exp(2j * pi * float(z % 1))


def trajectory(x, n):
    bits = []
    for _ in range(n):
        odd = x % 2
        bits.append(odd)
        x = (3**odd * x + odd) // 2
    return tuple(bits), x


def series(word):
    result = F(0)
    ones = 0
    for j, bit in enumerate(word):
        ones += bit
        result += F(bit * 2**j, 3**ones)
    return result


def launch(word):
    r = series(word)
    length = 2 ** len(word)
    return (-r.numerator * pow(r.denominator, -1, length)) % length


def check_words():
    count = 0
    p = 2 / 3
    alpha = log(2) / log(3)
    d = alpha * log(2 * p) + (1 - alpha) * log(2 * (1 - p))
    theta = log(p / (1 - p)) / log(3)
    for n in range(10):
        for word in product((0, 1), repeat=n):
            count += 1
            x = launch(word)
            r = series(word)
            q = sum(word)
            bits, y = trajectory(x, n)
            assert bits == word
            assert trajectory(x - 2**n, n) == (bits, y - 3**q)
            tau = circular(r / 2**n, 3)
            assert tau == F(y, 3**q)
            assert tau.denominator == 3**q
            assert 2**n * tau == x + r
            for b in range(n + 1):
                u = 2 ** (n - b) * tau
                assert (u - r / 2**b + circular(r / 2**b, 2)) % 1 == 0
                assert (u - (x + r) / 2**b) % 1 == 0
            g = F(3**q, 2**n)
            assert abs(q * log(2 * p) + (n - q) * log(2 * (1 - p))
                       - n * d - theta * log(g)) < 1e-12
    return count


def check_recursion():
    p = F(2, 3)

    @lru_cache(None)
    def transform(n, v, xi):
        if not n:
            return 1
        phase = character(v / 3 + circular(xi / 3, 3))
        return (float(1 - p) * transform(n - 1, 2 * v, 2 * xi)
                + float(p) * phase * transform(n - 1, 2 * v / 3, 2 * xi / 3))

    count = 0
    for n in range(7):
        for k in range(-4, 5):
            for m in range(3):
                xi = F(k, 2**n * 3**m)
                for v in (F(0), F(5, 13)):
                    direct = 0
                    for word in product((0, 1), repeat=n):
                        q = sum(word)
                        r = series(word)
                        weight = p**q * (1 - p)**(n - q)
                        direct += float(weight) * character((v + xi) * r - circular(xi * r, 2))
                    assert abs(direct - transform(n, v, xi)) < 1e-12
                    count += 1
    return count


def check_tail():
    count = 0
    p = F(2, 3)
    # Disjoint compact tents force the signed start to be exactly x = 5.
    def test(r, j):
        return max(F(0), 1 - 4 * abs(r - 2)) * max(F(0), 1 - 4 * abs(r + j - 7))

    for n in range(3, 9):
        direct = F(0)
        grouped = F(0)
        for word in product((0, 1), repeat=n + 3):
            count += 1
            q = sum(word)
            r = series(word)
            xn = launch(word[:n])
            expected_x = launch(word) % 2**n
            assert expected_x == xn
            g = F(3 ** sum(word[:n]), 2**n)
            assert r == series(word[:n]) + series(word[n:]) / g
            prob = p**q * (1 - p)**(len(word) - q)
            direct += prob * test(r, xn)
        prefix, _ = trajectory(5, n)
        q = sum(prefix)
        for tail in product((0, 1), repeat=3):
            r = series(prefix) + F(2**n, 3**q) * series(tail)
            qq = q + sum(tail)
            grouped += p**qq * (1 - p)**(n + 3 - qq) * test(r, 5)
        assert direct == grouped
    return count


if __name__ == '__main__':
    print('Checked', check_words(), 'words,', check_recursion(),
          'Fourier evaluations and', check_tail(), 'tail extensions.')
