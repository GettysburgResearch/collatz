"""Exact character, Parseval and reconstruction tests for OVERHANG.md."""
from collections import Counter
from itertools import combinations, product
from math import prod


def dictionary(length, grade):
    digits = tuple(sum(3**i * 2**(length-t) for i, t in enumerate(pos))
                   for pos in combinations(range(1, length+1), grade))
    assert len({d % 2**length for d in digits}) == len(digits) > 3**grade
    return 2**length, 3**grade, digits


def centered(x, mod):
    return (x + mod//2) % mod - mod//2


def lifts(schedule, j):
    phases = [(centered(x, 3**j),) for x in range(3**j)]
    labels = [() for _ in phases]
    den = [3**j]
    multipliers = [e[0] for e in schedule] + [schedule[-1][0]]
    steps = []
    for i in reversed(range(len(schedule))):
        q, m = schedule[i][1], multipliers[i+1]
        states, codes = [], []
        for seq, code in zip(phases, labels):
            for t in range(q):
                nxt = centered(m * seq[-1] + den[-1] * t, q * den[-1])
                a, rem = divmod(nxt - m*seq[-1], den[-1])
                assert not rem
                states.append(seq + (nxt,))
                codes.append(code + (a,))
        phases, labels = states, codes
        den.append(den[-1]*q)
        steps.append(m)
    assert len({seq[-1] for seq in phases}) == len(phases) == den[-1]
    tests = 0
    for start in range(len(schedule)):
        for stop in range(start+1, len(schedule)+1):
            if prod(steps[start:stop]) < den[stop]:
                continue
            seen = {}
            for seq, code in zip(phases, labels):
                key = code[start:stop]
                assert seen.setdefault(key, seq[0]) == seq[0]
            tests += 1
    return phases, den, tests


def check(schedule, j):
    phases, den, tests = lifts(schedule, j)
    mod = den[-1]
    # Distribution of the trit address as integer counts.
    counts = Counter({0: 1})
    for m, q, digits in reversed(schedule):
        new = Counter()
        inv = pow(m, -1, mod)
        for before, count in counts.items():
            for d in digits:
                new[(d + q*before)*inv % mod] += count
        counts = new
    # Accumulate polynomial coefficients at the primitive root of order mod.
    coeffs = [0]*mod
    for path in phases:
        mult = Counter({0: 1})
        for u, (_, _, digits) in enumerate(reversed(schedule), 1):
            new = Counter()
            for before, count in mult.items():
                for d in digits:
                    new[(before + d*path[u]*(mod//den[u])) % mod] += count
            mult = new
        char = path[-1]*schedule[0][0] % mod
        projected = Counter()
        for d, count in counts.items():
            projected[char*d % mod] += count
        assert mult == projected
        for a, w in mult.items():
            for b, z in mult.items():
                coeffs[(a-b) % mod] += w*z
    coeffs[0] -= mod * sum(value**2 for value in counts.values())
    third = mod//3
    assert all(coeffs[i] == coeffs[i+third] == coeffs[i+2*third]
               for i in range(third))
    return tests


if __name__ == '__main__':
    a, b, c = dictionary(4, 1), dictionary(5, 2), dictionary(6, 1)
    count = windows = 0
    for n in range(1, 4):
        for schedule in product((a, b, c), repeat=n):
            for j in range(3):
                if 3**j * prod(e[1] for e in schedule) <= 243:
                    windows += check(schedule, j)
                    count += 1
    print(f'{count} exact character/Parseval checks and {windows} recovery windows passed')
