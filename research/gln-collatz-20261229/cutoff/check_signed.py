"""Signed reconstruction at a six-step merger. All arithmetic exact."""
from fractions import Fraction


def shortcut(x):
    return (3*x+1)//2 if x % 2 else x//2


def itinerary(x):
    path = [x]
    for _ in range(6):
        x = shortcut(x)
        path.append(x)
    return path, sum(y % 2 for y in path[:-1])


def lift(prev):
    """alpha at depth l-1 to alpha at depth l, see Signed (S2)."""
    h = len(prev)
    n = 2*h
    mu = [None]*n
    for x, w in enumerate(prev):
        mu[2*x] = w
        mu[(6*x+1) % n] = -w
    alpha = [None]*n
    for first in (0, 1):
        x = first
        alpha[x] = Fraction(0)
        for _ in range(h-1):
            x = (9*x+2) % n
            assert alpha[x] is None
            alpha[x] = alpha[((x-2)*pow(9, -1, n)) % n] + mu[x]
        assert (9*x+2) % n == first and alpha[x]+mu[first] == 0
        offset = (prev[first]-alpha[first+h])/2
        for i in range(first, n, 2):
            alpha[i] += offset
    assert all(alpha[i]+alpha[i+h] == prev[i] for i in range(h))
    assert all(alpha[(9*i+2) % n]-alpha[i] == mu[(9*i+2) % n]
               for i in range(n))
    return alpha


def check():
    a = [Fraction(1), Fraction(-1)]
    for l in range(2, 7):
        a = lift(a)
        print(l, "alpha on class of 46 =", a[46 % len(a)])
    assert a[46] == Fraction(3, 4)
    left, ql = itinerary(46)
    right, qr = itinerary(9*46+2)
    print(left, ql)
    print(right, qr)
    assert left[-1] == right[-1] == 20 and ql == qr+2 == 3


if __name__ == "__main__":
    check()
