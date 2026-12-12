"""Exact checks for the harmonic profile identity and short-word test."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product

from check_ternary_trace import column


def physical(j, limit):
    """Right side of (3) by odd trajectories with an exact source cutoff."""
    weights = defaultdict(F)
    bound = (limit * 2**(35*j//22))//3**j
    # The ratio 2^floor(35d/22)/3^d need not be monotone in d.
    bound = max(bound, *(limit * 2**(35*d//22)//3**d for d in range(j+1)))
    count = 0
    for x in range(1, bound+1, 2):
        y = x
        L = 0
        U = F(1)
        for d in range(j+1):
            if 22*L > 35*d:
                break
            if y <= limit:
                q = 3**(j-d)
                weights[y] += U*column(x % q, j-d, 0)[0]/x
                count += 1
            U *= F(3*y, 3*y+1)
            y = 3*y+1
            g = (y & -y).bit_length()-1
            L += g
            y >>= g
    for y in range(1, limit+1, 2):
        assert weights[y] == column(y % 3**j, j, 13*j+1)[0]/y
    return count


def cylinders(k):
    modulus = 3**k
    good = set()
    for t in range(k, 8*k//5+1):
        for w in product((0, 1), repeat=t-1):
            w += (1,)
            d = off = 0
            for i, b in enumerate(w, 1):
                off = 2*off + b*3**d
                d += b
                if b and 5*i > 8*d:
                    break
            else:
                if d == k:
                    good.add(off*pow(2**t, -1, modulus) % modulus)
    return good


def records():
    bins = [cylinders(k) for k in range(1, 9)]
    for k in range(1, 8):
        assert {v % 3**k for v in bins[k]} <= bins[k-1]
    checked = 0
    for n in range(1, 2000, 2):
        y, total, peak, count = n, 0, 0, 0
        for j in range(1, 101):
            y = 3*y+1
            g = (y & -y).bit_length()-1
            total += g
            y >>= g
            score = 8*j-5*total
            if score > peak:
                peak = score
                count += 1
                for k in range(1, min(j, len(bins))+1):
                    assert y % 3**k in bins[k-1]
                checked += 1
            assert score <= 3*count
    return checked, [len(v) for v in bins]


if __name__ == '__main__':
    print("Odd trajectory terms", sum(physical(j, 751) for j in range(6)))
    print("Strict records and nested cylinder counts", *records())
