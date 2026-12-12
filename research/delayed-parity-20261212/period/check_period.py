"""Integer certificate for the weighted fourfold bound in PERIOD.md."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import factorial, prod

DEPTH = 8
SCALE = 100000
X_SCALE = 10000
LAM = F(63, 100)
SIGMA = 4 * (1 - LAM) / 3
LO, HI = F(1584962, 1000000), F(1584963, 1000000)
DIGITS = {"R": (2, 3, 5, -2, -3, -5), "T": (1, -1)}
CLOCKS = {"R": (8, 9), "T": (4, 3)}
ZERO = {"T": (242340, 301833), "R": (406722, 522780)}
OLD = {"T": 3215, "R": 5746}
AUX = {
    "T": [
        [], [13035], [16237, 12384], [19529, 14799, 11939],
        [23229, 17422, 14138, 11823], [27856, 20835, 16876, 14141, 11920],
        [34814, 25834, 21148, 17721, 14857, 12288],
        [44449, 33001, 27199, 22721, 18714, 15241, 12361],
    ],
    "R": [
        [], [13425], [17127, 12688], [21018, 15448, 12168],
        [25340, 18440, 14510, 11903], [30533, 22018, 17325, 14314, 11948],
        [38047, 26936, 21489, 17775, 14824, 12227],
        [47979, 33592, 27236, 22644, 18600, 15157, 12317],
    ],
}


def return_words():
    # As in check_frequencies.py, with the initial date moved back one place.
    def f(n):
        return (3**n).bit_length() - 1

    assert f(29) == 45 and f(12) == 19 and f(41) == 64
    first = [f(29 + j) - 45 for j in range(13)]
    assert all(first[j] == (19 if j == 12 else 19 - f(12 - j))
               for j in range(13))
    second = [20 + f(j - 12) if j >= 12 else 19 - f(12 - j)
              for j in range(42)]
    assert all(second[j] == (0 if j == 0 else 1 + f(j)) for j in range(42))
    assert first[-1] == 19 and second[-1] == 65
    result = []
    for row in (first, second):
        winds = [b - a for a, b in zip(row, row[1:])]
        assert winds[-1] == 1
        word = "".join(map(str, [1] + winds[:-1])).replace("12", "R").replace("2", "T")
        assert set(word) == set("RT")
        result.append(word)
    return result


def weights(c, j):
    # Numerators over SCALE. All individual nonzero-axis weights round up.
    y = AUX[c]
    x = y[j - 1] + [X_SCALE]
    assert len(x) == j and min(x) > 0
    if j < DEPTH:
        assert len(y[j]) == j
        return [ZERO[c][0]] + [
            -(-(u * u * SCALE) // (v * X_SCALE)) for u, v in zip(x, y[j])
        ]
    assert SCALE % X_SCALE == 0
    return [ZERO[c][1]] + [u * (SCALE // X_SCALE) for u in x]


def vectors(j, bound):
    if j == 0:
        yield ()
        return
    for first in range(bound + 1):
        for tail in vectors(j - 1, bound - first):
            yield (first,) + tail


def transfer(c, j, states):
    b, m = CLOCKS[c]
    wt = weights(c, j)
    zero = (0,) * j
    choices = [(zero, wt[0])]
    for r in range(j):
        for digit in DIGITS[c]:
            choices.append((zero[:r] + (digit,) + zero[r + 1:], wt[1 + r]))
    histogram = defaultdict(Counter)
    # Ordered quadruples via permutation multiplicities.
    for quad in combinations_with_replacement(range(len(choices)), 4):
        digit = tuple(map(sum, zip(*(choices[i][0] for i in quad))))
        multiplicity = 24 // prod(factorial(n) for n in Counter(quad).values())
        hist = histogram[tuple(d % m for d in digit)]
        hist[digit] += multiplicity * prod(choices[i][1] for i in quad)
    index = {v: i for i, v in enumerate(states)}
    assert index[zero] == 0
    op = []
    for v in states:
        row = Counter()
        target = tuple((-b * a) % m for a in v)
        for digit, mass in histogram[target].items():
            successor = tuple(abs((b * a + d) // m) for a, d in zip(v, digit))
            # Untracked components are bounded by component zero.
            row[index.get(successor, 0)] += mass
        op.append(list(row.items()))
    return op


def apply(values, word, operators):
    for c in word:
        lifted = [sum(n * values[i] for i, n in row) for row in operators[c]]
        values = [min(t, lifted[0]) for t in lifted]
    return values


def log_up(x):
    # A one-sided approximation to log_2 x.
    n = -(-x.numerator // x.denominator)
    assert n > 0
    h = max(n.bit_length() - 24, 0)
    k = 10000
    return h + F((((n >> h) + 1)**k).bit_length(), k)


def rates(j, words):
    limit = 10 if j <= 3 else 7 if j <= 5 else 5
    states = list(vectors(j, limit))
    operators = {c: transfer(c, j, states) for c in "RT"}
    test = apply([1] * len(states), words[1], operators)
    assert test[0] > 0
    result = []
    for word in words:
        y = apply(test, word, operators)
        ratio = max(F(b, a) for a, b in zip(test, y) if a)
        assert all(b <= ratio * a for a, b in zip(test, y))
        result.append(log_up(ratio / SCALE ** (4 * len(word))))
    print("Axes", j, "components", len(states), "log bounds", result)
    return result


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    assert LAM / SIGMA == F(189, 148) and F(7, 15) / SIGMA == F(35, 37)
    for c, a in (("R", 3), ("T", 2)):
        z, v = ZERO[c]
        assert F(z, SCALE)**148 >= a**189
        assert F(v, SCALE)**37 >= F(OLD[c], 1000)**35
    words = return_words()
    print("Return words", words)
    costs = [F(0), F(0)]
    for j in range(1, DEPTH + 1):
        r = rates(j, words)
        for i in range(2):
            costs[i] += SIGMA * r[i] / 2**(3 + j - (j == DEPTH))
    for g in (LO, HI):
        u = (2 - g) * g + 2 * g - 3
        # Use HI instead of g inside (2-g)*g for a linear comparison.
        u_linear = (2 - g) * HI + 2 * g - 3
        assert u <= u_linear
        c = LAM * u_linear / 2 + (65 - 41*g) * costs[0] + (12*g - 19) * costs[1]
        print("Endpoint", g, "upper exponent", c / g)
        assert c / g < F(38887, 100000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
