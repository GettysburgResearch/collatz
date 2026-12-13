"""Finite arithmetic controls for JETS. The moment inequalities are asymptotic."""
from collections import Counter
from itertools import combinations, product
from math import comb


def require(test):
    if not test:
        raise AssertionError("Taylor block control failed")


def vectors(r, d):
    mon = [(a, n - a) for n in range(r + 1) for a in range(n + 1)]
    loc = {m: i for i, m in enumerate(mon)}

    def apply(v, prime, pos):
        return tuple((prime * val + (v[loc[pos(a, b)]] if a + b < r else 0)) % d
                     for val, (a, b) in zip(v, mon))

    def transform(v, u, w):
        for _ in range(u):
            v = apply(v, 2, lambda a, b: (a + 1, b))
        for _ in range(w):
            v = apply(v, 3, lambda a, b: (a, b + 1))
        return v

    def jet(bits):
        s = [i for i, bit in enumerate(bits) if bit == 1]
        return tuple(sum((comb(i, a) * pow(2, i - a, d) *
                          comb(j, b) * pow(3, j - b, d))
                         for j, i in enumerate(reversed(s))
                         if i >= a and j >= b) % d for a, b in mon)

    return mon, transform, jet


def swaps(r):
    d = 35
    mon, transform, jet = vectors(r, d)
    n = 2 * ((3 * r + 3) // 2)
    count = 0
    for i, j in product(range(r + 1), repeat=2):
        start = r + i
        for before in combinations(range(start), r - j):
            for after in combinations(range(start + 2, n), j):
                left = tuple(int(k in before + (start,) + after) for k in range(n))
                right = tuple(int(k in before + (start + 1,) + after) for k in range(n))
                delta = tuple((x - y) % d for x, y in zip(jet(right), jet(left)))
                for u in range(len(mon)):
                    e = tuple(int(k == u) for k in range(len(mon)))
                    v = transform(e, start, j)
                    require(delta[u] == (transform(v, 1, 0)[0] - v[0]) % d)
                count += 1
    return count


def fibres(r, d, clocks):
    mon, transform, _ = vectors(r, d)
    j = len(mon)
    nn = 2 * ((3 * r + 3) // 2)
    length = len(clocks[0])
    total_u = nn * (length - 1)
    # Reparameterize the joint initial vector by U^total_u, a bijection.
    # Use g(0)=1 and g(x)=1/2 otherwise, with nonnegative Fourier coefficients.
    left = 0
    scalar = 0
    upper = []
    for c in clocks:
        require(len(c) == length and sum(c) == sum(clocks[0]))
        prefix = 0
        for i, v in enumerate(c):
            upper.append((total_u - nn * i, prefix))
            prefix += v
    states = tuple(product(range(d), repeat=j))
    require(len({transform(v, total_u, 0) for v in states}) == d ** j)
    # Precompute the triangular maps on basis elements only.
    maps = []
    for a, b in upper:
        cols = []
        for i in range(j):
            p = tuple(int(k == i) for k in range(j))
            col = transform(p, a, b)
            require(col[i] == (pow(2, a, d) * pow(3, b, d)) % d)
            require(not any(col[i+1:]))
            cols.append(col)
        maps.append(tuple(zip(*cols)))
    for z in states:
        # Count each zero without rescaling, using the maps at every site.
        power = 0
        for mat in maps:
            for row in mat:
                power += int(sum(a * b for a, b in zip(row, z)) % d == 0)
        left += 1 << power
    for x in range(d):
        scalar += 1 << sum((pow(2, a, d) * pow(3, b, d) * x) % d == 0
                           for a, b in upper)
    require(left <= scalar ** j)
    require((r == 0) == (left == scalar ** j))
    return len(states)


def ballot(n):
    # Check the polynomial-size interval for one-sided words at every weight.
    ways = Counter()
    for word in product((0, 1), repeat=n):
        h = sum(word)
        q = 0
        c = 0
        good = True
        for i, bit in enumerate(word):
            if bit:
                q += 1
                c = 3 * c + 2 ** i
            good &= q * n >= h * (i + 1)
        if good:
            require(c <= n * max(2 ** n, 3 ** h))
            ways[h] += 1
    for h in range(n + 1):
        require(n * ways[h] >= comb(n, h))
    return 2 ** n


if __name__ == "__main__":
    pairs = sum(swaps(r) for r in range(4))
    paths = ((1, 0, 2), (2, 1, 0))
    cells = sum(fibres(r, d, paths) for r, d in ((0, 35), (1, 5), (1, 7), (2, 5)))
    words = sum(ballot(n) for n in range(1, 15))
    print(f"Taylor jets: {pairs} swaps, {cells} frequency cells, {words} ballot words")
