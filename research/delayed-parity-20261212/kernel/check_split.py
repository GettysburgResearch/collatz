"""Finite exact mesh and smoothing controls, plus numerical Fourier identities."""
from cmath import exp
from collections import Counter
from fractions import Fraction
from math import pi


def check(ok):
    if not ok:
        raise AssertionError("divisor projection control failed")


def orbit(x, n):
    q = 0
    for _ in range(n):
        e = x.numerator % 2
        q += e
        x = (3**e*x + e) / 2
    return q, 2*(x.numerator % 2) - 1


def mesh():
    count = 0
    for n in range(1, 8):
        period = 2**(n+1)
        for k in range(1, 5):
            d = 3**k
            r = pow(d, -1, period)
            for a, width in ((0, 7), (31, 4), (67, 2)):
                lhs = Counter((x + j*period//d) % period
                              for x in range(a+1, a+1+width) for j in range(d))
                rhs = Counter((z*r) % period
                              for z in range(d*a+1, d*(a+width)+1))
                check(lhs == rhs)
                for z in range(d*a+1, d*(a+width)+1):
                    check(orbit(Fraction(z, d), n) == orbit(Fraction(z*r % period), n))
                    count += 1
    return count


def branches():
    cases = 0
    for denom in (3, 9, 27):
        for j in range(35):
            for l in range(1, 22):
                a, b = Fraction(j, 8), Fraction(j+l, 8)
                def nums(left, right, d):
                    return range(int(left*d)+1, int(right*d)+1)
                for bit in (0, 1):
                    images = [(z + bit*(denom//3))//2 for z in nums(a, b, denom)
                              if z % 2 == bit]
                    expected = list(nums((3**bit*a+bit)/2, (3**bit*b+bit)/2,
                                         denom//3**bit))
                    check(images == expected)
                    cases += 1
    return cases


def smooth():
    cases = 0
    for period in (16, 32, 64, 128):
        for m in range(1, period//8+1):
            # Squared triangular kernel equals the fourth power of the sum.
            terms = Counter((a-b) % period for a in range(m) for b in range(m))
            weights = Counter()
            for h, w in terms.items():
                for j, v in terms.items():
                    weights[(h+j) % period] += w*v
            for h in range(period):
                check(0 <= weights[h] <= weights[0])
                check(min(h, period-h) < 2*m or weights[h] == 0)
                cases += 1
    return cases


def interpolate():
    # Floating point checks of the divisor filter and the two boundary evaluations.
    tests = 0
    for n in range(1, 7):
        period = 2**(n+1)
        def char(h, x):
            return exp(2j*pi*h*x/period)
        hs = range(-period//2, period//2)
        values = [orbit(Fraction(x), n) for x in range(period)]
        seq = [(-1)**q*s for q, s in values]
        hats = {h: sum(f*char(h, -x) for x, f in enumerate(seq))/period for h in hs}
        for a, width in ((0, 3), (5, 9)):
            kern = {h: sum(char(h, x) for x in range(a+1, a+width+1)) for h in hs}
            for d in (3, 9, 27):
                val = 0j
                for j in range(d):
                    v = j*period//d
                    u = j*period/d - v
                    direct = sum(hats[h]*kern[h]*char(h, v+u) for h in hs)
                    rounded = sum(seq[(x+v) % period] for x in range(a+1, a+width+1))
                    def multiplier(h):
                        return u if h == 0 else (char(h, u)-1)/(char(h, 1)-1)
                    delta = sum(hats[h]*multiplier(h) *
                                (char(h, a+width+1+v)-char(h, a+1+v)) for h in hs)
                    check(abs(direct-rounded-delta) < 1e-9)
                    tests += 1
                    val += direct
                reduced = sum(hats[h]*kern[h] for h in hs if h % d == 0)
                check(abs(val/d-reduced) < 1e-9)
                tests += 1
    return tests


if __name__ == "__main__":
    print(dict(mesh=mesh(), branches=branches(), smooth=smooth(), fourier_float=interpolate()))
