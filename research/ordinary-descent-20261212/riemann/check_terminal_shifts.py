"""Finite exact checks for TERMINAL_SHIFTS.md. No statistical inference."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def trajectory(x, steps):
    data = [(0, x)]
    grade = 0
    for _ in range(steps):
        if x % 2:
            x = (3*x + 1)//2
            grade += 1
        else:
            x //= 2
        data.append((grade, x))
    return data


def distance_numerator(p, q):
    assert sum(p.values()) == sum(q.values())
    return sum((p - q).values())


def terminal_checks():
    sources = range(1, 2049)
    shifts = [(0, 0), (2, 1), (-2, -1), (3, 2), (0, 1), (7, -1)]
    data = {x: trajectory(x, 256) for x in sources}
    hits = {x: next((i, j) for i, (j, y) in enumerate(d) if y == 1)
            for x, d in data.items()}
    last_hit = max(i for i, _ in hits.values())
    assert last_hit < 246
    dates = range(2, last_hit + 9)
    comparisons = positives = 0
    for k, ell in shifts:
        previous = len(sources)
        relative = Counter(i-k-2*(j-ell) for i, j in hits.values())
        reference = Counter(i-2*j for i, j in hits.values())
        quotient_distance = distance_numerator(relative, reference)
        for t in dates:
            direct = [d[t] for d in data.values()]
            shifted = [(d[t+k][0]-ell, d[t+k][1]) for d in data.values()]
            distance = distance_numerator(Counter(direct), Counter(shifted))
            common_source = sum(x != y for x, y in zip(direct, shifted))
            assert quotient_distance <= distance <= previous
            assert distance <= common_source
            positives += int(distance < common_source)
            if (k, ell) == (2, 1):
                assert common_source == sum(y not in (1, 2) for _, y in direct)
            if t + min(0, k) >= last_hit:
                # Classes of Z^2 modulo (2,1) have coordinate i-2*j.
                by_output, by_class = {}, {}
                for x, pair, a, b in (
                    [(x, d, 0, 0) for x, d in zip(sources, direct)] +
                    [(x, d, k, ell) for x, d in zip(sources, shifted)]
                ):
                    i, j = hits[x]
                    cls = i-a-2*(j-b)
                    assert by_output.setdefault(pair, cls) == cls
                    assert by_class.setdefault(cls, pair) == pair
                assert distance == quotient_distance
            previous = distance
            comparisons += 1
    assert positives
    return last_hit, comparisons, positives


def bridge_checks():
    # exp(L-H) is rational. Include boundaries having positive bridge mass.
    thresholds = [Fraction(2), Fraction(8, 3), Fraction(32, 9), Fraction(51, 10)]
    horizon = 13
    tests = ties = 0
    for threshold in thresholds:
        survivors = Counter({0: 1})
        for i in range(1, horizon + 1):
            step = survivors.copy()
            step.update({j+1: v for j, v in survivors.items()})
            crossed = Counter()
            survivors.clear()
            for j, v in step.items():
                if Fraction(2**i, 3**j) >= threshold:
                    crossed[j] = v
                else:
                    survivors[j] = v
            reverse = Counter()
            for bits in product((0, 1), repeat=i):
                j = sum(bits)
                overshoot = Fraction(2**i, 3**j) / threshold
                if overshoot < 1:
                    continue
                tests += 1
                ties += int(overshoot == 1)
                ratio = Fraction(1)
                for bit in reversed(bits):
                    ratio *= Fraction(2, 3**bit)
                    if ratio <= overshoot:
                        break
                else:
                    reverse[j] += 1
                    assert overshoot < 2
            assert reverse == crossed
            assert all(v <= comb(i, j) for j, v in reverse.items())
    assert ties
    return tests, ties


if __name__ == "__main__":
    print("Last first hit, histogram comparisons, strict coupling gains:",
          *terminal_checks())
    print("Reversed bridge tests, including threshold equalities:",
          *bridge_checks())
