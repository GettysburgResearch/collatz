"""Finite identity checks for PURE.md. No asymptotic claim is tested."""
from fractions import Fraction as F
from itertools import product


def trit_part(z):
    den = z.denominator
    factor = 1
    while den % 3 == 0:
        den //= 3
        factor *= 3
    return F((z.numerator * pow(den, -1, factor)) % factor, factor)


def floor(x):
    return x.numerator // x.denominator


def reduce_phase(a, u):
    z = trit_part(u)
    shift = z + floor(a-z+F(1, 2))
    return a-shift, u-shift, shift


def mod_one(x):
    return x-floor(x)


def path(start, counts, trit_center=None, real_center=None):
    a0, u0 = start
    assert trit_part(u0) == 0
    a, u = a0, u0
    R = 0
    if trit_center is not None:
        T = -trit_center
    if real_center is not None:
        m, b = real_center
        I = m
    for i, r in enumerate(counts):
        aa, uu, shift = reduce_phase(4*a/3**r, 4*u/3**r)
        d = -3**r*shift
        assert d.denominator == 1 and abs(d) <= 7
        assert 3**r*aa == 4*a+d and 3**r*uu == 4*u+d
        if trit_center is not None:
            TT = 4**(i+1)*(a0-trit_center)/3**(R+r)-aa
            assert TT.denominator == 1 and 3**r*TT == 4*T-d
            T = TT
        if real_center is not None:
            II = 3**(b+R+r)*aa-4**(i+1)*(3**b*a0-m)
            assert II.denominator == 1 and II == 4*I+3**(b+R)*d
            assert trit_part((II-4**(i+1)*(m-3**b*u0))/3**(b+R+r)) == 0
            I = II
        a, u, R = aa, uu, R+r
        yield d


def test_centers():
    calls = 0
    for n in range(1, 7):
        for counts in product(range(3), repeat=n):
            for m in range(-2, 3):
                x = (F(15, 32), F(m)+F(3**(2*n), 256))
                ds = list(path(x, counts, trit_center=m))
                assert len(ds) == n
                x = (F(m, 9)+F(1, 2**(2*n+2)), F(5, 11))
                ds = list(path(x, counts, real_center=(m, 2)))
                assert len(ds) == n
                calls += 2
    print('Center paths', calls)


def test_reversal():
    calls = 0
    for n in range(1, 7):
        for counts in product(range(3), repeat=n):
            for k in (-3, 0, 4):
                z = [F(5, 8)*F(3)**k]
                for r in counts:
                    z.append(z[-1]*3**r/4)
                a, u, _ = reduce_phase(z[-1], z[-1])
                for r, v in zip(reversed(counts), reversed(z[:-1])):
                    if r == 1:
                        direct = -v/4 + trit_part(v/4)
                        rev = -a/3 + trit_part(u/3)
                        assert mod_one(direct-rev) == 0
                        calls += 1
                    a, u, _ = reduce_phase(4*a/3**r, 4*u/3**r)
                    assert (a, u) == reduce_phase(v, v)[:2]
    print('Mixed pair phase identities', calls)


if __name__ == '__main__':
    test_centers()
    test_reversal()
