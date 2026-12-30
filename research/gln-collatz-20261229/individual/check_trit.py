"""Exact checks of OneTrit (8),(10),(11). Python 3.10+, no packages."""
from fractions import Fraction as Q
from itertools import combinations

c = Q(21, 64)


def gap(x):
    t = 3*x+1
    return (t & -t).bit_length()-1


def phi(x):
    return (5, 2, -7)[x % 3]


def w(x):
    return Q(1, x) - 1/(x+c)


def words(n):
    for s in range(n, 7*n//4+1):
        for cuts in combinations(range(1, s), n-1):
            b = sum(3**i << (s-j) for i, j in enumerate(cuts+(s,)))
            yield s, b, s-(cuts or (0,))[-1]


def term(n, s, b, mult):
    m = 3**n
    y = (b*pow(2, -s, m)) % m
    if y % 2 == 0:
        y += m
    diff = (y << s)-b
    x, rem = divmod(diff, m)
    assert x > 0 and x % 2 and not rem
    return Q(mult*phi(x)*m, diff)


def inverse(n):
    p = u = 0
    for s, b, last in words(n):
        u += term(n, s, b, 1-64*(last > 6))
        for a in range(1, n+7):
            p += term(n+1, s+a, (b << a) + 3**n,
                      int(a <= n)-64*int(a > 6))
    return p, u


def forward(n):
    # Traverse all possible starts z for the n-letter suffix.
    # In (10), Sx=z and 2^s y / 3^n < 6*2^cap.
    t = 7*n//4
    p = u = 0
    for z in range(1, 6 << t, 2):
        s, y = 0, z
        for _ in range(n):
            a = gap(y)
            s += a
            if s > t:
                break
            y = (3*y+1) >> a
        if s > t:
            continue
        if y < 2*3**n:
            u += phi(z)*(w(z)+(1/(z+c) if s > t-6 else 0))
        if y < 2*3**(n+1):
            for a in range(1, n+1):
                x, rem = divmod((z << a)-1, 3)
                if not rem:
                    p += phi(x)*w(x)
    return p, u


if __name__ == "__main__":
    for x in range(1, 10001, 2):
        a = gap(x)
        assert (a > 6) == (x % 128 == 85)
        y = (3*x+1) >> a
        assert 5*(w(x)-Q(3, 2**a)**2*w(y)) >= Q(1, 4*x**3)
        assert w(x) == Q(1, x)-Q(64, 64*x+21)
        assert phi(64*x+21) == phi(x)
    print("n, signed paired, signed one-clock (decimal display)")
    for n in range(1, 8):
        pair = inverse(n)
        assert pair == forward(n)
        print(n, *map(float, pair))
