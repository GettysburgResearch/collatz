"""Integer checks for the signed entropy and graph margins in GRAPH.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

from check_period import CLOCKS, DIGITS, HI, LO, apply, log_up, return_words


def operator(c):
    b, m = CLOCKS[c]
    # The multiplicity of the zero carry equals the size of the alphabet.
    a = 2 if c == "T" else 3
    digit = (0,) * a + DIGITS[c]
    hist = Counter(map(sum, product(digit, repeat=4)))
    assert sum(hist.values()) == a**8
    rows = []
    for v in range(13):
        row = Counter()
        for d, mass in hist.items():
            u, r = divmod(b*v+d, m)
            if r == 0:
                row[abs(u) if abs(u) <= 12 else 0] += mass
        rows.append(list(row.items()))
    return rows


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    op = {c: operator(c) for c in "RT"}
    words = return_words()
    test = apply([1]*13, words[-1], op)
    assert test[0] > 0
    e = []
    for w in words:
        result = apply(test, w, op)
        ratio = max(F(b, a) for a, b in zip(test, result) if a)
        assert all(b <= ratio*a for a, b in zip(test, result))
        e.append(log_up(ratio))
    print("Fourth moment log bounds", e)
    delta = F(5223, 10000)
    eta = F(8057, 10000)
    for g in (LO, HI):
        prefix = (2-g)*HI + 2*g - 3
        moment = (65-41*g)*e[0] + (12*g-19)*e[1]
        equality = (2-g)*LO/3 + (2*g-3)/2
        entropy = (moment-4*equality)/3
        print("Endpoint", g, "prefix", float(prefix/g), "signed", float(entropy/g))
        assert prefix < g*delta and entropy < g*eta
    assert eta*delta/(eta+delta) < F(3169, 10000)
    # The cost of fewer than one in a thousand disagreements.
    assert 2*1000**1000 < 3**8 * 999**999
    tau = F(5, 1000)
    lam = F(3, 5)
    a = F(3282, 10000)
    beta = a - lam*delta
    rho = 1 - tau - lam
    r = a + beta - rho*eta - tau
    print("Partner and fibre exponents", beta, r, "after disjoint selection", r-tau)
    assert beta > F(148, 10000) and beta > tau + F(8, 1000)
    assert r > F(196, 10000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
