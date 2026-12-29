"""Check finite grade overlap and two-ended bridge exposure with exact counts."""

from collections import Counter, defaultdict
from itertools import product
from math import comb

from check_translations import rows


def residues(n):
    table = rows(n)
    patterns = defaultdict(list)
    for q, D in table:
        patterns[q].append(D)
    counts = Counter()
    for q, intercepts in patterns.items():
        for d in intercepts:
            for e in intercepts:
                counts[(q, (e-d) % (1 << n))] += 1
    maximum = 0
    for h in range(1, 1 << n, 2):
        hits = Counter()
        for x, (q, d) in enumerate(table):
            y = (x-h*pow(3, -q, 1 << n)) % (1 << n)
            if table[y][0] == q:
                assert (table[y][1]-d-h) % (1 << n) == 0
                hits[q] += 1
        assert all(counts[(q, h)] == hits[q] for q in range(n+1))
        maximum = max(maximum, sum(3**q * 2**(n-q) * amount for q, amount in hits.items()))
    return maximum


def bridge(n):
    # A predictable rule reading both ends must permute the lists at each grade.
    groups = defaultdict(set)
    totals = Counter()
    for word in product([0, 1], repeat=n):
        q = sum(word)
        pool = list(word)
        output = []
        lead = 2
        for i in range(n):
            change = (i+sum(output)) % 3 != 0
            a = pool.pop(0 if change else -1)
            output.append(a)
            if change:
                lead += 2*a-1
        assert tuple(output) not in groups[q]
        groups[q].add(tuple(output))
        trajectory = [sum(2*a-1 for a in word[:j]) for j in range(n+1)]
        for H in range(1, 5):
            totals[(q, H)] += min(trajectory) <= -H
        assert lead != 0 or min(trajectory) <= -2
    for q in range(n+1):
        assert len(groups[q]) == comb(n, q)
        if 2*q >= n:
            for H in range(1, 5):
                assert totals[(q, H)] == comb(n, q+H)


if __name__ == "__main__":
    for n in range(1, 11):
        bridge(n)
        print(f"n={n}, maximal projected overlap at p=3/5",
              f"{residues(n)}/{5**n}")
