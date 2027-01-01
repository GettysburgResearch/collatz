"""Bounded exact tests for Window. No estimates at infinity are tested."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb


def vector_paths():
    # Two possible signs per mixing angle. Each matrix is an exact isometry.
    number = 0
    for choices in product((1, 2, 3), repeat=5):
        state = [[F(1)], [F(0)]]
        total = 0
        for i, mask in enumerate(choices):
            c, s = (F(3, 5), F(4, 5)) if i % 2 else (F(5, 13), F(12, 13))
            u, v = state
            state = [[c*a-s*b for a, b in zip(u, v)],
                     [s*a+c*b for a, b in zip(u, v)]]
            for j in (0, 1):
                if mask & (1 << j):
                    total += sum(state[j])**2
                    state[j].insert(0, F(0))
                else:
                    state[j].append(F(0))
        assert sum(sum(v)**2 for v in state) == 1
        assert sum(sum(j*a for j, a in enumerate(v))*sum(v) for v in state) == total
        for v in state:
            if any(v):
                order = next(j for j, a in enumerate(v) if a)
                assert total >= order*sum(v)**2
                number += 1
    return number


def bins():
    number = 0
    for coeff in product((-1, 0, 1), repeat=6):
        for b in range(1, 8):
            s = 0
            for offset in range(b):
                mass = Counter()
                for i, v in enumerate(coeff):
                    mass[(i+offset)//b] += v
                s += sum(x*x for x in mass.values())
            assert s == sum(x*y*max(0, b-abs(i-j))
                            for i, x in enumerate(coeff)
                            for j, y in enumerate(coeff))
            number += 1
    return number


def paths():
    cases = 0
    for t in range(1, 8):
        for seq in product(tuple(product((0, 1), repeat=2)), repeat=t):
            k = 0
            jumps = []
            for j, (e, b) in enumerate(seq):
                h = 1 << j
                rep = (3**e*k + b*h + h) % (2*h)-h
                jumps.append((rep-3**e*k)//h)
                k = rep
            assert k == sum((1 << j)*3**sum(a for a, _ in seq[j+1:])*v
                            for j, v in enumerate(jumps))
            cases += 1
    return cases


def gap_laws():
    # Full-period populations truncated at exactly t free bits.
    checks = 0
    for m, h, t in product((1, 2, 3), (1, 2, 3), (4, 6, 8)):
        modulus = 3**(h+m)
        laws = []
        for r in range(3**m):
            dist = Counter()
            for x in range(1, 2*3**m*(1 << t), 2):
                if x % 3**m != r:
                    continue
                y, s = x, 0
                for _ in range(h):
                    y = 3*y+1
                    while not y % 2:
                        y //= 2
                        s += 1
                if s <= t:
                    dist[s, y % modulus] += 1
            assert sum(dist.values()) == sum(comb(t, i) for i in range(h, t+1))
            laws.append(dist)
        for r, dist in enumerate(laws):
            assert dist == Counter({(s, (z+3**h*pow(2, -s, modulus)*r) % modulus): count
                                    for (s, z), count in laws[0].items()})
            checks += 1
    return checks


if __name__ == "__main__":
    print("radial derivative tests:", vector_paths())
    print("offset bin identities:", bins())
    print("unrolled frequency paths:", paths())
    print("translated gap laws:", gap_laws())
