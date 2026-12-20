"""Exact word cells vs binary absorption for COLLISIONS.md, standard library."""
from collections import Counter
from itertools import product
from math import comb, factorial


def direct(m):
    # (C, C + 3**q] is the interval after multiplying both outputs by 2**m.
    # The trit address there is C mod 3**q. Sweep at each trit address.
    events = [[] for _ in range(3**m)]
    for word in product((0, 1), repeat=m):
        c = q = 0
        for i, bit in enumerate(word):
            if bit:
                c = 3*c + 2**i
                q += 1
        for z in range(c % 3**q, 3**m, 3**q):
            events[z].extend(((c, 1), (c + 3**q, -1)))
    counts = Counter()
    for row in events:
        previous = active = 0
        for pos, delta in sorted(row):
            if active and pos > previous:
                counts[active] += pos - previous
            active += delta
            previous = pos
        assert active == 0
    return counts


def endpoint(x, d, m):
    for _ in range(m):
        if x % 2:
            x = 3*x + 1
            d += 1
        x //= 2
    return x, d


def by_absorption(m):
    # Fix the largest gap D, the trit cell j of v and the binary launch x.
    # Count subsets containing both extremes. Combines all strict orders.
    scale = 6**m
    result = Counter({1: scale})
    for x in range(2**m):
        goal = endpoint(x, 0, m)
        levels = [0]
        for d in range(1, m + 1):
            cell = 3**(m-d)
            levels = [levels[j//3] for j in range(3**d)]
            for j in range(3**d):
                if endpoint(3**d*x - j, d, m) == goal:
                    for r in range(2, 5):
                        result[r] += cell * factorial(r) * comb(levels[j], r-2)
                    levels[j] += 1
    return result


def main():
    for m in range(1, 9):
        counts, target = direct(m), by_absorption(m)
        for r in range(1, 5):
            falling = sum(n*factorial(r)*comb(k, r) for k, n in counts.items())
            assert falling == target[r], (m, r, falling, target[r])
        print(m, dict(sorted(counts.items())))
    print("All four factorial integrals agree through m=8.")


if __name__ == "__main__":
    main()
