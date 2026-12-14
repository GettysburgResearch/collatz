"""Finite checks for LOSS.md. Requires only Python 3.10 or later.

Path probabilities, clipped exponentials, flows, likelihood ratios and
the two maximal probability inequalities are tested with fractions.
Only the entropy and logarithm comparisons use floating point.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import fsum, log, log2, prod


def factor(e):
    return F(2, 3**e)


def orbit(x, m):
    states = [x]
    for _ in range(m):
        x = (x if x % 2 == 0 else 3*x + 1) // 2
        states.append(x)
    return states


def exp_scores(w):
    """Return 2 to the powers D and Omega_1, the latter by masks."""
    prefix = p = F(1)
    for e in w:
        p *= factor(e)
        prefix = max(prefix, p)
    best = F(1)
    for mask in product((False, True), repeat=len(w)):
        value = F(1)
        for i, take in enumerate(mask):
            if take:
                value *= factor(w[i])
                if i == 0 or not mask[i-1]:
                    value /= 2
        best = max(best, value)
    return prefix, best


def check_max(tails):
    """Check crossing probability at every attained threshold."""
    mass = F(0)
    for threshold in sorted(tails, reverse=True):
        mass += tails[threshold]
        assert threshold * mass <= 1
    assert mass == 1


def check(m, n):
    words = {w: exp_scores(w) for w in product((0, 1), repeat=m)}
    factors = [1 + (x*x + 13*x + 1) % 31 for x in range(1, n+1)]
    total = sum(factors)
    state, exponential = Counter(), Counter()
    edge, before, after = Counter(), Counter(), Counter()
    overflow = defaultdict(float)
    original = set()
    for x, weight in enumerate(factors, start=1):
        p = F(weight, total)
        states = orbit(x, m)
        w = tuple(y % 2 for y in states[:-1])
        v = states[-1] % 3**m
        original.add((v, w))
        u = bill = F(1)
        for j, e in enumerate(reversed(w)):
            nxt = ((2*v-e) // 3**e) % 3**(m-j-1)
            assert (2*v-e) % 3**e == 0
            assert nxt == states[m-j-1] % 3**(m-j-1)
            point, g = (j, v), (j, v, e, nxt)
            state[point] += p
            exponential[point] += p*u
            edge[g] += p
            before[g] += p*u
            amount = max(F(1), u*factor(e)/2)
            bill *= amount
            overflow[g] += float(p)*log2(amount)
            u = min(F(2), max(F(1), u*factor(e)))
            after[g] += p*u
            v = nxt
        assert bill == words[w][1] and v == 0
        state[m, v] += p
        exponential[m, v] += p*u

    z = {s: exponential[s]/p for s, p in state.items()}
    A, B = {}, {}
    outgoing = defaultdict(list)
    check_a, check_b = Counter(), Counter()
    for g, p in edge.items():
        j, v, e, u = g
        source, target = (j, v), (j+1, u)
        outgoing[source].append(g)
        A[g] = before[g]/p/z[source]
        B[g] = after[g]/p/z[target]
        check_a[source] += p*A[g]
        check_b[target] += p*B[g]
        lhs = log(factor(e))
        rhs = (log(z[target]) - log(z[source]) + log(B[g]) - log(A[g])
               + 2*log(2)*overflow[g]/float(p))
        assert lhs <= rhs + 1e-12
    assert check_a == Counter({s: p for s, p in state.items() if s[0] < m})
    assert check_b == Counter({s: p for s, p in state.items() if s[0] > 0})

    # Enumerate the recombined law. Paths can occur here that were absent
    # from the original distribution.
    tails_a, tails_b, recombined = Counter(), Counter(), Counter()
    costs = []
    new_words = 0

    def visit(j, v, root, p, path):
        nonlocal new_words
        if j < m:
            for g in outgoing[j, v]:
                prob = p * edge[g]/state[j, v]
                recombined[g] += prob
                visit(j+1, g[-1], root, prob, path+[g])
            return
        w = tuple(g[2] for g in reversed(path))
        new_words += (root, w) not in original
        q, offset = 0, 0
        for i, e in enumerate(w):
            q += e
            offset = 3**e*offset + e*2**i
        assert (2**m*root-offset) % 3**q == 0
        ma = max(prod(A[g] for g in path[:i]) for i in range(m+1))
        mb = max(prod(B[g] for g in path[i:]) for i in range(m+1))
        tails_a[ma] += p
        tails_b[mb] += p
        costs.append((float(p), -log2(p/state[0, root]), log2(words[w][0])))

    for (j, v), p in state.items():
        if j == 0:
            visit(0, v, v, p, [])
    assert recombined == edge and new_words > 0
    check_max(tails_a)
    check_max(tails_b)
    cost = fsum(-float(p)*log2(p/state[g[:2]]) for g, p in edge.items())
    d = fsum(p*d for p, _, d in costs)
    assert abs(cost - fsum(p*h for p, h, _ in costs)) < 1e-10
    assert cost <= 3*log2(m+1)+1+d
    kl = fsum(-float(p)*log(A[g]) for g, p in edge.items())
    assert kl <= log(2)**2*cost + 1e-12
    assert d <= 1 + (2+kl)/log(2) + 2*fsum(overflow.values())
    print(f"m={m}  original={len(original)}  added={new_words}"
          f"  label_bits={cost:.6f}  drawdown={d:.6f}")


if __name__ == "__main__":
    check(5, 300)
    check(8, 900)

