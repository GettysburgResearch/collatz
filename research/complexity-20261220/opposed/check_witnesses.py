"""Exact finite checks for WITNESSES.md and IMAGES.md. Python 3 standard library."""
from fractions import Fraction as F
from itertools import product
from math import comb


def constants():
    # 1.58496 < gamma < 1.58497, a* < 1.64185.
    assert (1 << 158496) < 3**100000 < (1 << 158497)
    assert 164185**164185 > 3**100000 * 100000**100000 * 64185**64185
    lo, hi = F(158496, 100000), F(158497, 100000)
    beta = F(569, 10000)
    assert F(164185, 100000) - lo < beta
    a, b = F(498, 1000), F(502, 1000)
    delta = F(4, 1000)
    assert (1 - delta) * (1 / (hi - 1) + a / (1 - lo * a)) > 4
    assert (1 - delta) * (1 / beta - b / (1 - hi * b)) > 15
    d = 1 - hi * b
    assert d > F(1, 5)
    assert 2 * F(2, 1000)**2 * delta * d > F(5, 10**9)
    assert F(922, 1000) < 1 - 490000 * lo / 10**7 < F(923, 1000)
    print("clock, power-saving and image split comparisons checked")


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def records():
    # D_i = i - gamma q_i. Use 2^D_i for exact comparisons.
    total = 0
    counts = {}
    for y in range(1, 4097):
        z, q = y, 0
        intercept = 0
        largest = 0
        for r in range(25):
            drop = F(1 << r, 3**q)
            assert drop * z - intercept == y
            if drop > largest:
                largest = drop
                assert intercept <= drop * r / 3
                key = (z, r, q)
                counts[key] = counts.get(key, 0) + 1
                assert counts[key] <= (r + 1) * drop
                total += 1
            if z % 2:
                q += 1
                intercept += drop / 3
            z = step(z)
    print("record visits checked:", total)


def finite_images():
    for n in range(1, 13):
        states = [(x, 0) for x in range(1, (1 << n) + 1)]
        r = p = 1 << n
        for t in range(10 * n + 1):
            earlier = {}
            for z, q in states:
                earlier.setdefault(q, set()).add(z)
            r0 = len({z for z, _ in states})
            p0 = sum(map(len, earlier.values()))
            assert r0 <= r and p0 <= p and r0 <= p0 <= (t + 1) * r0
            r, p = r0, p0
            if t <= n:
                for q, ys in earlier.items():
                    assert len(ys) <= (1 << (n-t)) * comb(t, q)
                    assert max(ys) <= (1 << (n-t)) * 3**q + F(3, 2)**q
            states = [(step(z), q + z % 2) for z, q in states]
    print("image monotonicity and grade bounds checked through 12 bits")


def levels():
    # Finite middle part of a staircase. For each tested l include
    # all later phases up to the final height cutoff, even if the
    # minimizing sequence has not been specified that far.
    total = 0
    for gaps in product(range(1, 5), repeat=5):
        floors = [0]
        for gap in gaps:
            floors.append(floors[-1] - gap)
        levels = range(floors[-1], 1)
        cutoff = 1 << 5
        marked = set()
        for i in range(30):
            minimum = floors[i] if i < len(floors) else floors[-1] - (i - 5)
            for level in levels:
                if level >= minimum and 3**i <= cutoff << (-level):
                    marked.add((level, i))
        assert 3**30 > cutoff << (-floors[-1])
        unmarked = {l for l, _ in marked}
        assert len(marked) == sum(
            len({l for l, i in marked if 3**(i+k) <= cutoff << (-l)})
            for k in range(30)
        )
        assert unmarked == {l for l in levels
                            if 3**next(i for i, v in enumerate(floors) if v <= l)
                            <= cutoff << (-l)}
        total += 1
    print("staircase level identities checked:", total)


if __name__ == "__main__":
    assert __debug__
    constants()
    records()
    finite_images()
    levels()
