"""Exact integer checks for CLIQUES.md. Python 3.10+, assertions enabled."""
from fractions import Fraction as F

from check_period import HI, LO, apply, log_up, return_words
from check_projected import SCALE, classes, direct, power_up, transfer

K = 5
LIMIT = 10
EXP = {"T": F(4, 5), "R": F(7, 6)}


def moments():
    states = classes(1, K, LIMIT)
    wt = {c: [power_up(2, EXP[c]), SCALE] for c in "RT"}
    print("States", len(states), "weights over", SCALE, wt)
    ops = {c: transfer(c, 1, K, LIMIT, states, wt[c]) for c in "RT"}
    initial = [1] * len(states)
    for word in ("R", "T", "RR", "RT", "TR"):
        assert apply(initial, word, ops)[0] == direct(word, 1, K, wt)
    words = return_words()
    test = apply(initial, words[1], ops)
    assert test[0] > 0
    result = []
    for word in words:
        y = apply(test, word, ops)
        ratio = max(F(b, a) for a, b in zip(test, y) if a)
        assert all(b <= ratio * a for a, b in zip(test, y))
        result.append(log_up(ratio / SCALE**(2 * K * len(word))))
    print("Return log bounds", result)
    return result


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    delta = F(5223, 10000)
    eta = F(7695, 10000)
    radius = F(247, 1000)
    e = moments()
    for g in (LO, HI):
        prefix = (2-g)*HI + 2*g - 3
        c = (2-g)*EXP["R"]/3 + (2*g-3)*EXP["T"]/2
        m = (2-g)*EXP["R"]*F(2, 3) + (2*g-3)*EXP["T"]/2
        moment = (65-41*g)*e[0] + (12*g-19)*e[1]
        cost = (moment-2*K*c)/(K+1)
        print("Endpoint", g, "signed", float(cost/g), "radius", float(m/g))
        assert prefix < g*delta and cost < g*eta and m < g*radius
    assert eta*delta/(eta+delta) < F(3112, 10000)
    # Fewer than one in a thousand nonzero signed bits.
    assert 2*1000**1000 < 3**8 * 999**999
    tau, lam = F(5, 1000), F(589, 1000)
    a, r = F(3282, 10000), F(2, 100)
    c, b = F(18, 100000), F(155, 10000)
    p, j = F(145, 10000), 28
    rho, beta = 1 - lam - tau, a - lam*delta
    height = eta + 2*K*radius/((K+1)*(j-1))
    savings = min(beta - tau - F(8, 1000), a + beta - rho*height - tau - r)
    print("Prefix cell", beta, "rare pair saving", savings,
          "clique loss", (j-1)*c, "partner bound", beta - (j-2)*c)
    assert a + tau < F(33325, 100000)
    assert savings > F(5, 1000) > (j-1)*c
    assert beta - (j-2)*c > b > 79*c
    assert r > p + 2*c + tau


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
