"""Finite tests for TritMass.md. Python 3, with assertions enabled."""
from collections import Counter
from itertools import product


def path(schedule, b, s):
    values = [s]
    for g, digit in reversed(list(zip(schedule, b))):
        values.append(((values[-1] << g) + digit) // 3)
    return tuple(values)


def check_trial(g):
    k = len(g)
    n = sum(g)
    den = 2**n - 3**k
    assert den > 0
    weights = [2**sum(g[:j]) * 3**(k-1-j) for j in range(k)]
    # Differences at one cut can have magnitude at most twice the
    # sum of the weights divided by den.
    cap = 2 * sum(weights) // den
    labels = {b: sum(x*y for x, y in zip(b, weights))
              for b in product(range(3), repeat=k)}
    assert len(set(labels.values())) == 3**k
    sizes = Counter(x % den for x in labels.values())
    fixed_positive = 0
    samples = {0, 1, 2, cap, cap+1}
    coupled = {s: Counter() for s in samples}
    for b, y in labels.items():
        endpoint = {s: path(g, b, s)[-1] for s in range(-cap, cap+2)}
        fixed = [s for s, x in endpoint.items() if s == x]
        assert len(fixed) == sizes[y % den]
        assert endpoint[cap+1] > cap
        right = {x: s for s, x in endpoint.items()}
        pairs = []
        for d in fixed:
            traj = path(g, b, d)[::-1]
            bprime = tuple((traj[j+1] << a) + b[j] - 3*traj[j]
                           for j, a in enumerate(g))
            assert labels[bprime] - y == d * den
            if d > 0:
                fixed_positive += 1
                s = right[d]
                assert d <= s and endpoint[s+1] > endpoint[s] == d
                pairs.append(s)
        assert len(set(pairs)) == len(pairs)
        for s in samples:
            low, high = path(g, b, s), path(g, b, s+1)
            diff = tuple(x-y for x, y in zip(high, low))
            assert min(diff) >= 0
            coupled[s][diff] += 1
    assert all(coupled[s] == coupled[0] for s in samples)
    assert 3**k + 2*fixed_positive == sum(x*x for x in sizes.values())
    return len(labels)


def main():
    assert __debug__
    cases = [g for k in range(1, 5) for g in product((1, 2, 3, 4), repeat=k)
             if 2**sum(g) > 3**k]
    cases += [(2, 1, 2, 1, 2), (1, 1, 3, 1, 2), (2, 3, 1, 1, 1),
              (2, 1, 2, 2, 1, 2, 2), (1, 2, 1, 2, 1, 2, 3)]
    total = sum(check_trial(g) for g in cases)
    print("Trit mass checks passed on", len(cases), "schedules and", total, "words.")


if __name__ == "__main__":
    main()
