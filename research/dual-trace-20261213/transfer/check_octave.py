"""Bounded tests and exact unweighting of one positive integer octave."""
from math import comb, log2, sqrt


def check(cond):
    if not cond:
        raise ArithmeticError('one-octave check failed')


def clock(x, targets, h):
    q = 0
    while x not in targets and q <= h:
        q += x & 1
        x = (3*x+1)//2 if x & 1 else x//2
    return q


def visit(x, targets, h):
    # Independent odd-to-odd calculation: test before taking the next gap.
    for q in range(h+1):
        x //= x & -x
        if x in targets:
            return q
        x = 3*x+1
    return h+1


def entry(a, b, h):
    return int(a == h < b) - int(b == h < a)


def shell(k, targets):
    mu = 1 - log2(3)/2
    counts = [round(k/(2*mu)+a*sqrt(k)) for a in (0, 2)]
    hmax = max(counts)
    hits = [None] + [clock(x, targets, hmax) for x in range(1, 2**(k+2))]
    for x in range(2**k, 2**(k+2)):
        check(hits[x] == visit(x, targets, hmax))
    for h in counts:
        pos = neg = cell = 0
        for x in range(2**k, 2**(k+1)):
            v = entry(hits[x], hits[2*x+1], h)
            pos += v > 0
            neg += v < 0
            # Six equal subcells in the unweighted variable 2^t.
            cell += sum(entry(hits[x], hits[2*x+(i//3)], h) for i in range(6))
        check(cell == 3*(pos-neg))
        print(f'targets={sorted(targets)}, K={k}, h={h}, '
              f'positive={pos}, negative={neg}, signed={pos-neg}')


def test_heat():
    def g(n, q):
        return (9*n+2*q*q+5)**3 % 23 - 10

    def defect(n, q):
        return 2*g(n, q) - g(n+1, q) - g(n+1, q+1)

    def level(n, f):
        return sum(comb(n, q)*f(n, q) for q in range(n+1))

    err = 0
    for n in range(101):
        check(2**n*g(0, 0) == err + level(n, g))
        err = 2*err + level(n, defect)


if __name__ == '__main__':
    test_heat()
    for targets in [{1}, {7}]:
        for k in (8, 12, 15):
            shell(k, targets)
