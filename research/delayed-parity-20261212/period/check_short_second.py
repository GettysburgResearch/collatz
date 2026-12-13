"""Integer checks for the second moment in SHORT_SECOND.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

from check_period import CLOCKS, DIGITS, HI, LO, apply, log_up, return_words

SCALE = 100000
LIMIT = 12
A = {"T": 2, "R": 3}
SIGNED = {"T": 29429, "R": 14389}


def operator(c):
    wt = SIGNED[c]
    assert F(wt, SCALE)**17 * A[c]**30 >= 1
    b, m = CLOCKS[c]
    digit = [0, *DIGITS[c]]
    histogram = Counter()
    for v in product(digit, repeat=4):
        nz = sum(d != 0 for d in v)
        histogram[sum(v)] += wt**nz * SCALE**(4-nz)
    rows = []
    for v in range(LIMIT + 1):
        row = Counter()
        for d, mass in histogram.items():
            u, r = divmod(b*v+d, m)
            if r == 0:
                row[abs(u) if abs(u) <= LIMIT else 0] += mass
        rows.append(list(row.items()))
    return rows


def log_ratio(z):
    return log_up(z * 2**32) - 32


def direct_test(word, op):
    # The size cutoff is inactive on up to three letters.
    bank = Counter({0: 1})
    power, mod = 1, 1
    for c in word:
        b, m = CLOCKS[c]
        mod *= m
        out = Counter()
        for x, count in bank.items():
            for d in (0, *DIGITS[c]):
                wt = SIGNED[c] if d else SCALE
                out[(m*x+power*d) % mod] += count*wt
        bank = out
        power *= b
    pairs = Counter()
    for x, a in bank.items():
        for y, b in bank.items():
            pairs[(x+y) % mod] += a*b
    count = sum(n*n for n in pairs.values())
    assert count == apply([1]*(LIMIT+1), word, op)[0]


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    op = {c: operator(c) for c in "RT"}
    for n in (1, 2, 3):
        for word in product("RT", repeat=n):
            direct_test(word, op)
    words = return_words()
    test = apply([1]*(LIMIT+1), words[-1], op)
    assert test[0] > 0
    e = []
    for w in words:
        result = apply(test, w, op)
        ratio = max(F(b, a) for a, b in zip(test, result) if a)
        assert all(b <= ratio*a for a, b in zip(test, result))
        e.append(log_ratio(ratio / SCALE**(4*len(w))))
    print("Moment log bounds", e)
    for g in (LO, HI):
        words_cost = (2-g)*HI + 2*g - 3
        moment_cost = (65-41*g)*e[0] + (12*g-19)*e[1]
        exponent = (words_cost + F(17, 120)*moment_cost)/g
        print("Second moment at", g, exponent, float(exponent))
        assert exponent < F(5747, 10000)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
