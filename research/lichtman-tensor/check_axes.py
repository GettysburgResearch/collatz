"""Certify recursive projection prices on disjoint differences.

Run python3 -B check_axes.py. All decisions use integers or Fractions.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from check_projection import log_up, power_up, PREC, convolve

PREFIX = F(621, 1000)
DEPTH = 5
PRICES = {'R': F(222, 100), 'T': F(171, 100)}
A = {'R': 3, 'T': 2}
LENGTH = {'R': 2, 'T': 1}
DIGITS = {'R': (2, -2, 3, -3, 5, -5), 'T': (1, -1)}
PARAM = [(269, 282, 284, 278, 246),
         (335, 308, 238, 204, 239),
         (386, 365, 306, 206, 171),
         (415, 389, 339, 265, 247),
         (434, 403, 359, 297, 249)]
X = {'R': (1114, 1225, 1101, 1347, 1207, 1100, 1511, 1354, 1235, 1124),
     'T': (1149, 1271, 1088, 1385, 1172, 1078, 1514, 1274, 1171, 1087)}


def groups(j, gamma):
    r, t = 2-gamma, 2*gamma-3
    if j == 1:
        return [('RRT', 7*gamma-11), ('RRTR', 8-5*gamma)]
    if j == 2:
        return [('RRT', t), ('R', r-2*t)]
    if j == 3:
        return [('RT', t), ('R', r-t)]
    return [('R', r), ('T', t)]


def weights(j, c):
    def row(k):
        start = (k-1)*(k-2)//2
        return [F(v, 1000) for v in X[c][start:start+k-1]] + [F(1)]
    x = row(j)
    if j == DEPTH:
        return [PRICES[c]]+x
    y = row(j+1)
    zero = F(A[c]*power_up(F(1, A[c]), 1-PREFIX), PREC)
    return [zero]+[v*v/y[i] for i, v in enumerate(x)]


def envelope(j, block):
    """Only one preimage of each vector of residues on a block."""
    data = {(0,)*j: F(1)}
    b, q = 1, 1
    for c in block:
        m = 3**LENGTH[c]
        w = weights(j, c)
        new = {}
        for v, mass in data.items():
            row = tuple(m*t for t in v)
            new[row] = mass*w[0]
            for i in range(j):
                for d in DIGITS[c]:
                    u = list(row)
                    u[i] += b*d
                    new[tuple(u)] = mass*w[i+1]
        assert len(new) == len(data)*(1+j*len(DIGITS[c]))
        data = new
        b *= 2**(LENGTH[c]+1)
        q *= m
    h = (q+1)//2
    f = [F(0)]*(h**j)
    seen = set()
    for v, mass in data.items():
        key = tuple(x % q for x in v)
        assert key not in seen
        seen.add(key)
        k = sum(min(x, q-x)*h**i for i, x in enumerate(key))
        assert f[k] in [0, mass]
        f[k] = mass
    return f, q


@lru_cache(None)
def cosine(q, bits):
    """Use B of order q in Z / Phi_q(B)Z. No primality test is needed."""
    h = (q+1)//2
    v = 1 << (bits*(q//3))
    m = v*v+v+1
    assert m % 3 != 0
    z = [pow(2, i*bits, m) for i in range(q)]
    assert (z[-1] << bits) % m == 1
    assert all(sum(z[(i*k) % q] for i in range(q)) % m == 0
               for k in range(1, q))
    row = [(z[i]+z[-i]) % m for i in range(q)]
    return m, [[row[(k*i) % q] for i in range(1, h)] for k in range(h)]


def square(a, q, j):
    """Cyclic convolution in j axes, with independent sign symmetry."""
    h = (q+1)//2
    assert len(a) == h**j
    if j == 1:
        return convolve(a+a[:0:-1])[:h]
    bound = q**j*max(a)**2
    bits = 1
    while bits*2*(q//3) < bound.bit_length():
        bits += 2
    m, transform = cosine(q, bits)
    assert m > bound

    def dct(b):
        for t in range(j):
            stride = h**t
            new = [0]*len(b)
            for start in range(0, len(b), stride*h):
                for i in range(start, start+stride):
                    chunk = b[i+stride:i+stride*h:stride]
                    for l, row in enumerate(transform):
                        v = b[i]+sum(c*u for c, u in zip(chunk, row))
                        new[i+l*stride] = v % m
            b = new
        return b

    raw = dct([t*t % m for t in dct(a)])
    inv = pow(q**j, -1, m)
    out = [v*inv % m for v in raw]
    assert max(out) <= bound
    return out


def mult(i, h, j):
    return 2**sum((i//h**k) % h != 0 for k in range(j))


@lru_cache(None)
def estimate(j, block):
    f, q = envelope(j, block)
    r = 1-PREFIX
    price, size = F(0), F(1)
    for z in PARAM[j-1]:
        u = F(z, 1000)
        t = 2*r/(1+u)
        assert 0 < t < 1
        top = max(f)
        price += size*log_up(top)
        a = [power_up(x/top, 1/t) for x in f]
        f = [F(y, PREC**2) for y in square(a, q, j)]
        r, size = u, size*t/2
    top = max(f)
    total = sum(mult(i, (q+1)//2, j)*power_up(x/top, 1/r)
                for i, x in enumerate(f))
    return price + size*(log_up(top)+r*log_up(F(total, PREC)))


def test_small():
    for q, j in [(3, 3), (9, 2), (27, 1)]:
        h = (q+1)//2
        a = [(i*i+5*i+7) % 13 for i in range(h**j)]
        b = square(a, q, j)
        def index(v):
            return sum(min(x, q-x)*h**i for i, x in enumerate(v))
        z = list(product(range(q), repeat=j))
        hist = defaultdict(int)
        for x, y in product(z, repeat=2):
            hist[tuple((i+k) % q for i, k in zip(x, y))] += a[index(x)]*a[index(y)]
        assert all(hist[x] == b[index(x)] for x in z)


def verify():
    test_small()
    assert 2**1584962 < 3**1000000 < 2**1584963
    for gamma in (F(1584962, 10**6), F(1584963, 10**6)):
        baseline = {c: PREFIX*log_up(F(A[c]))/2 for c in A}
        rate = ((2-gamma)*baseline['R']+(2*gamma-3)*baseline['T'])/gamma
        for j in range(1, DEPTH+1):
            weight = F(1, 2**min(j+1, DEPTH))
            for c in A:
                baseline[c] += weight*estimate(j, c)
            cost = sum(w*estimate(j, b) for b, w in groups(j, gamma))/gamma
            print("Axis", j, "grouped price", float(cost), flush=True)
            rate += weight*cost
        for c, cost in baseline.items():
            print(c, "ungrouped log price", float(cost))
            assert cost < -log_up(1/PRICES[c])
        print("Period exponent at", gamma, float(rate))
        assert rate < F(3797, 10000)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    verify()
