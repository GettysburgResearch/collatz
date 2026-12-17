#!/usr/bin/env python3
"""Integer and rational audits for SYMBOLIC.md and SLOPES.md."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import gcd


def det_terms(exps, cols):
    """Sparse determinant of the matrix with entries z**exps[i+j]."""
    n = len(cols)
    out = defaultdict(int)
    for p in permutations(range(n)):
        sign = (-1) ** sum(a > b for i, a in enumerate(p) for b in p[i + 1:])
        out[sum(exps[i + cols[j]] for i, j in enumerate(p))] += sign
    return {k: v for k, v in out.items() if v}


def determinant_audit():
    count = 0
    for r in range(1, 7):
        a = [0, 1, 1, 2, 3, 3, 5][r]
        assert gcd(a, r) == 1
        L = 6 * r + 1
        s = L - 2 * r + 1
        q = [a * i // r for i in range(L)]
        D = det_terms(q, list(range(r)))
        assert D
        for k in range(1, r + 1):
            for chosen in combinations(range(r), k):
                # The companion T^r-z^a sends column j to a multiple
                # of column (j+s) mod r after s steps.
                rows = [(j + s) % r for j in chosen]
                delta = sum((j + s) // r * a for j in chosen)
                cols = list(range(r))
                for i, j in zip(sorted(rows), chosen):
                    cols[i] = j + s
                H = det_terms(q, cols)
                sign = (-1) ** sum(x > y for i, x in enumerate(rows) for y in rows[i + 1:])
                assert H == {p + delta: sign * c for p, c in D.items()}
                for p in H:
                    assert 0 <= a * (r * (r - 1) + s * k + sum(chosen) - sum(rows)) - r * p <= r * (r - 1)
                count += 1
    return count


def short_clock(x, limit):
    out = [0]
    for _ in range(limit):
        e = x % 2
        out.append(out[-1] + e)
        x = (x * 3**e + e) // 2
    return out


def qlog(l):
    q = 0
    while 3 ** (q + 1) <= 2**l:
        q += 1
    return q


def transfer_audit():
    cases = 0
    for x in range(1, 501):
        q = short_clock(x, 15)
        for i in range(8):
            for l in range(1, 8):
                # 3^{Q_{i+l} - rho*(i+l)}
                height = Q(3**q[i + l], 2**(i + l))
                shifts = [j for j in range(1, 8)
                          if Q(2**j, 3**qlog(j)) // Q(1, 3)
                          == Q(2**l, 3**qlog(l)) // Q(1, 3)]
                delta = [q[i + j] - qlog(j) for j in shifts]
                assert height > 0
                if len(shifts) < 2 or max(delta) - min(delta) > 1:
                    continue
                for z in [Q(2), Q(7, 3), Q(-5)]:
                    for e in delta:
                        v = e - min(delta)
                        assert z**v == 1 + (z - 1) * (Q(1, 3)**v - 1) / (Q(1, 3) - 1)
                cases += 1
    return cases


def paired_terms():
    # Synthetic cancellations at omega*z^(5/8), omega^8=1.
    slope = Q(5, 8)
    plus = [1, 3, 6, 7]
    minus = [j + 8 * n for j, n in zip(plus, [1, 3, 2, 4])]
    for b in range(1, 40):
        for a in range(1, b + 1):
            test = Q(a, b)
            u = defaultdict(int)
            du = defaultdict(int)
            for sign, terms in [(1, plus), (-1, minus)]:
                for j in terms:
                    exponent = test * j - int(slope * j)
                    u[exponent] += sign
                    du[exponent] += sign * j
            if all(v == 0 for v in u.values()):
                assert test == slope
                assert all(v != 0 for v in du.values())
            else:
                assert test != slope
    assert gcd(*(i - j for i, j in zip(minus, plus))) == 8


def frequency_audit():
    # Frequencies are angles modulo one. An order-m group has omega^b
    # of exact order m. Include a multiplicity >1 for each larger example.
    for b in range(1, 8):
        for d in range(1, 8):
            x = {Q(j, 3 * b): 2 for j in range(3 * b) if j % 3}
            y = {Q(j, 4 * d): 3 for j in range(4 * d) if j % 2}
            costs = defaultdict(int)
            for a, u in x.items():
                for c, v in y.items():
                    w = (a + c) % 1
                    costs[w] = max(costs[w], u + v - 1)
            assert sum(costs.values()) * gcd(b, d) <= sum(x.values()) * sum(y.values())


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print("Laurent minor checks:", determinant_audit())
    print("Rows with binary rank transfer:", transfer_audit())
    paired_terms()
    frequency_audit()
    print("Paired exponents and product-frequency costs passed.")
