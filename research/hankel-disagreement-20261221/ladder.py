"""Finite exact tests of the reverse first-passage calculation in LADDER."""
from fractions import Fraction as F
from itertools import product
from math import exp
from check import step
from origins import den,alpha


def legal(w,z):
    for bit in reversed(w):
        if bit:
            if z%3 != 2:
                return None
            z = (2*z-1)//3
        else:
            z *= 2
    return z


def retained(w):
    score = 0
    for bit in reversed(w[1:]):
        score += alpha-den*bit
        if score <= 0:
            return False
    return score+alpha-den*w[0] <= 0


def scores(x,t):
    out = [0]
    for _ in range(t):
        out.append(out[-1]+alpha-den*(x%2))
        x = step(x)
    return out


def replay(n):
    mean,checks = F(0),0
    for k in range(1,n+1):
        for w in product((0,1),repeat=k):
            if not retained(w):
                continue
            m = 3**sum(w)
            assert sum(legal(w,z) is not None for z in range(1,m+1)) == 1
            mean += F(1,2**k)
            for z in range(1,301):
                x = legal(w,z)
                if x is None:
                    continue
                s = scores(x,k+8)
                right = max(scores(z,8)) == 0
                left = max(s) == 0 and s[1:].index(max(s[1:])) == k-1
                assert left == right
                assert 0 <= (2**k)*z-m*x < 32768*2**k
                checks += 1
    count = 0
    for w in product((0,1),repeat=n):
        v = 0
        for bit in w:
            v += alpha-den*bit
            if v <= 0:
                count += 1
                break
    assert mean == F(count,2**n) < F(77,100)
    return mean,checks


if __name__ == "__main__":
    assert 3**37 < 2**59 and 3**630900 < 2**999958
    assert F(77,100)**100 < F(45,10**13)
    assert F(32767,32768)**100 - F(1,2**26) > F(9969,10000)
    print("Finite mean and legal real-word tests", replay(13))
    # Floating values for inspection only.
    print("Negative exponential moment",(exp(-alpha/den)+exp(1-alpha/den))/2)
