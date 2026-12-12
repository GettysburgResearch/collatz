"""Finite controls for PRESSURE and MERGERS. No asymptotic assertions."""

from fractions import Fraction as Q
from itertools import product


def log_bounds(x):
    """Enclose the natural log by truncating 2 atanh((x-1)/(x+1))."""
    u = (x - 1) / (x + 1)
    a, r = Q(0), u
    for i in range(28):
        a += 2 * r / (2*i+1)
        r *= u*u
    error = 2 * abs(r) / (57*(1-u*u))
    return a-error, a+error


def check_tangents():
    for b, p in [(Q(565, 1000), Q(50349, 100000)),
                 (Q(55, 100), Q(50332, 100000))]:
        # Compare J_p(b) and E_b after multiplying both by log(2).
        d = log_bounds(Q(2))[1]
        lhs = -(1-b) * log_bounds(1-p)[1] - b * log_bounds(3*p)[1]
        h = -b * log_bounds(b)[0] - (1-b) * log_bounds(1-b)[0]
        rhs = (1-b*log_bounds(Q(3))[0]/d) * h
        assert lhs > rhs
        if b == Q(565, 1000):
            assert lhs > d*Q(103222, 10**6)
            assert rhs < log_bounds(Q(2))[0] * Q(103219, 10**6)



def log2_bounds(x):
    a, b = log_bounds(x)
    l, h = log_bounds(Q(2))
    choices = (a/l, a/h, b/l, b/h)
    return min(choices), max(choices)


def check_dual():
    """Check (3) of TWO_ENTROPIES by two tangents, with rational logs."""
    gamma = log2_bounds(Q(3))[0]
    alpha_bound = Q(".63093")
    assert gamma * alpha_bound > 1
    for row in [(".54", ".50616", ".30676", ".049535", ".5232123"),
                (".55", ".50600", ".2228", ".04692", ".5269413")]:
        beta, p, c, d, w = map(Q, row)
        g = 1 - gamma*beta

        def tangent_upper(a, u):
            return -u*log2_bounds(a)[0] - (1-u)*log2_bounds(1-a)[0]

        def j_lower(u):
            return -u*log2_bounds(3*p)[1] - (1-u)*log2_bounds(1-p)[1]

        # J_p(alpha)<0 using alpha >= .63092 and negative slope.
        v = Q(".63092")
        assert v*log2_bounds(Q(3))[1] < 1
        assert v*log2_bounds(3*p)[0] + (1-v)*log2_bounds(1-p)[0] > 0
        for u in [Q(0), alpha_bound]:
            low = (g+c)*tangent_upper(w, u) - c*gamma*u
            high = g*tangent_upper(alpha_bound, u)
            assert max(low, high) - c*j_lower(u) + d*(u-beta) < j_lower(beta) - Q(1, 10**7)


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def check_excursions():
    count = 0
    for a, b in [(11, 20), (113, 200), (22, 35)]:
        for x in range(1, 2049):
            path = [x]
            for _ in range(14):
                path.append(step(path[-1]))
            starts, highest = [], 0
            for t in range(1, 15):
                if path[t-1] & 1:
                    starts.append(t-1)
                score = a*t - b*len(starts)
                if score <= highest:
                    continue
                highest = score
                edges = starts + [t]
                i = 0
                while i < len(starts):
                    j = i + 1
                    while a*(edges[j]-edges[i]) <= b*(j-i):
                        j += 1
                    s, length = edges[j] - edges[i], j - i
                    core = b*length//a + 1
                    assert core <= s and edges[j-1] < edges[i] + core
                    assert path[edges[i]+core] == (path[edges[j]] << (s-core))
                    q = 0
                    for h in range(core):
                        assert q*b >= a*h
                        q += path[edges[i]+h] & 1
                    assert q == length
                    i = j
                    count += 1
    assert count
    return count


def check_resonance():
    """Check the comparison of multipliers at the first equal grade."""
    catches = 0
    for x, u in product(range(1, 1024, 2), range(1, 5)):
        for c in range(0, 3**u+1, 2):
            y = 3**u*x+c
            v, w, qv, qw = x, y, [0], [0]
            for j in range(1, 11):
                qv.append(qv[-1] + (v & 1))
                qw.append(qw[-1] + (w & 1))
                v, w = step(v), step(w)
                if u + qw[-1] != qv[-1]:
                    continue
                for i in range(j + 1):
                    assert qw[-1] - qw[i] <= qv[-1] - qv[i]
                assert abs(w-v)*(2**j) <= 2*sum(
                    2**i * 3**(qv[-1]-qv[i]) for i in range(j+1))
                catches += 1
                break
    assert catches
    return catches


if __name__ == "__main__":
    check_tangents()
    check_dual()
    print("Tangent enclosures passed")
    print("Verified strict pieces:", check_excursions())
    print("Compared suffix multipliers at catches:", check_resonance())
