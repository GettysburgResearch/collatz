"""Integer certificates for RISES.md. Run with python3 -B and assertions."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import cache
from itertools import combinations_with_replacement, product
from math import factorial, prod

from check_period import CLOCKS, LO, HI, log_up, return_words

DEPTH = 5
LIMIT = (5, 4, 3, 3, 2)
SCALE = 100000
S = F(4, 7)
ALPHABET = {"T": ((0,), (1,)), "R": ((0, 0), (0, 1), (1, 1))}
FREE = {"T": 131951, "R": 155185}
# Tilts and auxiliary weights in thousandths.
CASES = [
    (
        [0, 0, 0, 0, 0, 0],
        [[], [1253, 1343, 1343, 1275],
         [1569, 1741, 1726, 1597, 1242, 1286, 1286, 1242],
         [1949, 2258, 2258, 2053, 1542, 1653, 1667, 1569, 1242, 1286, 1286, 1253],
         [2484, 3031, 3058, 2685, 1983, 2238, 2238, 2089,
          1597, 1726, 1741, 1667, 1286, 1343, 1354, 1331]],
    ),
    (
        [50, 77, 67, 72, 80, 88],
        [[], [1275, 1354, 1354, 1308],
         [1610, 1772, 1772, 1653, 1242, 1297, 1297, 1253],
         [2017, 2297, 2317, 2125, 1556, 1667, 1667, 1597, 1242, 1286, 1286, 1264],
         [2571, 3084, 3138, 2780, 2000, 2238, 2258, 2107,
          1597, 1726, 1741, 1682, 1286, 1343, 1354, 1331]],
    ),
    (
        [6560, 4287, 4595, 4141, 3732, 3364],
        [[], [1275, 1378, 1378, 1297],
         [1610, 1772, 1787, 1682, 1264, 1275, 1297, 1297],
         [2053, 2297, 2338, 2219, 1610, 1625, 1667, 1696, 1275, 1275, 1286, 1308],
         [2662, 3031, 3138, 3005, 2107, 2125, 2238, 2317,
          1667, 1667, 1726, 1787, 1308, 1320, 1354, 1378]],
    ),
]


def ceil_div(n, d):
    return -(-n // d)


def upward(z):
    # The bit-length method in check_period for a general positive rational.
    h = 30 + max(0, z.denominator.bit_length() - z.numerator.bit_length())
    return log_up(z * 2**h) - h


def weights(j, c, aux):
    x = aux[j-1] + [1000]*4
    assert len(x) == 4*j and min(x) > 0
    if j < DEPTH:
        assert len(aux[j]) == len(x) and min(aux[j]) > 0
        return [SCALE] + [ceil_div(SCALE*u*u, v*1000) for u, v in zip(x, aux[j])]
    assert SCALE % 1000 == 0
    assert F(FREE[c], SCALE)**5 >= len(ALPHABET[c])**2
    return [FREE[c]] + [u*(SCALE//1000) for u in x]


def signed_vectors(j, k):
    if not j:
        yield ()
        return
    for a in range(-k, k+1):
        for t in signed_vectors(j-1, k-abs(a)):
            yield (a,) + t


STATES = list(combinations_with_replacement(range(4), 4))
INDEX = {s: i for i, s in enumerate(STATES)}
SIZE = len(STATES)
assert SIZE == 35


def group(s):
    return INDEX[tuple(sorted(s))]


def multiplicity(q):
    return 24 // prod(factorial(n) for n in Counter(q).values())


def transition(tilt):
    # Columns indexed by sorted starting pairs of the next four copies.
    a, b = tilt.numerator, tilt.denominator
    powers = [a**r*b**(8-r) for r in range(9)]
    mat = [[0]*SIZE for _ in STATES]
    for prev in product(range(4), repeat=4):
        idx = group(prev)
        for t, new in enumerate(STATES):
            r = sum((z & ~y).bit_count() for z, y in zip(new, prev))
            mat[t][idx] += powers[r]
    return [[(i, n*(24//multiplicity(STATES[i]))) for i, n in enumerate(row) if n]
            for row in mat]


def columns(j, c):
    zero = (0,)*j
    for x, y in product(ALPHABET[c], repeat=2):
        start, end = 2*x[0] + y[0], 2*x[-1] + y[-1]
        d = x[0]-y[0] if c == "T" else 3*(x[0]-y[0]) + 2*(x[1]-y[1])
        if d == 0:
            yield zero, start, end, 0
        else:
            cat = {1: 1, 2: 2, 3: 3, 5: 4}[abs(d)]
            for r in range(j):
                yield zero[:r] + (d,) + zero[r+1:], start, end, 4*r+cat


@cache
def shape(j, c):
    b, m = CLOCKS[c]
    table = defaultdict(Counter)
    letters = list(columns(j, c))
    for q in combinations_with_replacement(range(len(letters)), 4):
        ds, starts, ends, wt = zip(*(letters[k] for k in q))
        d = tuple(map(sum, zip(*ds)))
        residue = tuple(z % m for z in d)
        table[residue][d, group(starts), group(ends), tuple(sorted(wt))] += multiplicity(q)
    vectors = list(signed_vectors(j, LIMIT[j-1]))
    lookup = {v: i for i, v in enumerate(vectors)}
    rows = []
    for v in vectors:
        row = []
        for (d, start, end, wt), n in table[tuple((-b*x) % m for x in v)].items():
            arg = tuple((b*x+y)//m for x, y in zip(v, d))
            # An untracked argument will be redirected to the central bound.
            row.append((end, lookup.get(arg), start, wt, n))
        rows.append(row)
    return lookup[(0,)*j], rows


def matrix(j, c, aux, central):
    wt = weights(j, c, aux)
    _, rows = shape(j, c)
    ops = []
    for row in rows:
        counter = Counter()
        for end, idx, start, labels, n in row:
            k = central if idx is None else SIZE*idx + start
            counter[end, k] += n*prod(wt[l] for l in labels)
        ops.append([(i, k, n) for (i, k), n in counter.items()])
    return ops


def energy_operator(j, tilt, aux):
    z, rows = shape(j, "R")
    central = SIZE*z + (SIZE-1 if tilt >= 1 else 0)
    mats = {c: matrix(j, c, aux, central) for c in "RT"}
    edge = transition(tilt)
    base = SCALE**4 * 24 * tilt.denominator**8

    def apply(x, word):
        for c in word:
            y = []
            for row in mats[c]:
                tmp = [0]*SIZE
                for i, k, n in row:
                    tmp[i] += n*x[k]
                y.extend(sum(n*tmp[i] for i, n in col if tmp[i]) for col in edge)
            x = y
        return x

    return apply, [1]*(SIZE*len(rows)), base


def word_operator(tilt):
    a, b = tilt.numerator, tilt.denominator

    def apply(x, word):
        l, h = x
        for c in word:
            if c == "R":
                h += l
            l, h = b*(l+h), a*l + b*h
        return [l, h]

    return apply, [1, 1], b


def rate(words, apply, ones, base):
    test = apply(ones, words[1])
    assert max(test) > 0
    out = []
    for word in words:
        y = apply(test, word)
        ratio = max(F(b, a) for a, b in zip(test, y) if a)
        assert len(y) == len(test)
        assert all(b <= ratio*a for a, b in zip(test, y))
        out.append(upward(ratio / base**len(word)))
    return out


def direct_check(j, tilt, aux, op):
    # Tiny blocks whose central component is unaffected by truncation.
    apply, ones, _ = op
    a, b = tilt.numerator, tilt.denominator
    end = 3 if a >= b else 0
    z = list(signed_vectors(j, LIMIT[j-1])).index((0,)*j)
    central = SIZE*z + INDEX[(end,)*4]
    for word in ("T", "R", "TT", "TR", "RT", "RR"):
        bank = Counter()
        mod = prod(CLOCKS[c][1] for c in word)
        for path in product(*(columns(j, c) for c in word)):
            total = [0]*j
            power, mass, rises = 1, 1, 0
            for k, (c, (d, left, right, tag)) in enumerate(zip(word, path)):
                b_c, m_c = CLOCKS[c]
                total = [(m_c*x + power*y) % mod for x, y in zip(total, d)]
                power *= b_c
                mass *= weights(j, c, aux)[tag]
                successor = path[k+1][1] if k+1 < len(path) else end
                rises += (successor & ~right).bit_count()
            bank[tuple(total)] += mass*a**rises*b**(2*len(word)-rises)
        pairs = Counter()
        for x, n in bank.items():
            for y, m in bank.items():
                pairs[tuple((u+v) % mod for u, v in zip(x, y))] += n*m
        count = sum(n*pairs[tuple((-u) % mod for u in x)] for x, n in pairs.items())
        assert apply(ones, word)[central] == 24**len(word)*count


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    words = return_words()
    targets = [
        (F(31161, 100000), F(0)),
        (F(31749, 100000), F(21296, 10000)),
        (F(55120, 100000), F(-12406, 10000)),
    ]
    assert len(targets) == len(CASES)
    for (tilt, aux), (a, b) in zip(CASES, targets):
        print("Tilts", tilt, flush=True)
        v = [F(n, 1000) for n in tilt]
        e = [F(0), F(0)]
        slope = F(0)
        for j in range(DEPTH+1):
            if j == 0:
                op = word_operator(v[0])
                factor = S/2
                freq = 1
            else:
                op = energy_operator(j, v[j], aux)
                if j <= 2:
                    direct_check(j, v[j], aux, op)
                factor = S / 2**(3 + j - (j == DEPTH))
                freq = 8
            cost = rate(words, *op)
            print("Stage", j, "logs", cost, flush=True)
            e = [u + factor*c for u, c in zip(e, cost)]
            if v[j]:
                slope += freq*factor*upward(1 / v[j])
        for g in (LO, HI):
            intercept = e[0]*(65 - 41*g) + e[1]*(12*g - 19)
            print("Upper line at", g, intercept/g, slope/g, flush=True)
            assert intercept/g < a and slope/g <= b
    assert targets[1][0] + F(743, 100000)*targets[1][1] < F(1, 3)
    assert targets[2][0] + F(17562, 100000)*targets[2][1] < F(1, 3)
    print("All three lines and both margins verified.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
