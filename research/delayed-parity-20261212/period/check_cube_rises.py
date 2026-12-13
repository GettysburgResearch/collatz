"""Integer certificate for CUBE_RISES.md. Python 3.10+, assertions enabled."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import combinations_with_replacement, product
from math import prod

from check_period import CLOCKS, HI, LO, return_words, vectors
from check_projected import power_up
from check_rises import (ALPHABET, DEPTH, S, SCALE, ceil_div, columns,
                         multiplicity, rate, upward, word_operator)

LIMIT = (12, 7, 5, 4, 3)
# Each entry gives 10000*v_0, 1000*sqrt(v_j) for j>0, then 10000*y_j.
CASES = [
    (0, [0, 0, 0, 0, 0],
     [[], [11849, 12664, 12740, 12794],
      [13676, 15071, 15255, 14476, 11394, 11797, 12151, 11237],
      [15671, 17838, 18519, 15421, 12764, 13697, 14767, 11384,
       11197, 11556, 12208, 10206],
      [17983, 22874, 23392, 17665, 14301, 17149, 18451, 12399,
       12536, 14363, 15203, 10977, 11218, 12390, 12432, 10740]]),
    (681, [318, 242, 207, 203, 224],
     [[], [12308, 13024, 13120, 13286],
      [14594, 15915, 16182, 15699, 11829, 12216, 12514, 11940],
      [17000, 19246, 20080, 17601, 13695, 14622, 15464, 13052,
       11608, 11977, 12412, 11087],
      [19503, 24885, 25691, 20989, 15456, 18562, 19598, 14997,
       13113, 15143, 15710, 12669, 11328, 12636, 12662, 11481]]),
    (60598, [1906, 2236, 2396, 2327, 1995],
     [[], [12679, 13661, 13764, 12581],
      [15399, 16516, 17023, 14994, 12121, 12132, 12598, 12111],
      [18765, 18912, 20797, 17820, 14566, 13653, 14811, 14323,
       11966, 11331, 11814, 11899],
      [23193, 22938, 25268, 22710, 17276, 16696, 17513, 17979,
       14066, 13840, 14021, 14942, 11723, 12203, 11955, 12599]]),
]


def weights(j, c, aux):
    x = aux[j-1] + [10000]*4
    assert len(x) == 4*j and min(x) > 0 and SCALE == 100000
    if j < DEPTH:
        assert len(aux[j]) == len(x) and min(aux[j]) > 0
        return [SCALE] + [ceil_div(10*u*u, v) for u, v in zip(x, aux[j])]
    return [power_up(len(ALPHABET[c]), F(19, 50))] + [10*t for t in x]


def vertex_bit(label, vertex):
    if label < 2:
        return label
    return (label & 1) ^ vertex[label//2 - 1]


def cube_columns(j, c):
    # Each label gives a bit on every vertex. Odd labels are 1 at the root.
    for d, start, end, wt in columns(j, c):
        def label(pair):
            if pair == 0:
                return 0
            if pair == 3:
                return 1
            assert wt > 0
            r = (wt-1)//4
            return 2 + 2*r + (pair == 2)
        left, right = label(start), label(end)
        assert 2*vertex_bit(left, (0,)*j) + vertex_bit(left, (1,)*j) == start
        assert 2*vertex_bit(right, (0,)*j) + vertex_bit(right, (1,)*j) == end
        yield d, left, right, wt


def edge_rise(x, y):
    # Four times the fraction of vertices making a 0 -> 1 transition.
    if x == 1 or y == 0:
        return 0
    if x == 0:
        return 4 if y == 1 else 2
    if y == 1:
        return 2
    if x == y:
        return 0
    if x//2 == y//2:
        return 2
    return 1


@cache
def edge_graph(j):
    labels = range(2 + 2*j)
    for x, y in product(labels, repeat=2):
        count = sum(vertex_bit(x, t) == 0 and vertex_bit(y, t) == 1
                    for t in product(range(2), repeat=j))
        assert edge_rise(x, y)*2**j == 4*count
    layers = []
    for l in range(5):
        # Remaining multiset of previous endpoints, then fixed new labels.
        rows = product(combinations_with_replacement(labels, 4-l),
                       combinations_with_replacement(labels, l))
        layers.append({row: i for i, row in enumerate(rows)})
    ops = []
    for prev, nxt in zip(layers, layers[1:]):
        transitions = []
        for old, new in nxt:
            row = []
            for letter in labels:
                src = tuple(sorted(old + (letter,)))
                i = prev[src, new[:-1]]
                row.append((i, src.count(letter), edge_rise(letter, new[-1])))
            transitions.append(row)
        ops.append(transitions)
    return ops


def edge(j, z):
    a, b = z.numerator, z.denominator
    power = [a**u*b**(4-u) for u in range(5)]
    return [[[(i, n*power[r]) for i, n, r in row if power[r]]
             for row in mat] for mat in edge_graph(j)]


def digit_map(j, c, wt, states, index, central):
    b, m = CLOCKS[c]
    table = defaultdict(Counter)
    digits = list(cube_columns(j, c))
    for q in combinations_with_replacement(range(len(digits)), 4):
        ds, starts, ends, w = zip(*(digits[h] for h in q))
        d = tuple(map(sum, zip(*ds)))
        residue = tuple(z % m for z in d)
        mass = multiplicity(q)*prod(wt[i] for i in w)
        table[residue][d, tuple(sorted(starts)), tuple(sorted(ends))] += mass
    lookup = {v: i for i, v in enumerate(states)}
    data = []
    for v in states:
        row = Counter()
        for (d, start, end), n in table[tuple((-b*x) % m for x in v)].items():
            arg = tuple((b*x + y)//m for x, y in zip(v, d))
            vec = tuple(abs(x) for x in arg)
            if vec not in lookup:
                idx = central
            else:
                # Reverse endpoints on each negative axis, simultaneously.
                rev = tuple(sorted((t ^ 1) if t >= 2 and arg[t//2-1] < 0 else t
                                   for t in start))
                idx = lookup[vec]*len(index) + index[rev]
            row[index[end], idx] += n
        data.append([(u, h, n) for (u, h), n in row.items()])
    return data


def cube_operator(j, z, aux):
    states = list(vectors(j, LIMIT[j-1]))
    assert states[0] == (0,)*j
    ends = list(combinations_with_replacement(range(2+2*j), 4))
    units = len(ends)
    index = {v: i for i, v in enumerate(ends)}
    central = index[(int(z >= 1),)*4]
    ops = edge(j, z)
    digits = {c: digit_map(j, c, weights(j, c, aux), states, index, central)
              for c in 'RT'}
    base = SCALE**4 * 24 * z.denominator**16

    def apply(x, word, raw=False):
        div = 1
        for c in word:
            columns_by_state = []
            for row in digits[c]:
                y = [0]*units
                for u, h, n in row:
                    y[u] += n*x[h]
                columns_by_state.append(y)
            # Apply all four edge steps to packed integers. Each lane at
            # any intermediate step is covered by the same permutation bound.
            upper = max(map(sum, columns_by_state))*24*max(z.numerator, z.denominator)**16
            assert upper > 0
            spacing = upper.bit_length()
            packed = [sum(a << (spacing*i) for i, a in enumerate(bucket))
                      for bucket in zip(*columns_by_state)]
            for mat in ops:
                packed = [sum(n*packed[i] for i, n in row) for row in mat]
            mask = (1 << spacing) - 1
            x = [(a >> (spacing*i)) & mask for i in range(len(states)) for a in packed]
            assert all(a <= upper for a in x)
            if not raw:
                h = max(0, max(x).bit_length() - 88)
                div <<= h
                x = [-((-a) >> h) for a in x]  # Round upwards.
        return x, div

    return apply, [1]*(units*len(states)), base, central


def cube_rate(words, apply, ones, base, central):
    test, _ = apply(ones, words[1])
    assert test[central] > 0
    out = []
    for word in words:
        y, div = apply(test, word)
        ratio = max(F(b, a) for a, b in zip(test, y) if a)
        assert len(test) == len(y)
        assert all(b <= ratio*a for a, b in zip(test, y))
        out.append(upward(ratio * div / base**len(word)))
    return out


def direct_check(j, z, aux, op):
    apply, ones, _, central = op
    a, b = z.numerator, z.denominator
    end = int(a >= b)
    for word in ("T", "R", "TT", "TR", "RT", "RR"):
        bank = Counter()
        mod = prod(CLOCKS[c][1] for c in word)
        for path in product(*(cube_columns(j, c) for c in word)):
            total = [0]*j
            power, mass, rises = 1, 1, 0
            for k, (c, (d, _, right, tag)) in enumerate(zip(word, path)):
                b_c, m_c = CLOCKS[c]
                total = [(m_c*x + power*y) % mod for x, y in zip(total, d)]
                power *= b_c
                mass *= weights(j, c, aux)[tag]
                successor = path[k+1][1] if k+1 < len(word) else end
                rises += edge_rise(right, successor)
            bank[tuple(total)] += mass*a**rises*b**(4*len(word)-rises)
        pairs = Counter()
        for x, n in bank.items():
            for y, m in bank.items():
                pairs[tuple((u+v) % mod for u, v in zip(x, y))] += n*m
        total = sum(n*pairs[tuple((-u) % mod for u in x)] for x, n in pairs.items())
        y, div = apply(ones, word, raw=True)
        assert div == 1 and y[central] == 24**len(word)*total


def verify():
    assert DEPTH == 5 and S == F(4, 7)
    assert 2**1584962 < 3**1000000 < 2**1584963
    assert S < F(7877, 10000) < S * (1 + F(19, 50))
    words = return_words()
    targets = [
        (F(30221, 100000), F(0)),
        (F(31160, 100000), F(206946, 100000)),
        (F(54333, 100000), F(-122672, 100000)),
    ]
    assert targets[1][0] + F(105, 10000)*targets[1][1] < F(1, 3)
    assert targets[2][0] + F(17119, 100000)*targets[2][1] < F(1, 3)
    assert len(CASES) == len(targets)
    for (root, tilts, aux), (a, b) in zip(CASES, targets):
        print("Case", root, tilts, flush=True)
        z = [F(n, 1000) for n in tilts]
        v = [F(root, 10000)] + [u*u for u in z]
        assert len(v) == DEPTH + 1
        assert all((u == 0 if not b else 0 < u < 1 if b > 0 else u > 1) for u in v)
        e = [F(0)]*2
        slope = F(0)
        for j in range(DEPTH + 1):
            if j == 0:
                cost = rate(words, *word_operator(v[0]))
                factor = S/2
                freq = 1
            else:
                op = cube_operator(j, z[j-1], aux)
                if j <= 3:
                    direct_check(j, z[j-1], aux, op)
                cost = cube_rate(words, *op)
                factor = S / 2**(3+j-(j == DEPTH))
                freq = 8
            print("Stage", j, "log bounds", cost, flush=True)
            e = [u + factor*c for u, c in zip(e, cost)]
            if v[j]:
                slope += freq*factor*upward(1/v[j])
        for g in (LO, HI):
            intercept = e[0]*(65-41*g) + e[1]*(12*g-19)
            print("Endpoint", g, intercept/g, slope/g, flush=True)
            assert intercept/g < a and slope/g <= b
    print("All three lines and both thresholds verified.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
