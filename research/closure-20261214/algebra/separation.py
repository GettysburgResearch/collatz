"""Exact universal harmonic bound, plus finite checks for SEPARATION.md."""
from fractions import Fraction as Q
from itertools import accumulate


def harmonic(a, b):
    return sum(Q(1, i) for i in range(a, b))


def coefficients(last):
    f = [1]*(last+1)
    total = f.copy()
    cap = 2
    for j in range(1, last+1):
        f = [min(x, cap) for x in accumulate([0]+f[:-1])]
        total = [x+y for x, y in zip(total, f)]
        cap *= 3
    return total


def constants(a, b):
    main = (2*harmonic(a, b)+harmonic(b//3, b))/3
    rest = 3*(harmonic(a, b+1)/a+Q(1, b))+harmonic(a, b)/3
    return main, rest


def prove():
    a, b, h0, step, end = 4, 1024, 69, 8, 1205
    assert h0+2 == 71 and a*2**step == b and (end-h0) % step == 0
    total = coefficients(end-1)
    main, rest = constants(a, b)
    ratio = Q(99, 100)
    assert 3**3 < 2**5*ratio**5 and 3**5 < 2**8*ratio**5
    value = main*(sum(Q(total[h], 2**h) for h in range(h0, end, step))
                  + 2*ratio**end/(1-ratio**step))
    value += rest*Q(3, 4)**h0/(1-Q(3, 4)**step)
    assert value < Q(107, 100)
    print("Universal reciprocal sum is below", (value*10**6 // 1 + 1), "/ 1000000")
    assert (value + Q(1, 2**71))/4 < Q(27, 100) < Q(2, 7)
    # log(4/3) > 2/7 by log z >= 2(z-1)/(z+1), z >= 1.


def check_small():
    for a, b in [(1, 3), (2, 6), (4, 15)]:
        main, rest = constants(a, b)
        n = coefficients(11)
        for h in range(1, 12):
            best = {}
            for x in range(a*2**h, b*2**h):
                y = x
                for _ in range(h):
                    y = (3*y+1)//2 if y % 2 else y//2
                best.setdefault(y, x)
            assert sum(Q(1, x) for x in best.values()) <= (
                main*n[h]/2**h + rest*Q(3, 4)**h)
    print("Checked all finite maximal injective samples at 33 small cutoffs")


if __name__ == "__main__":
    prove()
    check_small()
