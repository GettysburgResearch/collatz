"""Exact checks of the five fixed-center certificates in Weights.md."""

from fractions import Fraction as F


def require(condition):
    if not condition:
        raise ArithmeticError('weight certificate failed')


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def order(x):
    require(x != 0)
    h = 0
    while x % 3 == 0:
        x //= 3
        h += 1
    return h


def moving(x):
    h = order(2 * x + 1)
    entries = []
    for a in range(max(2, h) + 1):
        g = 3**a - 2**(a + 1)
        c = 3**a - 2**a
        entries.append(F(g**2, 3**order(g * x + c)))
    return min(entries)


def certificate(t, H, k=0):
    require(order(2 * t + 1) == H)
    y = t
    for _ in range(5000):
        y = step(y)
        require(y != t)
        if y == 1:
            break
    require(y == 1)
    if k:
        require(H == 2 and t == 3**(2 * k + 1) - 5)
        cutoff = 8 * 3**(2 * k + 1) + 5
        r = F(8, 9)**k
        require(moving(t) == F(1, 3**(2 * k + 1)))
    else:
        require((t, H) in ((148, 3), (40, 4)))
        cutoff = 20000 if H == 3 else 100
        r = F(2**(H + 1), 3**H)
        require(moving(t) == F(1, 9))
    count = 0
    for x in range(2, cutoff + 1):
        if x == t:
            continue
        y = x
        p = L = 0
        while y not in (1, t):
            require(L < 5000)
            L += 1
            p += y % 2
            y = step(y)
        if y != t:
            continue
        count += 1
        s = F(2**L, 3**p)
        P = s**2 * F(3**H, 3**order(2 * x + 1))
        R = s**2 * moving(x) / moving(t)
        require(s >= r)
        if H == 3:
            require(P > 1 and R > 1)
        elif H == 4:
            require(P > F(4, 3))
        else:
            require(R > 1 and (P > 1 or R >= F(64, 9)))
    print('Center', t, 'cutoff', cutoff, 'proper ancestors checked', count)


if __name__ == '__main__':
    certificate(148, 3)
    certificate(40, 4)
    for k in range(1, 4):
        certificate(3**(2 * k + 1) - 5, 2, k)
