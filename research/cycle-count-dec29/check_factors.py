"""Small exact examples for the factor-complexity lemmas. Standard library only.

The word test uses smaller window ratios and checks the pre-rounding bounds.
No asymptotic threshold or Diophantine theorem is verified by these tests.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import accumulate
from random import Random

from check import combine, det, numerator


def signed_launch(a, r):
    x = [a]
    while len(x) <= 100:
        b = x[-1]
        new = (3*b+r)//2 if b % 2 else b//2
        if new in x:
            break
        x.append(new)
    return x


def graph_chains(word, m):
    points = [word[j:j+m] for j in range(len(word)-m+1)]
    predecessors = defaultdict(set)
    successors = defaultdict(set)
    for u, v in zip(points, points[1:]):
        predecessors[v].add(u)
        successors[u].add(v)
    cut = lambda v: (v in (points[0], points[-1])
                     or len(predecessors[v]) != 1 or len(successors[v]) != 1)
    cuts = [j for j, v in enumerate(points) if cut(v)]
    marked = {points[j] for j in cuts}
    edges = defaultdict(list)
    for j, k in zip(cuts, cuts[1:]):
        edges[points[j], points[j+1]].append(j)
        assert len(set(points[j+1:k])) == k-j-1
    assert len(edges) <= 2 * len(marked)
    ends = dict(zip(cuts, cuts[1:]))
    for starts in edges.values():
        j = starts[0]
        h = ends[j] - j
        assert all(ends[t] - t == h and word[t:t+m+h] == word[j:j+m+h] for t in starts)
        yield h, starts


def check_signed():
    chains = launches = 0
    for r in range(1, 14, 2):
        for a in range(-80, 81):
            x = signed_launch(a, r)
            word = tuple(t % 2 for t in x[:-1])
            if not word:
                continue
            scales = [Fraction(3**q, 2**j)
                      for j, q in enumerate(accumulate(word, initial=0))]
            for s in range(0, len(word), 7):
                term = Fraction(x[s])
                real = Fraction(1)
                for j in range(s, len(word), 7):
                    v = word[j:j+7]
                    k = j + len(v)
                    label = Fraction(r * numerator(v), 3**sum(v))
                    term += label * scales[s] / scales[j]
                    for t in range(j, k):
                        if word[t]:
                            real *= 1 + Fraction(r, 3*x[t])
                    assert term == x[k] * scales[s] / scales[k] == x[s] * real
            launches += 1
            for m in range(2, min(len(word), 11)):
                for h, starts in graph_chains(word, m):
                    j = starts[0]
                    s = min(range(h), key=lambda t: scales[j+t])
                    small = 0
                    for u in starts:
                        bound = min(map(abs, x[u:u+h])) + h*r
                        assert abs(x[u+s]) <= bound
                        assert (x[u+s] - x[j+s]) % (1 << m) == 0
                        small += bound < (1 << (m-1))
                    assert small <= 1
                    chains += 1
    print(f"Signed unrollings and displacement minima: {launches} launches, {chains} chains")


def partition(word, size, n, ell, tau, rng):
    # Mark valid windows in the first size positions.
    factors = [word[i:i+ell] for i in range(size + 2*tau)]
    labels = sorted(set(factors))
    rng.shuffle(labels)
    rank = dict(zip(labels, range(len(labels))))
    scores = list(map(rank.__getitem__, factors))
    marks = set()
    for i in range(size):
        w = scores[i:i+tau+1]
        if len(set(w)) == tau+1 and min(w) in (w[0], w[-1]):
            marks.add(i)
    for i in range(size-tau):
        if not marks.intersection(range(i, i+tau+1)):
            assert len(set(scores[i:i+2*tau+1])) < 2*tau+1
    marked_factors = {word[i:i+n] for i in marks}
    cuts = sorted({0, size} | marks)
    gaps = list(zip(cuts, cuts[1:]))
    ordinary = {}
    merged = []
    for i, j in gaps:
        if j-i <= 10*tau:
            if i and j != size:
                assert ordinary.setdefault(word[i:i+n], word[i:j]) == word[i:j]
        elif merged and 2*(i-merged[-1][1]) <= ell:
            merged[-1] = merged[-1][0], j
        else:
            merged.append((i, j))
    assert len(merged) <= 1 + 2*size//ell
    blocks = {}
    for i, j in merged:
        blocks[i] = word[i:i+3*tau]
        i += 3*tau
        period = next(p for p in range(1, 2*tau+1) if word[i:j-p] == word[i+p:j])
        span = period*((tau+period-1)//period)
        for k in range(i, j, span):
            blocks[k] = word[k:min(j, k+span)]
            assert blocks[k] == word[i:i+len(blocks[k])]
    for i, j in gaps:
        if not any(u <= i < v for u, v in merged):
            assert j-i <= 10*tau
            blocks[i] = word[i:j]
    assert ''.join(blocks[i] for i in sorted(blocks)) == word[:size]
    assert len(blocks) <= len(marks)+1 + size//tau + 2*len(merged)
    assert sum(map(len, set(blocks.values()))) <= ((len(marked_factors)+2) * 10*tau
                                                  + 9*tau * len(merged))
    return len(merged)


def check_partitions():
    rng = Random(20261229)
    cases = intervals = 0
    for tau in (1, 2, 3, 5, 10):
        ell = 16*tau + 8
        n = ell + 11*tau
        for _ in range(60):
            make = lambda n: ''.join(rng.choice('01') for _ in range(n))
            parts = [make(n)]
            for _ in range(5):
                w = make(rng.randint(1, 2*tau))
                parts += [w * rng.randrange(10, 100), make(rng.randrange(n+1))]
            v = ''.join(parts)
            intervals += partition(v + make(n), len(v), n, ell, tau, rng)
            cases += 1
    assert intervals
    print(f"Reduced-ratio mark decomposition: {cases} words, {intervals} periodic regions")


def check_common_pivots():
    # Generate systems with allowed support and inspect the common minor
    # whenever the precondition on the product of pivot magnitudes holds.
    rng = Random(20261229)
    cases = changes = 0
    for _ in range(500):
        d = 8
        h = rng.randint(2, 5)
        sizes = sorted([rng.randint(0, 26) for _ in range(d)])
        upper = sorted(rng.sample(sizes, h))
        f, g, pivots, rows = [], [], [], []
        for t in upper:
            v = tuple(rng.randint(-3, 3) if a <= t else 0 for a in sizes)
            w = tuple(rng.randint(-3, 3) if a <= t-8 else 0 for a in sizes)
            f.append(v)
            g.append(combine(v, w, 1))
            v = tuple(map(Fraction, v))
            for i, z in zip(pivots, rows):
                v = combine(v, z, -v[i] / z[i])
            if not any(v):
                break
            i = max(j for j, a in enumerate(v) if a)
            pivots.append(i)
            rows.append(v)
        if len(pivots) != h or sum(sizes[i] for i in pivots) <= sum(upper)-8:
            continue
        matrix = lambda a: [tuple(v[i] for i in pivots) for v in a]
        assert det(matrix(f)) == det(matrix(g)) != 0
        cases += 1
        changes += matrix(f) != matrix(g)
    assert changes
    print(f"Common minors: {cases} eligible pairs, {changes} altered matrices")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check_signed()
    check_partitions()
    check_common_pivots()
