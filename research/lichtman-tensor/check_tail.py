"""Exact shifted octave charges. Run python3 -B check_tail.py."""
from fractions import Fraction as F

import check_axes as axis
from check_projection import log_up


def extend():
    axis.A['U'] = 2
    axis.LENGTH['U'] = 2
    axis.DIGITS['U'] = (2, -2)
    axis.X['U'] = axis.X['T']
    axis.PRICES['U'] = F(169, 100)


def parts(j, gamma, h):
    t, r = 2*gamma-3, 2-gamma
    a = h-t
    b = r-2*t-a
    c = 3*t-r
    assert 0 <= a and 0 <= b and 0 <= c and a+b+c == t
    if j == 1:
        return [('UURT', a), ('URRT', b), ('URT', c)]
    if j == 2:
        return [('U', a+b), ('RRT', b), ('URT', a+c)]
    if j == 3:
        return [('RT', t), ('R', b), ('U', h)]
    return [('T', t), ('R', r-h), ('U', h)]


def prices(gamma, h):
    base = {c: axis.PREFIX*log_up(F(axis.A[c]))/2 for c in axis.A}
    counts = {'R': 2-gamma-h, 'T': 2*gamma-3, 'U': h}
    cost = sum(base[c]*w for c, w in counts.items())
    for j in range(1, axis.DEPTH+1):
        w = F(1, 2**min(j+1, axis.DEPTH))
        groups = parts(j, gamma, h)
        for c in axis.A:
            assert counts[c] == sum(b.count(c)*v for b, v in groups)
            base[c] += w*axis.estimate(j, c)
        cost += w*sum(v*axis.estimate(j, b) for b, v in groups)
    for c, value in base.items():
        assert value < -log_up(1/axis.PRICES[c])
    return cost


def verify():
    extend()
    axis.test_small()
    assert axis.DEPTH == 5
    assert sum(F(j, 2**min(j+1, 5)) for j in range(1, 6)) == F(31, 32)
    # alpha, zero-tail exponent, information penalty, tail lower bound
    for a, rate, k, eps in [(F(7, 2), F(33161, 10**5), 11, F(1, 12500)),
                            (F(879, 250), F(33323, 10**5), 16, F(1, 300000))]:
        upper, lower = [], []
        for gamma in [-log_up(F(1, 3)), log_up(F(3))]:
            for h in [-log_up(a/4), log_up(4/a)]:
                price = prices(gamma, h)
                overhead = h*(axis.PREFIX*log_up(1+F(1, 2**k))
                              + log_up(1+F(2, 2**k)))
                threshold = (gamma/3-price-overhead)/((axis.PREFIX+2)*k)
                assert price < gamma*rate
                assert eps < threshold
                upper.append(price/gamma)
                lower.append(threshold)
        print("height", a, "exponent", float(max(upper)),
              "tail", float(min(lower)))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    verify()
