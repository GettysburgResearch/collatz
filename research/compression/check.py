"""Finite checks for the interval argument. Does not verify the asymptotic inputs."""
from fractions import Fraction as Q
from math import comb
from itertools import product


def logarithm(x):
    # Natural log for positive x. Geometric majorant after the first 50 terms.
    x = Q(x)
    t = (x - 1) / (x + 1)
    z = 2 * sum(t**(2*i+1) / (2*i+1) for i in range(50))
    error = 2 * abs(t)**101 / (101 * (1-t*t))
    scale = 10**18
    return Q((z-error)*scale // 1, scale), Q((z+error)*scale // 1 + 1, scale)


def constants():
    x, X = logarithm(2)
    y, Y = logarithm(3)
    a, b = y/X, Y/x
    assert Q('1.584') < a <= b < Q('1.585')
    assert X < Q('.694')
    # mu = -log2(gamma-1), H_2(1/gamma) = log2 gamma + (1-1/gamma)*mu
    l, h = -logarithm(b-1)[1]/X, -logarithm(a-1)[0]/x
    assert Q('.773') < l <= h < Q('.774')
    assert Q('.94995') < logarithm(a)[0]/X + (1-1/a)*l
    assert logarithm(b)[1]/x + (1-1/b)*h < Q('.95')
    s = Q('.216')
    assert h+s < 1 and l-s > -1 and X*s*s / 8 < Q('.00405')
    assert 2 / (X*b*b) > Q('1.14')
    # At v=.40, and the derivative gap is increasing for v>=.40.
    assert Q('1.14')*Q('.40')**2 > Q('.10')+Q('.40')*s/a
    assert s/b > Q('.95')/7
    assert 5*l/14 > Q('.95')*b/7
    assert Q('.10')/7 - Q('.00405')-h*Q('.00001')/a > Q('.0102')
    assert Q('.01')+h*Q('.00001')/a < Q('.01001')
    assert b*Q('.01')/l + Q('.00001') < Q('.1')
    assert 1-Q('.01001')/Q('1.14')*(2/Q('.40')**2 + 1/Q('.16')**2) > Q('.52')
    assert all(comb(10, 2*j) <= comb(5, j)*3**(2*j) for j in range(6))
    assert Q(4, 9)*Q('.52') > Q('.2')
    assert Q(4, 9)*Q('1.16') < Q('.60')
    assert Q('1.16')+Q('.01') < Q('1.2')
    print("constants, tenth moments and margin checked")


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def numerator(word):
    u = 0
    for i, w in enumerate(word):
        if w:
            u = 3*u + 2**i
    return u


def words():
    tested = 0
    for k in range(1, 15):
        seen = set()
        for w in product((0, 1), repeat=k):
            q, z = sum(w), numerator(w)
            x = (-z * pow(3**q, -1, 2**k)) % 2**k
            assert x not in seen
            seen.add(x)
            y = x + (2**k)*(10**28+7)
            start = y
            j = 0
            for t, bit in enumerate(w):
                assert y % 2 == bit
                y = step(y)
                j += bit
                if 3**j * 16 < 2**(t+1):
                    # For the first crossing of excess -4 check the earlier intercept.
                    assert numerator(w[:t+1]) <= (t+1)*2**(t+1)
                    break
            y = start
            for _ in w:
                y = step(y)
            assert 2**k*y == 3**q*start+z
            assert (2**k*y-z) % 3**q == 0
            # Is the next bit of Z determined by a known translate and this bit?
            for t, bit in enumerate(w):
                prefix = 3**(q-sum(w[:t]))*numerator(w[:t])
                assert (z-prefix) % 2**(t+1) == bit*2**t
            tested += 1
    print(tested, "words checked")


def schedules():
    for k in range(1, 13):
        dist = {(): Q(1)}
        for _ in range(k):
            new = {}
            for history, prob in dist.items():
                p = Q(4, 9) if not history else Q(4, 5)*(1-history[-1])
                for bit, w in ((1, p), (0, 1-p)):
                    if w:
                        new[history+(bit,)] = prob*w
            dist = new
        assert sum(dist.values()) == 1
        for j in range(k):
            assert sum(p*w[j] for w, p in dist.items()) == Q(4, 9)
            assert not any(w[j] and j and w[j-1] for w in dist)
            assert sum(p*w[j]*w[0] for w,p in dist.items()) == (
                Q(4, 9)**2+Q(20, 81)*Q(-4, 5)**j)
    print("activation laws through 12 blocks checked")


if __name__ == '__main__':
    constants()
    words()
    schedules()
