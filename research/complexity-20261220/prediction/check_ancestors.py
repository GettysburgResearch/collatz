"""Exact finite diagnostics for the population approximation in ANCESTORS.

All incoming trajectories are followed through repetition. Restricted masks
are also reconstructed independently from endpoint congruences.
"""
from collections import Counter
from itertools import product


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def all_histories(limit):
    # Group inverse words by depth, count and ternary endpoint residue.
    # Only the largest additive numerator can beat a given word on a tie.
    history = {}
    for t in range(limit+1):
        for bits in product((0, 1), repeat=t):
            D = q = 0
            for i, b in enumerate(bits):
                D = (1+2*b)*D + (b << i)
                q += b
            m = 3**q
            residue = D * pow(2**t, -1, m) % m
            key = t, q, residue
            history[key] = max(history.get(key, -1), D)
    return history


def exact_row(n, r, K):
    assert n-r >= 2*K+2
    histories = all_histories(r+K)
    all_seen = set()
    restricted_min_count = {}
    masks = {}
    target = set()
    cnt = Counter()
    for X in range(1, 2**n):
        y = X
        q = 0
        positive = grows = True
        for t in range(1, r+1):
            q += y % 2
            y = step(y)
            positive &= 3**q > 2**t
            grows &= y > X
        cap = 3**(2*q) <= 3**K * 2**(2*r)
        if X >= 2**(n-1):
            real = grows and y not in all_seen
            cnt["growth"] += grows
            cnt["real"] += real
            if real and advance(X, n) % 2:
                cnt["odd"] += 1
            restricted = grows and restricted_min_count.get(y, n+1) > q+K
            tagged = positive
            if tagged:
                D = (y << r) - 3**q * X
                for l in range(r+K+1):
                    for u in range(min(q+K, l)+1):
                        E = histories.get((l, u, y % 3**u))
                        if E is None:
                            continue
                        lhs, rhs = 3**u << r, 3**q << l
                        if lhs > rhs or (lhs == rhs and E > D):
                            tagged = False
                            break
                    if not tagged:
                        break
            # Small examples could violate an asymptotic log-gap comparison.
            cnt["small_gap"] += restricted != tagged
            key = X % (2**r), X % (3**K)
            assert masks.setdefault(key, tagged and cap) == (tagged and cap)
            approximate = tagged and cap
            if approximate:
                assert y not in target
                target.add(y)
                cnt["mask"] += 1
                cnt["false_positive"] += not real
            cnt["false_negative"] += real and not approximate

        # No early stop at a previously seen state. The independent replay
        # checks convergence through the first repeated state for every X.
        y, q = X, 0
        seen = set()
        while y not in seen:
            seen.add(y)
            y = step(y)
        assert y in (1, 2)
        all_seen.update(seen)
        y = X
        for l in range(r+K+1):
            restricted_min_count[y] = min(q, restricted_min_count.get(y, n+1))
            q += y % 2
            y = step(y)

    assert cnt["real"] <= cnt["growth"]
    assert cnt["mask"]-cnt["false_positive"] == cnt["real"]-cnt["false_negative"]
    return tuple(cnt[name] for name in (
        "growth", "real", "odd", "mask", "false_positive", "false_negative", "small_gap"))


def advance(x, t):
    for _ in range(t):
        x = step(x)
    return x


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    print("n r K | growth global odd_on_global mask excess omitted finite_gap")
    expected = {
        (11, 5, 2): (128, 66, 34, 65, 15, 16, 0),
        (13, 7, 2): (416, 174, 82, 107, 27, 94, 0),
        (14, 6, 2): (1024, 449, 214, 171, 41, 319, 0),
        (14, 6, 3): (1024, 449, 214, 427, 45, 67, 0),
        (15, 9, 2): (1216, 426, 229, 108, 30, 348, 0),
    }
    for params, counts in expected.items():
        row = exact_row(*params)
        print(*params, "|", *row)
        assert row == counts
