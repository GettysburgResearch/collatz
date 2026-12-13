"""Finite checks of the odd-index tests, the clocks and the common mass bound."""
from fractions import Fraction as F
from itertools import product


def check(value):
    if not value:
        raise AssertionError()


def probability(n):
    m = 0
    while 4**(m+1) <= n*3**(m+1):
        m += 1
    p3 = p4 = 0
    for x in range(1, n+1):
        y = x//(x & -x)
        for _ in range(m):
            z = 3*y+1
            gap = (z & -z).bit_length()-1
            check((y % 4 == 3) == (gap == 1))
            y = z >> gap
            check((y % 3 == 2) == (gap % 2 == 1))
        p3 += y % 3 == 2
        p4 += y % 4 == 3
    return n, m, F(p3, n), F(p4, n)


def crossing():
    tests = 0
    for length in range(1, 12):
        for word in product((0, 1), repeat=length):
            scores = [F(1)]
            for bit in word:
                scores.append(scores[-1]*F(2, 3**bit))
            for target in (F(3, 2), F(2), F(9, 2), F(8)):
                q = sum(word)
                arrived = max(scores[:-1]) < target <= scores[-1]
                final = F(2**length, 3**q)
                reverse = target <= final < 2*target
                reverse &= all(final/s > final/target for s in scores[:-1])
                check(arrived == reverse)
                tests += 1
    return tests


def bound():
    for i in range(512, 1025):
        w = F(i, 1024)
        check(w*max((1-w)/2, F(1, 8)) >= F(3, 32))
    check(F(5, 4)**3 > F(4, 3)**2)


if __name__ == "__main__":
    bound()
    print("Reverse crossing checks", crossing())
    for n in (256, 1024, 4096, 16384):
        print("X, m, P3, P4", probability(n))
