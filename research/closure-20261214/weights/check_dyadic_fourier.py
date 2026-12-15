"""Exact checks for DYADIC. No asymptotic Fourier estimate is tested."""

from collections import Counter
from itertools import product


def centered(v, modulus):
    v %= modulus
    return v - modulus if 2*v > modulus else v


def check_high_valuation(horizon):
    # Synthetic phase in case C, with exact valuation 8H.
    v = 3**(8*horizon)
    modulus = 4
    while 2*v > modulus:
        modulus *= 4
    assert modulus < 8*v
    for grades in product(range(3), repeat=horizon):
        u = v
        m = 0
        for j, grade in enumerate(grades, 1):
            next_u = centered(4*u*pow(3, -grade, modulus), modulus)
            m += grade
            assert next_u
            raw = 4**j * v // 3**m
            shift, rem = divmod(raw - next_u, modulus)
            assert not rem and abs(shift) <= 4**j
            congr = 3**(6*horizon)
            lift = centered(-next_u * pow(modulus, -1, congr), congr)
            assert lift == shift
            assert (lift*modulus + next_u)*3**m == 4**j*v
            u = next_u


def test(n):
    modulus = 4**n
    words = {0: [(0, 0)], 1: [(1, 0), (0, 1)], 2: [(1, 1)]}
    counts = Counter()
    for grades in product(range(3), repeat=n):
        starts = {}
        for blocks in product(*(words[q] for q in grades)):
            x = 0
            for w, q in zip(reversed(blocks), reversed(grades)):
                d = 3**w[1]*w[0] + 2*w[1]
                x = (4*x - d) * pow(3, -q, modulus) % modulus
            counts[x] += 1
            starts[blocks] = x

        for v in range(1, modulus):
            if v % 4 == 0:
                continue
            u = centered(v, modulus)
            labels, pairings = [], []
            for q in grades:
                assert u
                phase = u * pow(3, -q, modulus) % modulus
                pairings.append(phase)
                t = centered(4*phase, modulus)
                a, rem = divmod(3**q*t - 4*u, modulus)
                assert rem == 0 and abs(a) <= 7
                labels.append(a)
                u = t
            assert not u and labels[-1]
            # The first jump yields the congruence of case B.
            t = next(i for i, a in enumerate(labels) if a)
            R = sum(grades[t:])
            V = sum(grades[:t])
            Z = sum(4**(n-1-i)*3**sum(grades[t:i])*labels[i]
                    for i in range(t, n))
            assert centered(v, modulus) % 3**V == 0
            assert (4**n*(centered(v, modulus)//3**V) +
                    modulus*Z) % 3**R == 0
            for q, a in zip(reversed(grades), reversed(labels)):
                u, rem = divmod(3**q*u - a*modulus, 4)
                assert rem == 0 and u
            assert u == centered(v, modulus)
            for blocks, x in starts.items():
                phase = sum((3**b*a + 2*b)*f
                            for (a, b), f in zip(blocks, pairings))
                assert (v*x + phase) % modulus == 0
    assert counts == Counter(range(modulus))
    print(f"checked block length {n}, modulus {modulus}")


if __name__ == "__main__":
    for horizon in range(1, 7):
        check_high_valuation(horizon)
    print("checked high-valuation decoding through H=6")
    for n in range(1, 5):
        test(n)

