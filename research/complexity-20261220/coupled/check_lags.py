"""Small exact checks for LAGS.md. No analytic comparison is certified."""

from collections import Counter
from fractions import Fraction


def require(value):
    if not value:
        raise AssertionError("lag check failed")


def trajectory(x, k):
    path = [x]
    for _ in range(k):
        x = (3 * x + 1) // 2 if x % 2 else x // 2
        path.append(x)
    return path


def lags_square(a, b):
    return {i - j for i, x in enumerate(a) for j, y in enumerate(b) if x == y}


def lags_edge(a, b):
    k = len(a) - 1
    return {k - i for i, y in enumerate(b) if y == a[k]} | {
        i - k for i, x in enumerate(a) if x == b[k]
    }


def finite():
    counts = Counter()
    for n in range(2, 10):
        k = 5 * n
        paths = {x: trajectory(x, k) for x in range(2**n, 2 ** (n + 1))}
        for x, a in paths.items():
            for bit in range((n + 2) // 3, (2 * n) // 3 + 1):
                b = paths[x ^ (1 << bit)]
                lags = lags_edge(a, b)
                require(lags == lags_square(a, b))
                require((0 in lags) == (a[-1] == b[-1]))
                if 1 in a and 1 in b:
                    parity = (a.index(1) - b.index(1)) % 2
                    require(all(h % 2 == parity for h in lags))
                    require(min(map(abs, lags)) == parity)
                distance = min(map(abs, lags), default=None)
                counts["none" if distance is None else min(distance, 2)] += 1
    print("finite (0, 1, at least 2 finite, none):",
          *(counts[key] for key in (0, 1, 2, "none")))


def mixture():
    # Formal finite mixtures only. These lengths are not Collatz witnesses.
    C = Fraction(13, 24)
    for lengths in ((2,), (2, 5, 5, 12, None, None), (2, None), (2, 7, 8)):
        masses = [Fraction(i + 1, sum(range(1, len(lengths) + 1)))
                  for i in range(len(lengths))]
        limit = max(length for length in lengths if length)
        s = Counter()
        r = Counter()
        by_period = Counter()
        squares = Counter()
        some = far = escaped = 0
        for L, p in zip(lengths, masses):
            some += C * p + (1 - C) * p**2
            if L is None:
                s[0] += C * p
                r[0] += C * p
                escaped += p**2
                far += (1 - C) * p**2
                continue
            by_period[L] += p
            squares[L] += p**2
            for residue in range(L):
                weight = (1 - C) * p**2 / L + C * p * (residue == 0)
                for h in range(residue, limit + 1, L):
                    s[h] += weight
                r[residue] += weight
                if min(residue, L - residue) > 1:
                    far += weight
        require(s[0] - s[1] == C)
        require((s[2] - s[1]) / C == masses[0])
        require(far == (1 - C) * (escaped + sum(
            B * (1 - Fraction(3, j)) for j, B in squares.items() if j > 2)))
        require((2 * (s[0] - C) == some - C) == (lengths == (2,)))
        recovered = {}
        for h in range(2, limit + 1):
            recovered[h] = (s[h] - s[1]) / C - sum(
                recovered[d] for d in range(2, h) if h % d == 0)
            require(recovered[h] == by_period[h])
            require(h * (r[h - 1] - r[h]) / (1 - C) == squares[h])
    print("synthetic mixtures: 4")


if __name__ == "__main__":
    finite()
    mixture()
