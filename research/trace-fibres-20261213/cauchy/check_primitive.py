"""Exact finite checks for PRIMITIVE, Python 3.10+."""
from collections import defaultdict
from math import factorial, prod
from random import Random


def valuation(n, p):
    assert n != 0
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def higher_difference(a, d, M, steps, modulus):
    # Multiplicative finite difference of (a+M*v)/(a+d+M*v) at v=0.
    if not steps:
        return a * pow(a+d, -1, modulus) % modulus
    h, *tail = steps
    numerator = higher_difference(a+M*h, d, M, tail, modulus)
    denominator = higher_difference(a, d, M, tail, modulus)
    return numerator * pow(denominator, -1, modulus) % modulus


def phases():
    rng = Random(192)
    count = 0
    for p in (2, 3, 5, 7, 11):
        for k in range(2, 9):
            for j in range(30):
                ell = 16 + j % 7
                r = (k+1)*ell - j % 3
                N = p**r
                M = p**ell * (p*rng.randrange(100) + 1)
                a = 1 + p*rng.randrange(1000)
                d = p**(2+j%4) * (1+p*rng.randrange(100))
                h = [rng.randrange(-25, 26) for _ in range(k)]
                coefficient = ((-1)**(k-1) * factorial(k-1) * M**k *
                               (pow(a, -k, N) - pow(a+d, -k, N)))
                assert valuation(coefficient, p) == k*ell + valuation(factorial(k)*d, p)
                got = higher_difference(a, d, M, h, N)
                assert got == (1+coefficient*prod(h)) % N
                count += 1
    return count


def grade(x, t):
    q = 0
    for _ in range(t):
        e = x % 2
        q += e
        x = ((1+2*e)*x+e)//2
    return q, x


def pairs():
    total = 0
    for p in (2, 3, 5):
        for b in (1, 3, 7, 15):
            for t in range(2, 11):
                A = 6000
                classes = defaultdict(list)
                words = {}
                for j in range(-157, 3200):
                    if j % p == 0:
                        continue
                    x = A+b*j
                    q, y = grade(x, t)
                    C = (y << t) - 3**q*x
                    residue = j % (1 << t)
                    assert words.setdefault((q,C), residue) == residue
                    classes[q,y,j % p**2].append((j,C))
                for (q,y,u), row in classes.items():
                    for j,C in row:
                        for v,D in row:
                            assert (v-j)*b*3**q == C-D
                            assert (v-j) % p**2 == 0
                            assert (v == j) == (C == D)
                            total += 1
    return total


if __name__ == '__main__':
    print(f'multiplicative differences={phases()}, ordered pairs={pairs()}')
