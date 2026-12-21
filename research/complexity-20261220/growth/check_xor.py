"""Rational enclosures for XOR.md and a finite replay of the two-block map.

No floating arithmetic is used in a pass/fail comparison.
"""
from fractions import Fraction as F
from collections import defaultdict
from math import factorial


class I:
    """Positive or signed rational interval, rounded out to a common grid."""
    grid = 10**32

    def __init__(self, lo, hi=None):
        if hi is None:
            hi = lo
        self.lo = F(F(lo)*self.grid // 1, self.grid)
        self.hi = F(-(-F(hi)*self.grid // 1), self.grid)
        assert self.lo <= self.hi

    @staticmethod
    def ensure(a):
        return a if isinstance(a, I) else I(a)

    def __add__(self, x):
        x = I.ensure(x)
        return I(self.lo+x.lo, self.hi+x.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, x):
        return self + (-I.ensure(x))

    def __rsub__(self, x):
        return I.ensure(x) - self

    def __mul__(self, x):
        x = I.ensure(x)
        products = [a*b for a in (self.lo, self.hi) for b in (x.lo, x.hi)]
        return I(min(products), max(products))

    __rmul__ = __mul__

    def __truediv__(self, x):
        x = I.ensure(x)
        assert x.lo > 0
        return self * I(1/x.hi, 1/x.lo)

    def __rtruediv__(self, x):
        return I.ensure(x) / self


def exp_pos(x, N=35):
    x = I.ensure(x)
    assert 0 <= x.lo and x.hi <= 2
    def trunc(a):
        return sum(a**i/factorial(i) for i in range(N))
    # The tail begins at power N. Consecutive terms have ratio at most 2/(N+1).
    tail = x.hi**N / factorial(N) / (1-F(2, N+1))
    return I(trunc(x.lo), trunc(x.hi)+tail)


def ln(x, N=45):
    x = I.ensure(x)
    assert 1 <= x.lo <= x.hi <= 4
    def point(a):
        z = (a-1)/(a+1)
        y = z*z
        partial = F(0)
        for j in reversed(range(N)):
            partial = F(1, 2*j+1) + y*partial
        lower = 2*z*partial
        return lower, lower+2*z**(2*N+1)/((2*N+1)*(1-y))
    return I(point(x.lo)[0], point(x.hi)[1])


def bound_at(t, upper_limit, *, sharp):
    ln2 = ln(2)
    lam = ln(3)/ln2
    beta = 1/lam-F(1, 10**7)
    t = I(t)
    e = exp_pos(t)
    cosh = (e+1/e)/2
    r = (e-1/e)/(e+1/e)
    u = r/(1+r) if sharp else r
    for j in (0, 1):
        fj = (1-u)*ln(1+exp_pos((2*t+j*lam*u*ln2)/(1-u)))/ln2 - j*u
        value = fj+u*(1+F(1, 10**5))+(ln(cosh)-(6*beta-1)*t)/(2*ln2)
        assert value.hi < upper_limit
        print("sharp" if sharp else "basic", "part", j, "upper rounded up at 12 decimals",
              -(-value.hi*10**12//1), "/ 10^12")


def bound():
    bound_at(F(7, 40), F(93846, 100000), sharp=False)
    bound_at(F(36907, 200000), F(936463, 1000000), sharp=True)


def tape(x, l):
    q, c = 0, 0
    for j in range(l):
        odd = x & 1
        q += odd
        if odd:
            c = 3*c + (1 << j)
        x = (3*x+1)//2 if odd else x//2
    return q, c, x


def replay(L):
    # At these lengths comparison against rho or rho-10^-7 gives the same cutoff.
    def grade(k, n):
        return 3**k >= 1 << n
    width = 1 << (2*L)
    offsets = [1, 37*width+9]
    retained, total = 0, 0
    for start in offsets:
        values = defaultdict(set)
        for x in range(start, start+width):
            q1, c1, middle = tape(x, L)
            q2, c2, y = tape(middle, L)
            q3, _, _ = tape(y, L)
            m = 3**(q1+q2)
            a = pow(2, -2*L, m) * 3**q2 * c1 % m
            b = pow(2, -L, m) * c2 % m
            z, remainder = divmod(y-a-b, m)
            assert not remainder
            values[q1+q2].add(z)
            if grade(q1, L) and grade(q1+q2+q3, 3*L):
                r = y
                for j in range(L):
                    # The two lower prefixes and constant control the complement.
                    mask = (1 << j)-1
                    base = ((a & mask)+(b & mask)+m*z) % (2 << j)
                    predicted = (tape(base, j)[2] ^ (a >> j) ^ (b >> j)) & 1
                    assert predicted == r & 1
                    r = (3*r+1)//2 if r & 1 else r//2
                retained += 1
            total += 1
        assert max(map(len, values.values())) <= 5
    return total, retained


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("requires Python assertions")
    bound()
    pairs = [replay(j) for j in range(1, 9)]
    print("all starts, survivors checked", *(sum(c) for c in zip(*pairs)))
