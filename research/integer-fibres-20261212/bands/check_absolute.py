"""Small exhaustive carry bounds and a test of additive records on shared clocks."""

from collections import defaultdict
from fractions import Fraction
from itertools import combinations_with_replacement

from check_band import orbit, require


def carries():
    total = 0
    for n in range(15):
        for word in range(2**n):
            c = q = 0
            for i in range(n):
                if (word >> i) & 1:
                    q += 1
                    c = 3*c + 2**i
            require(0 <= c and c + 2**n <= 2**(n-q)*3**q)
            total += 1
    print(total, "binary words checked")


def sums():
    M = 256
    s, n = 4, 12
    P = 2**s
    blocks = list(range(0, n, s))
    families = defaultdict(list)
    for x in range(4096, 8192):
        path = orbit(x, n)
        q = tuple(sum(y % 2 for y in path[t:t+s]) for t in blocks)
        families[q].append(path)
    total = branches = 0
    for q, paths in families.items():
        h = [Fraction(1)]
        for grade in q:
            h.append(h[-1]*3**grade/P)
        widths = [M*v/max(h) for v in h]
        if min(widths) < Fraction(3, 2)**s:
            continue
        ints = defaultdict(set)
        outgoing = defaultdict(set)
        codes = {}
        for path_a, path_b in combinations_with_replacement(paths[:96], 2):
            total += 1
            rem = [a % M + b % M for a, b in zip(path_a, path_b)]
            high = [a // M + b // M for a, b in zip(path_a, path_b)]
            ks = []
            for i, t in enumerate(blocks):
                k = P*high[t+s] - 3**q[i]*high[t]
                j = rem[t] // widths[i]
                u = rem[t+s] // widths[i+1]
                ints[(i, j)].add(k)
                outgoing[(i, j, k)].add(u)
                ks.append(k)
            code = (rem[0], tuple(ks))
            value = path_a[0] + path_b[0]
            require(codes.setdefault(code, value) == value)
        for values in ints.values():
            require(max(values) - min(values) <= 5*P)
            branches += len(values) > 1
        for cells in outgoing.values():
            require(max(cells) - min(cells) <= 3)
    require(branches > 0)
    print(total, "pair sums checked with", branches, "branching input cells")


if __name__ == "__main__":
    carries()
    sums()
