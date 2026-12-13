"""Exact finite tests for SPARSE_COMPARISONS.md, Python 3.11.

The final six-probe example reuses the independent small parameters
of check_middle_bits.py. There is no assertion on asymptotic constants.
"""

from hashlib import sha256
from itertools import combinations, product
from check_middle_bits import S, path, DATES


def maximal_test():
    checks = 0
    for n in range(7):
        for w in product(range(4), repeat=n):
            for b in range(5):
                excess = hits = 0
                for j in reversed(range(n)):
                    excess = max(0, w[j]+excess-b)
                    expected = max(sum(w[j:i])-b*(i-j)
                                   for i in range(j, n+1))
                    assert excess == expected
                    hits += excess > 0
                assert b*hits+excess <= sum(w)
                checks += 1
            for h in range(n+1):
                assert sum(sum(w[j:j+h]) for j in range(n)) <= h*sum(w)
    return checks


def valuation(x):
    u = 3*x+1
    return (u & -u).bit_length()-1


def table(t, w):
    """A reproducible four-bit table on ten input bits."""
    return sha256(f"probe2:{t}:{w}".encode("ascii")).digest()[0] % 16


def path_test():
    paths = []
    for x in range(S+1, 2*S, 2):
        p = path(x)
        if p is not None:
            paths.append(p)
    assert len(paths) == len({p[-1] for p in paths}) == 87
    words = [list(map(valuation, p[:-1])) for p in paths]
    probes = [[table(t, p[t] % 1024) for t in DATES] for p in paths]
    comparisons = aligned = 0
    minimum = len(DATES)
    for i, j in combinations(range(len(paths)), 2):
        p, q = paths[i], paths[j]
        a, b = words[i], words[j]
        n = len(a)
        r = 0
        exp = 0
        lengths = []
        for t in reversed(range(n)):
            if a[t] == b[t]:
                r += 1
                exp += a[t]
            else:
                r = exp = 0
            assert p[t] != q[t] and (p[t]-q[t]) % 2**exp == 0
            assert exp >= r
            lengths.append(r)
            aligned += 1
        runs = 0
        squares = mismatches = current = 0
        for t in range(n):
            if a[t] == b[t]:
                if not current:
                    runs += 1
                current += 1
                squares += 2*current-1
            else:
                current = 0
                mismatches += 1
        assert runs <= mismatches+1
        assert 2*sum(lengths) == squares+n-mismatches
        assert (n-mismatches)**2 <= runs*squares
        dist = sum(u != v for u, v in zip(probes[i], probes[j]))
        minimum = min(minimum, dist)
        comparisons += 1
    assert minimum >= 3
    return len(paths), comparisons, aligned, minimum


if __name__ == "__main__":
    print("one-sided maximal tests", maximal_test())
    print("paths, pairs, common-word tests, minimum answer distance", path_test())
