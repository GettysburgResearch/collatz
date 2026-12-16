"""Finite identities in MINIMA.md, independent of the Subspace Theorem."""
from fractions import Fraction as F
from math import lcm, prod
from random import Random


def valuation(n, p):
    assert n
    n = abs(n)
    count = 0
    while n % p == 0:
        count += 1
        n //= p
    return count


def prime_absolute(x, p):
    assert x
    return F(p) ** (valuation(x.denominator, p) - valuation(x.numerator, p))


def check():
    rng = Random(72709)
    primes = (3, 5, 7, 13)
    pairs = gaps = reciprocal = 0
    for _ in range(250):
        n = rng.randrange(10, 51)
        x = [rng.randrange(1, 1 << 45)]
        g = [F(1)]
        q = [0]
        for t in range(n):
            bit = x[t] % 2
            x.append((3**bit*x[t]+bit)//2)
            g.append(g[t]*F(3**bit, 2))
            q.append(q[t]+bit)
            assert x[t+1]/g[t+1]-x[t]/g[t] == F(bit, 3)/g[t]

        dates = sorted({0, n} | set(rng.sample(range(1, n), 5)))
        odd = [t for t in dates if x[t] % 2]
        common = lcm(*(x[t] for t in odd))
        for first, last in zip(odd, odd[1:]):
            v = g[first] * (common // x[first])
            v2 = g[last] * (common // x[last])
            assert 0 <= v - v2 <= v*n/(3*min(x[first:last+1]))
            assert prod(prime_absolute(v, p) for p in (2, *primes)) == (
                1/g[first]/prod(p**valuation(common//x[first],p) for p in primes))
            reciprocal += 1
        common = rng.choice([1, 11, 17, 19*23, 29**2])
        shifted = {}
        for p in primes:
            for t in dates:
                a = (x[t] - common) % (2*common) + 2*common*rng.randint(-10,10)
                shifted[t,p] = a
                w = (x[t]-a)/g[t]/common
                assert valuation(w.numerator, 2)-valuation(w.denominator, 2) == t
                assert prime_absolute(w, 2)*prime_absolute(w, 3) == (
                    g[t]/3**valuation(x[t]-a, 3))
                if p != 3:
                    assert prime_absolute(w, p) == F(1, p**valuation(x[t]-a,p))

        def gain(a, b):
            return g[b]/min(g[a:b+1])

        for i, s in enumerate(dates):
            for j in range(i+1, len(dates)):
                t = dates[j]
                h, d = t-s, q[t]-q[s]
                intercept = 2**h*x[t]-3**d*x[s]
                assert 0 <= intercept <= 3**h-2**h
                assert gain(s,t) <= F(x[t], min(x[s:t+1]))
                assert gain(s,t) <= prod(gain(dates[l-1],dates[l])
                                         for l in range(i+1,j+1))
                gaps += 1
                for p in primes:
                    a, b = shifted[s,p], shifted[t,p]
                    value = 3**d*a+intercept-2**h*b
                    assert value % 2 == 1 and value % common == 0
                    assert valuation(value,p) >= min(valuation(x[s]-a,p),
                                                    valuation(x[t]-b,p))
                    pairs += 1
    print(f"Verified {gaps} gap comparisons, {reciprocal} reciprocal pairs and {pairs} shifted prime pairs.")


if __name__ == "__main__":
    check()
