"""Exact finite replays for the entry depth construction."""
from collections import Counter
from fractions import Fraction
from random import Random

from check_rational import check, encoding


def bridge(k):
    random = Random(134659)
    v = 5
    backward = [4]
    for _ in range(k-1):
        options = [b for b in range(1, 7) if 2**b*v % 9 in (4, 7)]
        check(len(options) == 2)
        b = random.choice(options)
        backward.append(b)
        v = (2**b*v-1)//3
    return backward[::-1]


def actual(word):
    c, a = encoding(word)
    n = len(word)+1
    modulus = 2**(a+1)
    start = 2**(a+5*n) + ((2**a-c)*pow(3**len(word), -1, modulus)) % modulus
    x = start
    yield x
    for gap in word:
        x, r = divmod(3*x+1, 2**gap)
        check(not r and x % 2 == 1)
        yield x


def replay(k, last):
    word = bridge(k)
    word[-1] = last
    word += [2]*(k//4)
    n = k*len(word)+1
    q = 3**k
    modulus = 2**k
    counts2 = Counter()
    counts3 = Counter()
    for i, x in enumerate(actual(word*k)):
        y = x % q
        counts2[x % modulus] += 1
        if y % 3:
            counts3[y] += 1
        if i % len(word) == k:
            check(y == 1 if last == 4 else y % 3 == 2)
    target = Fraction(1, 5) if last == 4 else Fraction(0)
    m2 = sum(Fraction(c, n)**2 for c in counts2.values())
    m3 = sum(Fraction(c, n)**2 for c in counts3.values())
    err3 = m3 - 2*target*counts3[1]/n + target**2
    check(m2 >= 0 and err3 >= 0)
    return n, counts3[1], m2, err3


if __name__ == "__main__":
    for k in (12, 24, 36):
        for last in (4, 1):
            n, hits, m2, m3 = replay(k, last)
            print("k, final bridge exponent, N, 1 mod 3^k, errors",
                  k, last, n, hits, m2, m3)
