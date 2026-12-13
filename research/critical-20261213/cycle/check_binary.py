"""Finite four-copy bound. Run with Python and NumPy, assertions enabled."""
from itertools import product

import numpy as np

Q = 2000
M, L, LEVEL = 27, 18, 500000
assert Q**4 * LEVEL < 2**63
assert pow(2, L, M) == 1


def certify(a, rate):
    """P(gap=2)=a/Q. rate/10000 is the desired contraction."""
    j = np.arange(L**3, dtype=np.int64)
    exponents = [0, j // L**2, (j // L) % L, j % L]
    units = np.array([pow(2, k, M) for k in range(L)])
    terms = []
    for word in product((1, 2), repeat=4):
        weight = a**word.count(2) * (Q-a)**word.count(1)
        digit = sum(units[(exp-b) % L] for exp, b in zip(exponents, word))
        after = sum(((exponents[i]+word[0]-word[i]) % L)*L**(3-i)
                    for i in range(1, 4))
        # r' mod 9 determines the lift z mod 27 at this transition.
        lift = (digit[:, None]+3*pow(2, -word[0], M)*np.arange(9)) % M
        terms.append((weight, after, lift))
    assert sum(weight for weight, _, _ in terms) == Q**4

    def advance(v):
        assert 1 <= v.min() and v.max() <= LEVEL
        w = np.zeros((len(j), M), dtype=np.int64)
        for weight, after, lift in terms:
            # For fixed j, the 9 lifts in this summand are distinct.
            w[j[:, None], lift] += weight*v[after]
        return w.reshape(len(j), 3, 9).max(axis=1)

    v = np.full((len(j), 9), LEVEL, dtype=np.int64)
    assert Q**4 % 10000 == 0
    target = (Q**4 // 10000)*rate
    for iteration in range(300):
        w = advance(v)
        if (w <= target*v).all() and 4*v.min() >= v.max():
            print(a, rate, iteration, int(v.min()), int(v.max()))
            return
        v = w // ((int(w.max())+LEVEL-1)//LEVEL)
    raise AssertionError("no certificate")


def rate_checks():
    # 1.58496 < log2 3 < 1.58497
    assert 2**158496 < 3**100000 < 2**158497
    for a, rate in [(1111, 3404), (1196, 3425)]:
        # 4h + log2(rate/10000) < 2.37255,
        # h = -(gamma-1)log2(a/Q) -(2-gamma)log2(1-a/Q).
        # h decreases in gamma since a>Q/2.
        assert rate**100000 * Q**400000 < (
            2**237255 * 10000**100000 *
            a**(4*58496) * (Q-a)**(4*41504))
        certify(a, rate)
    assert (1196*889)**4 > 2*(804*1111)**4
    assert 2*804 > 1196 > 1111 > 1000
    assert 237263 * 1000 < 499*3*158496


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    rate_checks()
