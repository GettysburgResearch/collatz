"""Finite exact controls for Windows.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from itertools import combinations, product
from random import Random


def require(test):
    if not test:
        raise AssertionError("finite identity failed")


def rank(rows):
    """Rank over Q by integral row elimination."""
    pivots = {}
    for row in rows:
        for i in range(len(row)):
            a = row[i]
            if not a:
                continue
            if i not in pivots:
                pivots[i] = row
                break
            v = pivots[i]
            row = tuple(v[i] * x - a * y for x, y in zip(row, v))
    return len(pivots)


def check_intervals():
    rng = Random(12027)
    strict = 0
    for _ in range(500):
        n = rng.randrange(1, 8)
        v = [rng.choice([(1, 0, 0), (0, 1, 0), (0, 0, 1),
                         (1, 1, 0), (1, 1, 1), (1, -1, 0)]) for _ in range(n)]
        lo = [rng.randrange(-4, 5) for _ in v]
        hi = [rng.randrange(a, 6) for a in lo]
        d = rank(v)
        bases = [B for B in combinations(range(n), d)
                 if rank([v[i] for i in B]) == d]
        space = max(sum(hi[i] for i in B) for B in bases)
        space -= min(sum(lo[i] for i in B) for B in bases)
        active = both = 0
        for t in range(min(lo), max(hi)):
            # Integrate on [t,t+1), ignoring endpoints.
            active += rank([x for i, x in enumerate(v) if lo[i] <= t < hi[i]])
            both += rank([x for i, x in enumerate(v) if lo[i] <= t])
            both += rank([x for i, x in enumerate(v) if hi[i] > t]) - d
        require(space == both and space >= active)
        strict += int(space > active)
    require(0 < strict < 500)
    print(f"500 rank tests, {strict} strict inequalities")


def iterate(z, word):
    for e in word:
        require((z.numerator - e * z.denominator) % 2 == 0)
        z = (3**e * z + e) / 2
    return z


def check_periodic():
    count = 0
    for d in range(1, 9):
        for w in product(range(2), repeat=d):
            c = 0
            for j, e in enumerate(w):
                c = 3**e * c + e * 2**j
            z = F(c, 2**d - 3**sum(w))
            require(z.denominator % 2 == 1)
            require(iterate(z, 2 * w) == z)
            count += 1
    print(f"{count} periodic witnesses")


def check_copies():
    count = overlaps = recursive = 0
    for initial in range(1, 4097):
        xs, qs = [], []
        x, q = initial, 0
        while len(xs) < 64 and x not in xs:
            xs.append(x)
            qs.append(q)
            e = x % 2
            x, q = (3**e * x + e) // 2, q + e
        n = len(xs)
        xs.append(x)
        qs.append(q)
        M = [F(1 << t, 3**r) for t, r in enumerate(qs)]
        U = [m * x for m, x in zip(M, xs)]
        bits = tuple(x % 2 for x in xs)
        for width in (3, 6, 11):
            words = {}
            for i in range(n - width + 1):
                words.setdefault(bits[i:i + width], []).append(i)
            dest = set()
            edges = {}
            old = n - width + 1 - len(words)
            for starts in words.values():
                a = min(starts, key=xs.__getitem__)
                for b in starts:
                    if a == b:
                        continue
                    require((xs[b] - xs[a]) % (1 << width) == 0 and xs[b] > xs[a])
                    count += 1
                    overlaps += int(abs(a - b) < width)
                    r = M[b] / M[a]
                    require(U[b + width] - U[b] == r * (U[a + width] - U[a]))
                    dest.update(range(b, b + width))
                    for t in range(width):
                        edges.setdefault(b + t, (a + t, r))
            if old > 0:
                require(len(dest) >= old + width - 1)
            # Unfold one symbol at a time, allowing reference intervals to overlap.
            for t in dest:
                j, scale, steps = t, F(1), 0
                while j in edges:
                    i, r = edges[j]
                    require(xs[i] < xs[j])
                    j, scale, steps = i, scale * r, steps + 1
                require(U[t + 1] - U[t] == scale * (U[j + 1] - U[j]))
                recursive += int(steps > 1)
    require(overlaps and recursive)
    print(f"{count} copies, {overlaps} overlapping, {recursive} multi-edge lookups")


if __name__ == "__main__":
    check_intervals()
    check_periodic()
    check_copies()
