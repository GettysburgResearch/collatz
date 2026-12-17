"""Finite checks of FREQUENCIES.md, using integer phases and small exact grids."""
from itertools import product
from collections import defaultdict
from cmath import exp
from math import pi, cos


def require(ok):
    if not ok:
        raise ArithmeticError('finite identity failed')


def centered(b, q, m):
    M = 1 << m
    t = b * pow(3, -1-q, M) % M
    return t if 2*t < M else t-M


def source(bits):
    q = x = 0
    M = 1 << len(bits)
    for i, e in enumerate(bits):
        q += e
        x -= (e << i)*pow(3, -q, M)
    x %= M
    v = x
    for e in bits:
        require(v % 2 == e)
        v = (3**e * v + e)//2
    return x


def pairing():
    words = orientations = 0
    for m in range(2, 11):
        groups = defaultdict(list)
        for bits in product(range(2), repeat=m):
            g = tuple(sum(bits[i:i+2]) for i in range(0, m, 2))
            groups[g].append(source(bits))
            words += 1
        for g, seq in groups.items():
            for b in (1, 2, 5, 17):
                observed = abs(sum(exp(2j*pi*b*x/(1 << m)) for x in seq))/len(seq)
                mult = 1.0
                q = 0
                for j, a in enumerate(g[:m//2]):
                    if a == 1:
                        t = centered(b,q,m-2*j)
                        mult *= abs(cos(pi*t/(1 << (m-2*j))))
                    q += a
                require(abs(mult-observed) < 1e-11)
                orientations += 1
    return words, orientations


def blocks():
    carries = collisions = 0
    # Use shorter blocks to also see nontrivial exceptional vectors.
    for m in (10, 14, 18):
        s = 4
        for q in range(1, s+1):
            for gs in product(range(3), repeat=3):
                for length in (1,2,3):
                    t = s + 2*length
                    seen = {}
                    for b in range(1, 65):
                        code = []
                        v = q
                        d0 = d = centered(b,q,m-s)
                        for j, g in enumerate(gs[:length]):
                            v += g
                            power = m-s-2*j-2
                            f = centered(b,v,power)
                            c,r = divmod(3**g * f-d, 1 << power)
                            require(r == 0 and abs(c) <= 6)
                            if 16*abs(d) < (4 << power) and 16*abs(f) < (1 << power):
                                require(c == 0)
                            code.append(c)
                            d = f
                            carries += 1
                        code = tuple(code)
                        if code in seen:
                            other, old_first, old_last = seen[code]
                            u = d-old_last
                            require(d0-old_first == 3**(v-q)*u)
                            x = 3**(v+1) * u
                            y = x-(b-other)
                            require(y % (1 << (m-s)) == 0)
                            require(abs(u) <= (1 << (m-t)))
                            require(abs(x*(x-y)) <= 3**(v+1)*(1 << (m-t))*64)
                            collisions += 1
                        seen[code] = (b, d0, d)
    return carries, collisions


if __name__ == '__main__':
    require(3**63092 < 2**100000)
    require(100000**100000 < 2**95000 * 63092**63092 * 36908**36908)
    require(1000**1000 * 12 < 2**16 * 999**999)
    require(375 * 10**7 > 100000 * 25000)
    require(1 - (3/16)**2/2 + (3/16)**4/24 < 0.99)
    print('Words, pair products:', pairing())
    print('Carries, shared-block checks:', blocks())
