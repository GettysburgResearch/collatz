"""Finite identities in PAIR_SPECTRUM.md, using a common source cutoff.

The period calculation uses abstract lap data with positive grade excess.
It assumes no extra Collatz cycle. No infinite limit is tested.
"""

from collections import defaultdict
from fractions import Fraction
from math import comb


def trajectory_rows(limit=1024, dates=16):
    rows = [defaultdict(Fraction) for _ in range(dates + 1)]
    from_cut = [defaultdict(Fraction) for _ in range(dates + 1)]
    tested = 0
    for x in range(1, limit + 1):
        y, k = x, 0
        states, grades, scores = [], [], []
        for t in range(dates + 1):
            states.append(y)
            grades.append(k)
            scores.append(22 * t - 35 * k)
            if y >= 3:
                rows[t][y, k] += Fraction(1, x)
                cuts = [s for s in range(t + 1) if
                        all(scores[s] > r for r in scores[:s])
                        and max(scores[s:]) == scores[s]]
                assert cuts == [scores.index(max(scores))]
                s = cuts[0]
                u, d = states[s], grades[s]
                v, a = u, 0
                for _ in range(t - s):
                    a += v & 1
                    v = (3 * v + 1) // 2 if v & 1 else v // 2
                from_cut[t][v, d + a] += Fraction(u, x) / u
                tested += 1
            k += y & 1
            y = (3 * y + 1) // 2 if y & 1 else y // 2
    assert rows == from_cut
    return rows, tested


def norm2(row):
    return sum(v * v for v in row.values())


def difference(row, h):
    ans = defaultdict(Fraction)
    for (y, k), val in row.items():
        ans[y, k - h] += val
        ans[y, k] -= val
    return {key: val for key, val in ans.items() if val}


def verify_pairs():
    rows, tested = trajectory_rows()
    for t, row in enumerate(rows):
        for h in (0, 1, 3, 5):
            diff = difference(row, h)
            cross = sum(val * row.get((y, k + h), 0) for (y, k), val in row.items())
            assert norm2(diff) == 2 * (norm2(row) - cross)
            if t == len(rows) - 1:
                continue
            source = diff if h else row
            target = difference(rows[t + 1], h) if h else rows[t + 1]
            addition = sum(val * source.get(((x - 1) // 3, k - 1), 0)
                           for (x, k), val in source.items()
                           if x % 6 == 4 and x > 4)
            loss = sum(val**2 for (x, k), val in source.items() if x == 4)
            assert norm2(target) - norm2(source) == 2 * addition - loss
    return tested


def law(n):
    return {k: Fraction(comb(n, k), 1 << n) for k in range(n + 1)}


def convolution(a, b):
    ans = defaultdict(Fraction)
    for x, p in a.items():
        for y, q in b.items():
            ans[x + y] += p * q
    return ans


def verify_laps():
    cases = 0
    for length in range(3, 10):
        for q in range(length // 2 + 1, length):
            for b in range(length):
                last = 7 * q
                sigma = {k - q: p for k, p in law(length).items()}
                term = {k + last: p for k, p in law(b).items()}
                for l in range(5):
                    direct = {k + last - l * q: p for k, p in
                              law(b + length * l).items()}
                    assert direct == term
                    term = convolution(term, sigma)
                    cases += 1
    return cases


def verify_edges():
    for t in range(1, 24):
        weights = law(t)
        for h in (0, 1, 4, 15):
            diff = sum(sum(weights.get(k + j, 0) for j in range(h))**2
                       for k in range(-h, t + 1))
            cross = sum(p * q * max(h - abs(a - b), 0)
                        for a, p in weights.items() for b, q in weights.items())
            assert diff == cross


if __name__ == "__main__":
    print("record cuts", verify_pairs())
    print("binomial lap terms", verify_laps())
    verify_edges()
    print("binomial edges passed")

