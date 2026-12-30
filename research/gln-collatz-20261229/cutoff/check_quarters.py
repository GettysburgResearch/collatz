"""Independent finite word and final-gap enumerations for Quarters.md."""
from fractions import Fraction as F
from itertools import combinations


def gaps(v, m):
    out = []
    for _ in range(m):
        w = 3 * v + 1
        g = (w & -w).bit_length() - 1
        v = w >> g
        out.append(g)
    return out


def direct(v, m, cap):
    # Real addresses are evaluated as rationals. Positions are
    # counted from the outside as in the definition of Z_m.
    result = set()
    for ones in combinations(range(1, cap + 1), m):
        s = ones[-1]
        num = 3**m * v + sum(3**j << (s - i) for j, i in enumerate(ones))
        if num % (1 << (s - 2)):
            continue
        a = num >> (s - 2)
        if a % 2:
            assert ((a - 4 * (num - 3**m * v) * pow(2, -s, 3**m))
                    % (3**m)) == 0
            assert ((a * pow(3**m, -1, 4) - (-1)**m * a) % 4) == 0
            result.add((a % 4, ones, a))
    return result


def split(v, m, cap):
    gs = gaps(v, m + 1)
    result = set()
    for e in (0, 1):
        for h in (0, 1):
            k = m - e - h
            for r in range(gs[k - 1]):
                if e != int(r > 0):
                    continue
                l = gs[:k]
                l[-1] -= r
                bitlist = [h, e]
                for g in reversed(l):
                    bitlist += [0] * (g - 1) + [1]
                if len(bitlist) > cap:
                    continue
                w = v
                for g in l:
                    assert (3 * w + 1) % 2**g == 0
                    w = (3 * w + 1) >> g
                a = 3**h * (3**e * w + e) + 2 * h
                assert a % 4 == (3 if w % 4 >= 2 else 1)
                ones = tuple(i for i, b in enumerate(bitlist, 1) if b)
                result.add((a % 4, ones, a))
    return result


def check():
    count = 0
    for m in range(3, 8):
        for v in range(1, 32, 2):
            d = direct(v, m, 15)
            assert split(v, m, 15) == d
            count += len(d)
            gs = gaps(v, m + 1)
            full = split(v, m, 2 + sum(gs))
            assert sum(a == 3 for a, _, _ in full) == (
                (gs[m] == 1) + (gs[m - 1] == 1)
                + (gs[m - 2] >= 2) + (gs[m - 3] >= 2))
            for _, ones, a in full:
                # Direct Pareto mass times normalization vs (3).
                width = F(4, 5)**m / 8
                A = F(3**m, 2**ones[-1])
                mass = (F(1, v) - 1 / (v + width / A)) / 2**ones[-1]
                assert 3**m * mass / width == 1 / (v * (v + width / A))
    print(count, "quarter word matches through bit 15, plus full counts and Pareto factors")


if __name__ == "__main__":
    check()
