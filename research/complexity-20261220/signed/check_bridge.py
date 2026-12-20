"""Three independent evaluations of the one-residue sum, using integers."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, fsum, log
from collections import Counter, defaultdict


def words(m):
    result = set()
    weight = F()
    for positions in combinations(range(2*m-2), m):
        D = sum(2**i*3**(m-r) for r, i in enumerate(positions, 1))
        x, rem = divmod(4**m-D, 3**m)
        if rem == 0:
            assert x > 0 and x not in result
            result.add(x)
            weight += F(4**m, 4**m-D)
    return result, weight*F(3**m, comb(2*m, m))


def half_words(length):
    """All words summarized by number of ones and the affine numerator."""
    def visit(i, j, D):
        if i == length:
            yield j, D
        else:
            yield from visit(i+1, j, D)
            yield from visit(i+1, j+1, D*3 + (1 << i))
    return visit(0, 0, 0)


def split_words(m):
    # Right half ends in two zeros. Filter it first since it must
    # already satisfy a congruence modulo three to its own weight.
    right = defaultdict(list)
    for b, v in half_words(m-2):
        diff = 4**m-(v << m)
        quotient, r = divmod(diff, 3**b)
        if not r:
            right[m-b, quotient % (3**(m-b))].append(quotient)
    matches = set()
    powers = [3**j for j in range(m+1)]
    for a, u in half_words(m):
        for w in right.get((a, u % powers[a]), ()):
            x, r = divmod(w-u, powers[a])
            assert not r and x > 0 and x not in matches
            matches.add(x)
    return matches


def inverse(m):
    # First-arrival suffix 4 -> 2 -> 1 is already installed.
    if m < 2:
        return set()
    stack = [(4, 2*m-2, m)]
    result = set()
    while stack:
        y, t, j = stack.pop()
        # A positive start requires y >= 3**j / 2**t.
        if y << t < 3**j:
            continue
        if j == 0:
            x = y << t
            assert x not in result
            result.add(x)
            continue
        if y % 3 == 0:
            continue
        if j < t:
            stack.append((2*y, t-1, j))
        if y % 3 == 2:
            stack.append(((2*y-1)//3, t-1, j-1))
    return result


def forward(M):
    table = {m: set() for m in range(1, M+1)}
    for x in range(1, 1+4**M//3**M):
        y, q = x, 0
        for t in range(1, 2*M+1):
            if y == 1:
                break
            q += y % 2
            y = (3**(y % 2)*y+y % 2)//2
            if y == 1 and 2*q == t:
                table[q].add(x)
    return table


def census():
    import csv
    from pathlib import Path
    with Path(__file__).with_name("bridge.csv").open() as f:
        rows = list(csv.DictReader(f))
    assert len(rows) == 80 and 4**80//3**80 == 9887783044
    unit = 1 << 96
    # atanh(1/7) = log(4/3)/2. Bound its tail by a geometric series.
    lo = sum((F(1, (2*i+1)*7**(2*i+1)) for i in range(18)), F())
    hi = lo + F(49, 48*37*7**37)
    above = []
    for m, row in enumerate(rows, 1):
        assert int(row['m']) == m
        k, a = int(row['starts']), int(row['floor_weights_96'])
        f = F(4**m, comb(2*m, m)*unit)
        if a*f > hi:
            above.append(m)
        else:
            assert (a+k)*f < lo
        assert abs(float(row['coefficient'])-float(a*f)) < 1e-9
        assert abs(float(row['ratio_to_target'])-float(a*f/lo)) < 1e-9
    print("Above the full target", above)
    assert above == [78, 79, 80]
    return rows


def checks(M=35):
    rows = census()
    starts = forward(M)
    seen = Counter()
    print("m, valid words, normalized coefficient, fraction of target")
    for m in range(1, M+1):
        values = inverse(m)
        assert values == starts[m]
        assert len(values) == int(rows[m-1]['starts'])
        assert sum((1 << 96)//x for x in values) == int(rows[m-1]['floor_weights_96'])
        if m <= 11:
            known, B = words(m)
            assert known == values
            assert B == sum((F(1, x) for x in values), F())*F(4**m, comb(2*m, m))
        if m in (11, 18, 20):
            assert split_words(m) == values
        if m == 18:
            assert values == {159}
        for x in values:
            assert x*3**m <= 4**m and 10*4**m <= 17*x*3**m
        seen.update(values)
        if m % 5 == 0 or m == M:
            a = 4**m/comb(2*m, m)*fsum(1/x for x in values)
            print(m, len(values), "%.10f" % a, "%.7f" % (a/(log(4/3)/2)))
    assert max(seen.values()) == 1
    print("distinct first arrivals", len(seen))


if __name__ == "__main__":
    checks()
