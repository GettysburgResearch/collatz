"""Finite checks for the terminal cells and the two greedy bases."""

from collections import defaultdict
from itertools import product

from check_band import orbit, require


def clocks():
    n, D, T = 7, 3, 8
    M = 2**10
    require(2*D*2**n <= M)
    by_prefix = defaultdict(set)
    by_record = defaultdict(set)
    survived = 0
    for x in range(1, 2**16 + 1):
        row = orbit(x, n)
        e = [t % 2 for t in row[:n]]
        if any(2**(n-i) > T*3**sum(e[i:]) for i in range(n)):
            continue
        survived += 1
        v = [(D*t+M//2)//M for t in row]
        mark = [2*v[i+1] != 3**e[i] * v[i] for i in range(n)]
        mask = []
        ks = []
        i = 0
        while i < n:
            j = i+1
            while j < n and mark[i] == mark[j]:
                j += 1
            q = sum(e[i:j])
            k = 2**(j-i)*v[j] - 3**q*v[i]
            require(mark[i] or k == 0)
            mask.append((j-i, q, mark[i]))
            ks.append(k)
            i = j
        cell = (D*row[-1] + M//2 - M*v[-1])*T//M
        key = (tuple(mask), cell)
        for (_, q, m), k in reversed(list(zip(mask, ks))):
            by_prefix[(key, q, m)].add(k)
            key = (key, k)
        by_record[key].add(v[0] % 2**n)
    nontrivial = 0
    for (_, q, marked), values in by_prefix.items():
        require(max(values) - min(values) <= 3 * 3**q)
        if not marked:
            require(values == {0})
        nontrivial += len(values) > 1
    require(nontrivial > 0)
    require(all(len(v) == 1 for v in by_record.values()))
    print(survived, "paths,", nontrivial, "branching prefixes,",
          len(by_record), "records with unique readings")


def basis_time(forms, times, order):
    span = {0}
    total = rank = 0
    for i in order:
        if forms[i] not in span:
            span |= {x ^ forms[i] for x in span}
            rank += 1
            total += times[i]
    return rank, total


def bases():
    # Every nonzero binary column in dimension 3 is an admissible form.
    times = [0, 3, 7, 11, 14, 19]
    count = 0
    for forms in product(range(1, 8), repeat=len(times)):
        order = range(len(times))
        d, early = basis_time(forms, times, order)
        d2, late = basis_time(forms, times, reversed(order))
        require(d == d2)
        require(late - early >= 3 * (len(times) - d))
        count += 1
    print(count, "lists of nonzero forms checked over GF(2)")


if __name__ == "__main__":
    clocks()
    bases()
