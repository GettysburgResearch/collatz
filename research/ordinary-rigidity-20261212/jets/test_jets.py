"""Replay the cycle denominator test by two independent integer calculations."""
from fractions import Fraction
from itertools import product
from math import comb, gcd, lcm
from collections import Counter


def actual(word, k):
    """Translate the original two-variable numerator and divide by the denominator."""
    a, p = sum(word), len(word)
    D = 2**a - 3**p
    powers = [(sum(word[:i]), p-1-i) for i in range(p)]
    quot, c = {}, 1
    for n in range(k+1):
        for i in range(n+1):
            j = n-i
            b = sum(comb(r, i) * comb(s, j) * 2**(r-i) * 3**(s-j)
                    for r, s in powers if r >= i and s >= j)
            b -= sum(quot[i-h, j] * comb(a, h) * 2**(a-h)
                     for h in range(1, min(i,a)+1))
            b += sum(quot[i, j-h] * comb(p, h) * 3**(p-h)
                     for h in range(1, min(j,p)+1))
            quot[i, j] = Fraction(b, D)
            c = lcm(c, quot[i, j].denominator)
        yield c


def prediction(word, k, shift=0):
    """Use only the discrepancy exponents and one root modulo D."""
    a, p = sum(word), len(word)
    D = 2**a - 3**p
    assert D > 0 and gcd(a,p) == 1
    s = pow(a, -1, p)
    t = (1 - s*a)//p
    u = pow(3, s, D) * pow(2, t, D) % D + shift*D
    ds = [p*sum(word[:i])-i*a for i in range(p)]
    exps = [d-min(ds) for d in ds]
    b = [sum(comb(e,j) * pow(u,e-j) for e in exps if e >= j)
         for j in range(k+1)]
    for n in range(k+1):
        z = 1
        for j in range(n+1):
            power = D**(n-j+1)
            z = lcm(z, power//gcd(power, b[j]))
        yield z


def check():
    counts = Counter()
    for p in range(1, 7):
        for word in product(range(1,5), repeat=p):
            a = sum(word)
            D = 2**a - 3**p
            if D < 1 or gcd(a, p) > 1:
                continue
            k = 5
            left = list(actual(word, k))
            assert left == list(prediction(word, k)), word
            assert left == list(prediction(word, k, -2)), word
            counts["words"] += 1
            counts["partial cancellation at zero"] += int(1 < left[0] < D)
            counts["integral"] += int(left[0] == 1)
            counts["delayed growth"] += int(left[1] != D*left[0])
            assert all(y % x == 0 and D*x % y == 0 for x,y in zip(left, left[1:]))
    assert counts["words"] == 2322
    witness = (1, 1, 1, 3, 4, 5, 4)
    assert list(actual(witness, 6)) == list(prediction(witness, 6))
    c0,c1,c2,c3 = list(actual(witness, 3))
    assert c1 == c0**2 and c2 == c0**3 and c3 == c2 * 522101
    print(dict(counts))
    for w in [(1,1,3),(1,2,2),(2,2,3),(2,)]:
        print(w, list(actual(w, 5)))


if __name__ == "__main__":
    check()
