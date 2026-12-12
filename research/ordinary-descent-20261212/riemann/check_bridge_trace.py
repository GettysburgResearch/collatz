"""Finite rational tests for BRIDGE_TRACE.md and POSITIVE_LIFT.md.

Includes all gap lengths for the finite trit likelihoods, using exact
period sums. The conditioning and infinite limiting estimates in the
notes are written proofs and are not inferred from the tests here.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


@lru_cache(None)
def trace_mod(d, y):
    """Unrestricted d-trit likelihood by summing a period of raw gaps."""
    if d == 0:
        return F(1)
    m = 3**d
    assert 0 <= y < m
    period = 2 * (m//3)
    value = F(0)
    for g in range(1, period+1):
        u = (2**g*y - 1) % m
        if u % 3 == 0:
            value += F(3, 2**g) * trace_mod(d-1, u//3)
    return value / (1 - F(1, 2**period))


def trace(d, y):
    return trace_mod(d, y % (3**d))


def exact_layers(depth):
    cases = 0
    for d in range(depth+1):
        assert sum(trace(d, y) for y in range(3**d)) == 3**d
        if d:
            for y in range(3**(d-1)):
                assert sum(trace(d, y+k*3**(d-1)) for k in range(3)) == 3*trace(d-1, y)
        for y in range(3**d):
            cases += 1
            if d == 0:
                continue
            rhs = trace(d, 2*y)/2
            if y % 3 == 2:
                rhs += F(3, 2) * trace(d-1, (2*y-1)//3)
            assert trace(d, y) == rhs
    return cases


def scales(word):
    """Physical order. The next odd endpoint is not part of the word."""
    A = [F(1)]
    beta = V = F(0)
    for bit in word:
        V += bit / (3*A[-1])
        beta = ((1+2*bit)*beta + bit)/2
        A.append(A[-1]*F(1+2*bit, 2))
        assert beta == A[-1]*V
    mod = 3**sum(word)
    r = beta.numerator * pow(beta.denominator, -1, mod) % mod
    return A, beta, V, r


def all_words(length):
    return product((0, 1), repeat=length)


def families(T):
    by_cell = defaultdict(list)
    for t in range(1, T+1):
        for tail in all_words(t-1):
            w = (1,) + tail
            A, _, V, r = scales(w)
            by_cell[sum(w), r, t].append((w, V, A))
    return by_cell


def weighted_count(cells):
    """Comparison with each fixed shorter alternative at p=2/3."""
    tested = 0
    p = F(2, 3)
    for (d, r, t), cell in cells.items():
        V = sorted(v for _, v, _ in cell)
        assert all(a+1 <= b for a, b in zip(V, V[1:]))
        for h in range(1, t-d+1):
            if (d, r, t-h) not in cells:
                continue
            for B in range(1, 4):
                n = sum(v < B*2**h for v in V)
                pw = p**d * (1-p)**(t-d)
                pv = p**d * (1-p)**(t-h-d)
                assert n*pw <= B*(2*(1-p))**h * pv
                tested += 1
    return tested


def survivors(cells, T, depth):
    # Check every suffix on every finite bridge in the stated box.
    # The probes use algebraic weights, not fitted asymptotic constants.
    probes = [(F(m, 2), j) for m in range(2, 9) for j in (0, 1)]
    bridges = violations = shorter = 0
    for (n, r, t), cell in cells.items():
        assert t <= T
        for w, _, A in cell:
            if min(A[1:]) <= 1:
                continue
            bridges += 1
            sites = [i for i, e in enumerate(w) if e] + [t]
            assert len(sites) == n+1
            ratios = [F(1)]
            for j, i in enumerate(sites[1:depth+1], 1):
                _, _, _, ri = scales(w[:i])
                ratios.append(trace(j, ri) / A[i])
                assert ratios[-1] >= ratios[-2]
            if n <= depth:
                assert ratios[-1] == trace(n, r)/A[-1]
            pending = set(probes)
            for d in range(1, n+1):
                i = sites[n-d]
                k = min(i, t-i)
                Aw, _, Vw, rw = scales(w[i:])
                assert Vw == sum(A[i]/(3*A[l]) for l in sites[n-d:n])
                assert Aw[-1] == A[-1]/A[i]
                assert rw == r % (3**d)
                # For this d the shortest legal length has maximal gain.
                # Such a length is at most that of the observed suffix.
                tv = next(l for l in range(d, t-i+1) if (d, rw, l) in cells)
                h = t-i-tv
                for M, j in pending.copy():
                    if Aw[-1]*2**h <= M / (1+k)**j:
                        continue
                    pending.remove((M, j))
                    for _, _, Av in cells[d, rw, tv]:
                        violations += 1
                        shorter += int(h > 0)
                        assert Av[-1] == Aw[-1]*2**h
                        assert Av[-1] <= F(3, 2)*M
                        assert min(Av) * (1+k)**j >= 1
                        assert max(Av[-1]/a for a in Av[1:]) <= M
    assert shorter > 0
    return bridges, violations, shorter


if __name__ == '__main__':
    layers, max_t = 5, 11
    print("Trit cylinders", exact_layers(layers))
    cells = families(max_t)
    print("Weighted comparisons", weighted_count(cells))
    print("Survivors, first violations, shorter witnesses",
          *survivors(cells, max_t, layers))
