"""Exact finite checks for TERNARY_TRACE.md and TRIT_SPECTRUM.md.

This tests algebra and the infinite gap sums at bounded trit depth. It
does not test asymptotics, dimensions, or the analytic source theorem.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


def data(w):
    """Compose from outermost bit inward, tracking every prefix."""
    scores = [0]
    scales = [F(1)]
    j = b = 0
    for i, bit in enumerate(w, 1):
        b = 2*b + (3**j)*bit
        j += bit
        scores.append(22*i - 35*j)
        scales.append(F(3**j, 2**i))
    return j, b, scores, scales


def finite_geometry(max_t):
    words = blocks = 0
    for t in range(max_t + 1):
        offsets = set()
        fibre = defaultdict(list)
        rotated = defaultdict(int)
        totals = defaultdict(int)
        for w in product((0, 1), repeat=t):
            words += 1
            d, b, s, scales = data(w)
            assert (d, b) not in offsets
            offsets.add((d, b))
            residue = b * pow(2**t, -1, 3**d) % (3**d)
            y = residue + 3**d
            x = y
            for bit in w:
                if bit:
                    assert x % 3 == 2
                    x = (2*x - 1)//3
                else:
                    x *= 2
            assert x > 0 and x*3**d + b == 2**t*y
            for bit in reversed(w):
                assert x % 2 == bit
                x = (3*x+1)//2 if bit else x//2
            assert x == y
            cuts = [i for i, v in enumerate(s) if
                    min(s[:i+1]) == v and all(u > v for u in s[i+1:])]
            assert cuts == [max(i for i, v in enumerate(s) if v == min(s))]
            k = cuts[0]
            d1, b1, _, _ = data(w[:k])
            d2, b2, _, _ = data(w[k:])
            assert d == d1+d2 and b == b1*2**(t-k)+3**d1*b2
            if scales[-1] > 1:
                totals[d] += 1
                if max(scales) <= scales[-1]:
                    assert w[-1] == 1 and 2*b <= d*3**d
                    fibre[d, residue].append(b)
                    rotated[d] += 1
                    blocks += 1
        for d, n in totals.items():
            assert t*rotated[d] >= n
        for (d, _), nums in fibre.items():
            nums.sort()
            assert all(v-u >= 3**d for u, v in zip(nums, nums[1:]))
            assert 2*len(nums) <= 2+d
    return words, blocks


@lru_cache(None)
def column(a, d, reserve):
    """Exact mass and first prefix moment with a strict score barrier.

    Reserve larger than 13*d makes the barrier vacuous. The unbounded
    tail of the first gap is evaluated by residue classes modulo the
    order of 2 mod 3^d, with both required geometric series.
    """
    if d == 0:
        return F(1), F(0)
    modulus = 3**d
    period = 2*3**(d-1)
    assert 0 <= a < modulus and 0 <= reserve <= 13*d + 1
    cap = 13*(d-1)+1
    first_free = max(1, (cap+35-reserve+21)//22)
    mass = moment = F(0)
    for e in range(1, first_free+period):
        new = reserve + 22*e - 35
        z = (2**e*a-1) % modulus
        if new <= 0 or z % 3:
            continue
        q, r = column(z//3, d-1, min(cap, new))
        den1, den2 = F(2**e), F(4**e)
        if e >= first_free:
            assert new >= cap
            den1 *= 1-F(1, 2**period)
            den2 *= 1-F(1, 4**period)
        mass += 3*q / den1
        moment += 3*(q+3*r) / den2
    return mass, moment


def prefixes(max_d):
    for t in range(35*max_d//22 + 1):
        for w in product((0, 1), repeat=t):
            d, b, s, scales = data(w)
            if d <= max_d and s[-1] == min(s):
                yield t, d, b, scales[-1]


def check_trace(max_d):
    cuts = list(prefixes(max_d))
    pairs = terms = 0
    for j in range(max_d+1):
        total = F(0)
        for a in range(3**j):
            pairs += 1
            expected = column(a, j, 13*j+1)
            mass = moment = F(0)
            for t, d, b, A in cuts:
                if d > j or (2**t*a-b) % 3**d:
                    continue
                terms += 1
                residual = ((2**t*a-b)//3**d) % 3**(j-d)
                q, r = column(residual, j-d, 0)
                mass += A*q
                moment += A*(F(b, 2**t)*q+A*r)
            assert (mass, moment) == expected
            assert bool(mass) == (j == 0 or a % 3 != 0)
            total += mass
        assert total == 3**j
    return pairs, terms


if __name__ == '__main__':
    print("Binary words and selected rotation blocks", *finite_geometry(12))
    print("Individual cylinders and legal last-minimum terms", *check_trace(5))
