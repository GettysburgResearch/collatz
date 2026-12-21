"""Finite exact replays for GREEN, ORDINARY and CLOCK. Standard library only.

The optional finite-period table uses floating point. Neither experiment
certifies an infinite-time or limiting assertion.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import log, isclose, fsum
import argparse


def address(gs):
    """Return the integer numerator, total clock and ternary residue."""
    value, clock = 0, 0
    for i, g in enumerate(gs):
        value = (value << g) + 3**i
        clock += g
    modulus = 3**len(gs)
    return value, clock, value * pow(2, -clock, modulus) % modulus


def forward(x, depth):
    gs = []
    for _ in range(depth):
        assert x > 0 and x % 2
        z = 3 * x + 1
        g = (z & -z).bit_length() - 1
        gs.append(g)
        x = z >> g
    return x, tuple(reversed(gs))


def bounded_clock(limit):
    """Check all positive-gap words of total clock at most limit."""
    n = 0
    for t in range(1, limit + 1):
        for d in range(1, t + 1):
            codes = set()
            for cuts in combinations(range(1, t), d - 1):
                gs = tuple(b-a for a, b in zip((0,) + cuts, cuts + (t,)))
                z, c, r = address(gs)
                assert c == t
                code = r, z // 3**d
                assert code not in codes
                codes.add(code)
                # Realize the word twice on the original positive map.
                y = r if r % 2 else r + 3**d
                for dst in (y, y + 2 * 3**d):
                    x, rem = divmod((dst << t) - z, 3**d)
                    assert rem == 0 and forward(x, d) == (dst, gs)
                    assert F(3**d, 2**t)**2 == 3**d * F(3**d, 4**t)
                n += 1
    assert n == 2**limit - 1
    print("Clock through", limit, "words", n, "forward replays", 2*n)


def periodic(prev, exact):
    """Regroup the geometric sum at g=1. Close the cycle under y -> 2y."""
    one = F(1) if exact else 1.0
    size = len(prev) * 3
    modulus = 2 * len(prev)
    h = [one*0] * size
    y = 1
    for turn in range(2):
        for i in range(modulus):
            parent = y
            y = (y + (y % 2) * size) // 2
            assert (y == 1) == (i == modulus-1)
            h[y] = h[parent] / 4
            if y % 3 == 2:
                h[y] += 9 * prev[((2*y-1)//3) % len(prev)] / 4
        if turn == 0:
            h[1] /= 1 - one / 4**modulus if exact or modulus < 400 else 1.0
    return h


def exact_rows(depth):
    """Compare every trit ball to direct summation over a full gap period."""
    old = [F(1)]
    for d in range(1, depth+1):
        new = periodic(old, True)
        assert sum(new) == len(new)
        period = 2 * len(old)
        denom = 4**period - 1
        for y, weight in enumerate(new):
            u = y
            total = 0
            for _ in range(period):
                u = 2*u % len(new)
                total *= 4
                if u % 3 == 1:
                    total += 9*old[u//3]
            assert u == y and weight == F(total, denom)
        old = new
    print("Exact geometric gap rows through", depth, "trit classes", sum(3**j for j in range(1, depth+1)))


def entropy(counts):
    total = sum(counts)
    return -fsum((n/total)*log(n/total) for n in counts if n)


def lookahead(limit, depth):
    # An iid finite alphabet makes the chain identity exactly testable.
    E = [0.0]
    for n in range(1, depth+1):
        rows = [Counter() for _ in range(n+1)]
        for gs in product(range(1, limit+1), repeat=n):
            _, t, r = address(gs)
            for k in range(n+1):
                rows[k][r, gs[:k]] += 4**(limit*n-t)
        h = [entropy(row.values()) for row in rows]
        E.append(h[n]-h[0])
        for k in range(n+1):
            assert abs((h[k]-h[0]) - (E[n] - E[n-k])) < 1e-12
    print("Finite alphabet", limit, "posterior entropies", " ".join(f"{v:.6f}" for v in E))


def shortcut(x):
    return (x if x % 2 == 0 else 3*x + 1) // 2


def crt(d, t):
    # On one period, even selection by the *entire* finite inverse score
    # and residue leaves the future parity tapes exactly equiprobable.
    hist = defaultdict(Counter)
    for x in range(1, (3**d)*(2**t), 2):
        z = x
        parity = 0
        for j in range(t):
            parity += (z % 2) << j
            z = shortcut(z)
        hist[x % (3**d)][parity] += 1
    assert len(hist) == 3**d
    assert all(len(row) == 2**(t-1) and set(row.values()) == {1} for row in hist.values())
    print("CRT", 3**d, "trit classes x", 2**(t-1), "odd-start parity tapes")


def table(depth):
    h, G = [1.0], [1.0]
    print("d  u * P(sum_{k<=d} h_k > u) at u = 4, 8, 16, 32, 64")
    for d in range(1, depth+1):
        h = periodic(h, False)
        assert isclose(fsum(h), len(h), rel_tol=1e-11)
        G = [v + G[i % len(G)] for i, v in enumerate(h)]
        if d in (4, 6, 8, 10, 12, depth):
            print(d, *(f"{u*sum(v > u for v in G)/len(G):.5f}" for u in (4,8,16,32,64)))


def first_entries():
    """Compare saturated first-entry weights by forward and inverse searches."""
    count = 0
    for height in range(2, 151):
        expected = Counter()
        for start in range(1, height, 2):
            x, seen, gain = start, set(), F(1)
            while x < height and x not in seen:
                seen.add(x)
                x, (g,) = forward(x, 1)
                gain *= F(3, 2**g)
            if x >= height:
                assert 2*x < 3*height
                expected[x] += gain**2 / x**2
                count += 1

        def tree(y, seen):
            total = F(0)
            g = 1
            while (y << g)-1 < 3*height:
                x, rem = divmod((y << g)-1, 3)
                if rem == 0:
                    assert x > 0 and x not in seen
                    total += F(9, 4**g) * (1 + tree(x, seen | {x}))
                g += 1
            return total

        for y in range(height | 1, (3*height+1)//2, 2):
            assert expected[y] == tree(y, {y})/y**2
    print("First crossing comparison through height 150, counted launches", count)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--table", type=int, choices=range(1,15))
    args = parser.parse_args()
    bounded_clock(15)
    exact_rows(5)
    lookahead(4, 7)
    crt(5, 9)
    first_entries()
    m = log(9) - 4*log(4)/3
    print(f"1/m = {1/m:.10f}, bit fraction boundary = {1-log(3)/(25*m):.10f}")
    if args.table:
        table(args.table)


if __name__ == "__main__":
    main()
