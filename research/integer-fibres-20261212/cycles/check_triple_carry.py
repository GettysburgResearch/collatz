"""Integer replay of the common-calendar carry code. Python 3, stdlib."""
from itertools import product
from collections import Counter
from fractions import Fraction as F


def check(test):
    if not test:
        raise AssertionError("triple carry check failed")


def letter(a):
    # Raw digit strings, written from earliest to latest. The constant
    # 1 of each tag is subtracted in every digit.
    opts, b = ([(0,), (1,)], (2,)) if a == 2 else (
        [(0, 0), (0, 1), (1, 1)], (1, 2))
    out = Counter()
    for triple in product(opts, repeat=3):
        c, p = 0, 1
        for j, winding in enumerate(b):
            c = 3*c + p*sum(row[j] for row in triple)
            p *= 2**winding
        out[c] += 1
    check(len(out) == (4 if a == 2 else 10))
    check(sum(out.values()) == a**3)
    return out, 2**sum(b), 3**len(b)


def table(word):
    # For each carry keep the heaviest product multiplicity.
    best, scale = {0: 1}, 1
    for digit in word:
        weights, p, q = letter(int(digit))
        more = {}
        for z, m in weights.items():
            for v, c in best.items():
                i = q*v+scale*z
                more[i] = max(more.get(i, 0), c*m)
        best, scale = more, scale*p
    return len(best), sum(best.values())


def above_gamma(q):
    return 2**q.numerator > 3**q.denominator


def below_gamma(q):
    return 2**q.numerator < 3**q.denominator


def margins():
    lo, hi = F(158496, 100000), F(158497, 100000)
    check(below_gamma(lo) and above_gamma(hi))
    # A lower bound on minus log2 of the sum of maximum masses.
    for num, den, bound in [(5480, 5832, 8981),
                             (754923495, 918330048, 28268)]:
        check(den**100000 > 2**bound * num**100000)
    for g in lo, hi:
        h2, h3 = 3-3*g/4, 19*g/9-F(2, 9)
        t, u = 2-g, 2*g-3
        check(2*u < t < F(5, 2)*u)
        gain_a = 5*g-2*h3-h2+F(8981, 100000)
        gain_b = 12*g-5*h3-2*h2+F(28268, 100000)
        check(gain_a > -F(444, 10000))
        check(gain_b > F(605, 10000))
    gain = (8-5*hi)*F(605, 10000)-(12*hi-19)*F(444, 10000)
    check(gain > F(36, 10000))
    print("gain per date above 0.0036", gain)


if __name__ == "__main__":
    for word, expected in [("332", (337, 5480)),
                           ("3332332", (863239, 754923495))]:
        result = table(word)
        check(result == expected)
        print(word, *result)
    margins()
