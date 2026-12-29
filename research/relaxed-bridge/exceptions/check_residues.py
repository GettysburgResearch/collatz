"""Finite checks for Residues and Coefficient, using the Python standard library."""

from collections import defaultdict, deque
from fractions import Fraction as F
from math import ceil, gcd, lcm, log2


def log_bounds(a):
    # atanh expansion with a geometric bound on the omitted terms
    a = F(a)
    x = (a - 1) / (a + 1)
    assert abs(x) <= F(1, 2)
    r = 2 * sum(x**j / j for j in range(1, 100, 2))
    err = 2 * abs(x)**101 / (101 * (1 - x*x))
    return r - err, r + err


def coefficient_limits():
    l2, h2 = log_bounds(2)
    l3, h3 = log_bounds(3)

    def estimates(a):
        x, X = log_bounds(a)
        y, Y = log_bounds(a - 1)
        lo = a*x - (a - 1)*Y - h3
        hi = a*X - (a - 1)*y - l3
        return lo, hi, a*l2 - h3, a*h2 - l3

    lower = F("1.64179412077248036")
    upper = F("1.64179412077248037")
    assert estimates(lower)[1] < 0 < estimates(upper)[0]
    assert F("0.60908976792") < 1/upper < 1/lower < F("0.60908976793")
    assert F("41.67764765565") < upper / estimates(upper)[3]
    assert lower / estimates(lower)[2] < F("41.67764765566")
    assert F("67.06307639384") < (upper+1) / estimates(upper)[3]
    assert (lower+1) / estimates(lower)[2] < F("67.06307639385")
    for row in ["1.642 41.53 66.82 .0048", "1.644 40.17 64.61 .0505",
                "1.65 36.6 58.78 .17", "1.70 21.31 33.86 .666"]:
        a, c, full, e = map(F, row.split())
        lo, _, gmin, gmax = estimates(a)
        assert gmin > 0 and a > c*gmax and a+1 > full*gmax
        assert lo > e*gmax


def split(m, prime):
    a = 0
    while m % prime == 0:
        a += 1
        m //= prime
    return a, m


def params(M, s):
    m, odd = split(M, 2)
    v, q = split(odd, 3)
    p = 0
    target = s
    for _ in range(m):
        p += target % 2
        target = ((3 * target + 1) if target % 2 else target) // 2
    d = next(i for i in range(1, q + 1) if pow(2, i, q) == 1 % q)
    r = 1 + max(p + v, split(d, 3)[0])
    return m, p, q, r, lcm(2 * 3**(r - 1), d), target


def graph(r, q, L):
    P = 3**r
    assert (pow(2, L, 3*P) - 1) % P == 0
    assert pow(2, L, 3*P) != 1
    edges = defaultdict(list)
    reversed_edges = defaultdict(list)
    # The three possible lifts are also an exact enumeration of
    # the permitted top trits for a given label.
    for x in range(1, P):
        if x % 3 == 0:
            continue
        for g in range(1, L + 1):
            if (x << g) % 3 != 1:
                continue
            Y = {(((x << (g + k*L)) - 1) // 3) % P for k in range(3)}
            assert len(Y) == 3 and len({y % (P//3) for y in Y}) == 1
            for t in range(q):
                a = (x, t)
                bq = ((t << g) - 1) * pow(3, -1, q) % q
                for y in Y:
                    if y % 3:
                        b = (y, bq)
                        edges[a].append((g, b))
                        reversed_edges[b].append((g, a))
    root = (1, 1 % q)

    def explore(adj):
        seen = {root: []}
        todo = deque([root])
        while todo:
            a = todo.popleft()
            for g, b in adj[a]:
                if b not in seen:
                    seen[b] = seen[a] + [(a, g, b)]
                    todo.append(b)
        assert len(seen) == 2 * (P//3) * q
        return seen

    return explore(edges), explore(reversed_edges)


def verify_placement(M, s, z, graphs):
    assert 0 <= s < M and gcd(z, 6) == 1
    m, p, q, r, L, target = params(M, s)
    P = 3**r
    key = r, q, L
    if key not in graphs:
        graphs[key] = graph(*key)
    starts, ends = graphs[key]
    preterminal = ((1 + 3*target) * pow(4, -1, P) % P,
                   (1 + 3*target) * pow(4, -1, q) % q)
    root = (1, 1 % q)
    left = [(b, g, a) for a, g, b in reversed(ends[z % P, z % q])]
    right = starts[preterminal]
    # Floating-point numbers only propose a loop count and label.
    # The realized trajectory, congruence and size are checked exactly.
    gamma = log2(3)
    R = m - p*gamma + sum(g - gamma for _, g, _ in left + right) + 2 - gamma
    D = (m+12+3*L) * (len(left) + len(right) + 3*L + 5)
    loops = ceil(((D + .25 - R) % L) / (2 - gamma))
    route = left + [(root, 2, root)]*loops + right
    a = z
    gaps = []
    for start, g, end in route:
        assert start == (a % P, a % q)
        for h in range(m+12, m+12+3*L):
            if (h-g) % L:
                continue
            u, rem = divmod((a << h) - 1, 3)
            if not rem and (u % P, u % q) == end:
                gaps.append(h)
                a = u
                break
        else:
            raise AssertionError("no lift")
    base = m + sum(gaps) + 2 - (p+len(gaps)+1)*gamma
    last = 2 + L*ceil((D+.25-base)/L)
    assert last >= m+12
    gaps.append(last)
    u, rem = divmod((a << last) - 1, 3)
    assert not rem
    v, rem = divmod(u - target, 3**p)
    w = s + (v << m)
    assert not rem and w % M == s and z << D <= w < z << (D+1)
    for _ in range(m):
        w = ((3*w+1) if w % 2 else w) // 2
    assert w == u
    for g in reversed(gaps):
        assert w % 2 and ((3*w+1) & ((1 << g) - 1)) == 0
        w = (3*w+1) >> g
    assert w == z
    return len(gaps)


if __name__ == "__main__":
    coefficient_limits()
    graphs = {}
    mods = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
            18, 19, 21, 25, 28, 35, 37, 55, 91]
    trials = letters = 0
    for M in mods:
        for s in sorted({0, 1 % M, M//2, M-1}):
            for z in [1, 5, 49]:
                letters += verify_placement(M, s, z, graphs)
                trials += 1
    print(f"coefficient intervals, {len(graphs)} graphs, "
          f"{trials} octave placements, {letters} odd inverse letters")
