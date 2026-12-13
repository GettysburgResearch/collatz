"""Integer certificate for PROJECTED.md. Python 3.10+, no external modules."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product
from math import prod

from check_period import CLOCKS, DIGITS, HI, LO, OLD, apply, log_up, return_words

DEPTH = 8
SCALE = 100000
LAM = F(3, 5)
POWER = (0, 4, 3, 3, 3, 3, 3, 3, 3)
LIMIT = (0, 10, 6, 4, 4, 3, 3, 2, 2)
AUX = {
    "T": [
        [], [126193], [152569, 119296], [179083, 138338, 115541],
        [206767, 158617, 132216, 114300],
        [238173, 181629, 151150, 130544, 114129],
        [275434, 209860, 174510, 150639, 131642, 115303],
        [323909, 245922, 204364, 176352, 154074, 134924, 116994],
    ],
    "R": [
        [], [129003], [160978, 122967], [194573, 146086, 117900],
        [230421, 171139, 137406, 116195],
        [271756, 199685, 159703, 134763, 115813],
        [320713, 234609, 187248, 157816, 135512, 116933],
        [388506, 282748, 225322, 189765, 162872, 140490, 120113],
    ],
}


def power_up(base, exponent):
    # Return ceil(SCALE * base**exponent) by integer comparisons only.
    target = F(base)**exponent.numerator * SCALE**exponent.denominator
    lo, hi = 0, 1
    while hi**exponent.denominator < target:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**exponent.denominator < target:
            lo = mid
        else:
            hi = mid
    assert (hi - 1)**exponent.denominator < target <= hi**exponent.denominator
    return hi


def sigma(j):
    k = POWER[j]
    return 2 * k * (1 - LAM) / (k + 1)


def weights(c, j):
    a = 3 if c == "R" else 2
    y = AUX[c]
    x = y[j - 1] + [SCALE]
    assert len(x) == j and min(x) > 0
    if j == DEPTH:
        return [power_up(F(OLD[c], 1000), F(7, 15) / sigma(j))] + x
    assert len(y[j]) == j and min(y[j]) > 0
    return [power_up(a, LAM / sigma(j))] + [
        power_up(F(u * u, SCALE * v), LAM / sigma(j)) for u, v in zip(x, y[j])
    ]


def patterns(j, k, limit):
    # Flatten in axis order. Fix the first copy at zero.
    if not j:
        yield ()
        return
    for tail in product(range(-limit, limit + 1), repeat=k - 1):
        v = (0,) + tail
        if v > tuple(-x for x in v):
            continue
        length = max(v) - min(v)
        if length <= limit:
            for rest in patterns(j - 1, k, limit - length):
                yield v + rest


@lru_cache(maxsize=50000)
def canonical(v, k):
    if len(v) == k:
        # With one axis the lexicographic minimum fixes an extreme
        # copy first and sorts the remaining offsets. Try both signs.
        w = sorted(v)
        return min((0,) + tuple(t - w[-1] for t in w[:-1]),
                   (0,) + tuple(w[0] - t for t in reversed(w[1:])))
    candidates = []
    for perm in permutations(range(k)):
        state = []
        for i in range(0, len(v), k):
            u = tuple(v[i + x] - v[i + perm[0]] for x in perm)
            state.extend(min(u, tuple(-x for x in u)))
        candidates.append(tuple(state))
    return min(candidates)


def classes(j, k, limit):
    states = {canonical(v, k) for v in patterns(j, k, limit)}
    return sorted(states, key=lambda v: (sum(map(abs, v)), v))


def letter_pairs(c, j, wt):
    zero = (0,) * j
    choices = [(zero, wt[0])]
    for r in range(j):
        for digit in DIGITS[c]:
            choices.append((zero[:r] + (digit,) + zero[r + 1:], wt[1 + r]))
    hist = Counter()
    for (x, wx), (y, wy) in product(choices, repeat=2):
        hist[tuple(a - b for a, b in zip(x, y))] += wx * wy
    return hist


def transfer(c, j, k, limit, states, wt):
    b, m = CLOCKS[c]
    mass = letter_pairs(c, j, wt)
    groups = defaultdict(list)
    for digit in mass:
        groups[tuple(d % m for d in digit)].append(digit)
    index = {v: i for i, v in enumerate(states)}
    assert index[(0,) * (j * k)] == 0
    rows = []
    for v in states:
        row = Counter()
        for residue, digits in groups.items():
            allowed = [digits]
            for a in range(1, k):
                target = tuple((r - b * v[i*k + a]) % m for i, r in enumerate(residue))
                if target not in groups:
                    break
                allowed.append(groups[target])
            if len(allowed) != k:
                continue
            for ds in product(*allowed):
                u = tuple((b * v[i*k + a] + d[i] - ds[0][i]) // m
                          for i in range(j) for a, d in enumerate(ds))
                length = sum(max(u[i:i+k]) - min(u[i:i+k]) for i in range(0, len(u), k))
                s = index[canonical(u, k)] if length <= limit else 0
                row[s] += prod(mass[d] for d in ds)
        rows.append(list(row.items()))
    return rows


def direct(word, j, k, wt):
    # Small direct residue convolution, for comparison with the transfer.
    pairs = {(0,) * j: 1}
    b, m = 1, 1
    for c in word:
        bb, mm = CLOCKS[c]
        new = Counter()
        local = letter_pairs(c, j, wt[c])
        for v, n in pairs.items():
            for d, w in local.items():
                u = tuple((x * mm + b * y) % (m * mm) for x, y in zip(v, d))
                new[u] += n * w
        b *= bb
        m *= mm
        pairs = new
    return sum(n**k for n in pairs.values())


def rates(j, words):
    k, limit = POWER[j], LIMIT[j]
    states = classes(j, k, limit)
    wt = {c: weights(c, j) for c in "RT"}
    ops = {c: transfer(c, j, k, limit, states, wt[c]) for c in "RT"}
    initial = [1] * len(states)
    for word in ["R", "T"] + (["RT", "TR", "RR"] if j <= 2 else []):
        assert apply(initial, word, ops)[0] == direct(word, j, k, wt)
    test = apply(initial, words[1], ops)
    assert test[0] > 0
    result = []
    for word in words:
        y = apply(test, word, ops)
        ratio = max(F(b, a) for a, b in zip(test, y) if a)
        assert all(b <= ratio * a for a, b in zip(test, y))
        result.append(log_up(ratio / SCALE**(2 * k * len(word))))
    print("Axes", j, "power", k, "states", len(states), "log bounds", result)
    return result


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    assert sigma(1) == F(16, 25)
    assert all(sigma(j) == LAM for j in range(2, DEPTH + 1))
    words = return_words()
    print("Return words", words)
    costs = [F(0), F(0)]
    for j in range(1, DEPTH + 1):
        r = rates(j, words)
        for i in range(2):
            costs[i] += sigma(j) * r[i] / (POWER[j] * 2**(2 + j - (j == DEPTH)))
    for g in (LO, HI):
        u_linear = (2 - g) * HI + 2 * g - 3
        c = LAM * u_linear / 2 + (65 - 41*g) * costs[0] + (12*g - 19) * costs[1]
        print("Endpoint", g, "upper exponent", c / g, float(c / g))
        assert c / g < F(38344, 100000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
