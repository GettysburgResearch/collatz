"""Finite exact checks for INTERVALS and PLATEAU. Python 3.10+."""
from collections import Counter
from fractions import Fraction
from itertools import product


def legal(bits):
    """Intercept, slope and trit address of a reverse bit word."""
    b = 0
    a = 1
    for e in bits:
        b = 2*b + a*e
        a *= 3**e
    d = 1 << len(bits)
    return Fraction(b, d), Fraction(a, d), b*pow(d, -1, a) % a


def strict(bits):
    q = 0
    for t, e in enumerate(bits, 1):
        q += e
        if 22*t <= 35*q:
            return False
    return True


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def decode(bits, z):
    b, a, _ = legal(bits)
    x = (z-b)/a
    assert x.denominator == 1 and x > 0
    u = int(x)
    for e in reversed(bits):
        assert u % 2 == e
        u = step(u)
    assert u == z


def test_strict():
    n = 0
    prev = Counter()
    for s in range(15):
        all_bits, last_odd = Counter(), Counter()
        for bits in product(range(2), repeat=s):
            if not strict(bits):
                continue
            b, a, z = legal(bits)
            k = sum(bits)
            assert b < 256
            all_bits[k, z] += a
            decode(bits, z + 3**k)
            if bits and bits[-1]:
                last_odd[k, z] += a
            n += 1
        if s > 0:
            for key in all_bits.keys() | prev.keys():
                assert last_odd[key] == all_bits[key] - prev[key]/2
        prev = all_bits
    return n


def test_insertions():
    checks = 0
    strict_tails = [t for t in product(range(2), repeat=6) if t[-1] and strict(t)]
    for bits in product(range(2), repeat=6):
        if not bits[-1]:
            continue
        beta, A, z = legal(bits)
        delta = A/3
        start = beta-delta
        assert 2*delta <= start+1
        # Every lift by the original trit period has a fixed final residue modulo 3.
        for lift in range(3):
            y = z+(1+lift)*3**sum(bits)
            u = (y-beta)/A
            assert u.denominator == 1
            for r in (1, 2, 11, 8192):
                length = delta/r
                d = 1
                while 4**d < 1024*r:
                    d += 1
                if (int(u)+d) % 3 == 0:
                    d += 1
                changed = bits[:-1] + (0,)*(2*d) + (1,)
                b, a, _ = legal(changed)
                u2 = (y-b)/a
                h = delta / 4**d
                assert u2 == 4**d*u + (4**d-1)//3
                assert u2.denominator == 1 and u2 % 3 != 0
                assert length/(16*1024) < h <= length/1024
                assert b == start+h and a == 3*h
                for tail in strict_tails:
                    beta_full, scale, addr = legal(changed + tail)
                    assert start < beta_full < start+length
                    assert scale == 3*h*legal(tail)[1]
                    # A compatible higher-trit target exists with the same first bits.
                    m = 3**sum(changed + tail)
                    assert (addr-z) % (3**sum(bits)) == 0
                    decode(changed + tail, addr + m)
                    checks += 1
    return checks


def test_loss():
    checks = 0
    for x in range(1, 2049):
        q = 0
        u = x
        product_odd = Fraction(1)
        for j in range(1, 81):
            if u % 2:
                q += 1
                product_odd *= Fraction(3*u, 3*u+1)
            u = step(u)
            assert product_odd == Fraction(3**q*x, (1 << j)*u)
            if j % 2 == 0 and 2*q == j and u % 2 and step(u) % 2:
                # Compare all later dates in a fixed test window with odd return dates.
                v = u
                diff = 0
                future = []
                odd_dates = []
                while len(odd_dates) < 8:
                    diff += 2*(v % 2)-1
                    v = step(v)
                    future.append(diff)
                    if v % 2:
                        odd_dates.append(diff)
                assert (min(future) > 0) == (min(odd_dates) > 0)
                checks += 1
    return checks


if __name__ == '__main__':
    print('Strict words including the empty word:', test_strict())
    print('Branch and strict tail pairs:', test_insertions())
    print('Balanced 11 prefix occurrences:', test_loss())
