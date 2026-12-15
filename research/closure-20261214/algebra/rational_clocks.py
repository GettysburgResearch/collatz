"""Finite checks for RATIONAL_CLOCKS. Python 3.11+."""

from fractions import Fraction as F


def mod3(x):
    return x.numerator * pow(x.denominator, -1, 3) % 3


def step(b, d):
    return (3*b+d)//2 if b % 2 else b//2


def extend(paths):
    for u, q, t, h in paths:
        yield 2*u, q, t+1, h
        if mod3(u) == 2:
            yield (2*u-1)/3, q+1, t+1, max(h, 2*q+1-t)


def clocks(y, L=12):

    u = [F(1)] * (L+1)
    v = [F(1)] * (L+1)
    w = [F(1)] * (9*L//22+1)
    paths = [(y, 0, 0, 0)]
    # 2L bits suffice for any word improving the empty multiplier.
    for _ in range(2*L):
        new = []
        for x, q, t, h in extend(paths):
            if q > L:
                continue
            a = F(3**q, 2**t)
            if t <= L:
                u[t] = max(u[t], a)
            v[q] = max(v[q], a)
            if h+1 < len(w):
                w[h+1] = max(w[h+1], a)
            new.append((x, q, t, h))
        paths = new
    for row in (u, v, w):
        for i in range(1, len(row)):
            row[i] = max(row[i], row[i-1])
    return u, v, w


def replay():
    L = 10
    for d in (1, 5, 7, 11):
        for r in range(4):
            for a in (-19, -5, 1, 13):
                y = F(a, 2**r*d)
                target = a * pow(2**r*d, -1, 3**L) % (3**L)
                assert clocks(y, L) == clocks(F(target), L)
                paths = [(y, 0, 0, 0)]
                for _ in range(r):
                    paths = list(extend(paths))
                for x, *_ in paths:
                    b = x*d
                    assert b.denominator == 1
                    assert d+abs(b) <= d*2**r+abs(a)
                    for z, *_ in extend([(x, 0, 0, 0)]):
                        assert step(z*d, d) == b
    print("three maxima on 64 cylinders")


def phases(b, d, r, P):
    x, q = b, 0
    for _ in range(P):
        q += x % 2
        x = step(x, d)
    assert x == b and 3**q > 2**P
    # For these examples, if an alternate initial branch exists it
    # is either at -2 or crosses from negative to positive.
    y = F(b, d*2**r)
    row = [0]
    paths = [(y, 0, 0, 0)]
    for _ in range(37):
        paths = list(extend(paths))
        row.append(max(t[1] for t in paths))
    assert all(row[i+P] == row[i]+q for i in range(16, len(row)-P))
    print("phase replay", y, q, P, row[16:16+P])


if __name__ == "__main__":
    replay()
    for args in ((-1, 1, 0, 1), (-5, 1, 0, 3), (-5, 1, 1, 3),
                 (-19, 11, 0, 4), (-19, 11, 1, 4)):
        phases(*args)

