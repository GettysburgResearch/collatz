"""Check signed raw-date alignment and delegate selection on exact finite paths."""

import json
import random
from collections import Counter
from fractions import Fraction


def demand(test, message):
    if not test:
        raise ValueError(message)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def counted_step(arm):
    n, q = arm
    return step(n), q + n % 2


def grade_power(q):
    return Fraction(3 ** max(0, q), 3 ** max(0, -q))


def endpoint_counts():
    counts = Counter()
    rng = random.Random(491706)
    for _ in range(96):
        y = [5]
        odd = [0]
        for _ in range(14):
            below = y[-1]
            legal = [e for e in range(1, 9) if (2**e * below - 1) % 3 == 0
                     and ((2**e * below - 1) // 3) % 3]
            e = rng.choice(legal)
            for k in range(1, e):
                y.append(2**k * below)
                odd.append(odd[-1])
            y.append((2**e * below - 1) // 3)
            odd.append(odd[-1] + 1)
        demand(all(step(y[t]) == y[t-1] for t in range(1, len(y))), "raw reverse construction")
        last = len(y) - 1
        L = Fraction(3**odd[last] * y[last], 2**last)
        for u in range(0, last, 3):
            v = -odd[u]
            Lb = Fraction(3**(odd[last] - odd[u]) * y[last], 2**(last-u))
            demand(Lb == 2**u * grade_power(v) * L, "wrong calibrated residual")
            for s in range(u, last + 1, 3):
                E1 = y[s] - 2**s * L / 3**odd[s]
                qb = odd[s] - odd[u]
                E2 = y[s] - 2**(s-u) * Lb / 3**qb
                g = odd[s] - qb + v
                demand(g == 0 and E1 == E2 >= 0, "aligned branch states")
                counts["aligned_raw_vertices"] += 1
            counts["exact_dyadic_ternary_calibrations"] += 1
    return counts


def cylinder_counts():
    counts = Counter()
    h, burn, left, right = 12, 3, 4, 8
    for base in range(2**h):
        # Every integer on this cylinder has these counted coincidences.
        x = base + 7 * 2**h
        native = (x, 0)
        original = [(3**g * x + d, g) for g in range(4) for d in range(-6, 7)]
        arms = original.copy()
        for _ in range(burn):
            arms = [counted_step(arm) for arm in arms]
            native = counted_step(native)
        representatives = list(dict.fromkeys(arms))
        order = sorted(set(arms), key=lambda a: a[1])
        edge_values = order.copy()
        first_tie = {arm: None for arm in representatives}
        delegates = {arm: arm for arm in representatives}
        all_tied = [False] * len(arms)
        for t in range(burn, h + 1):
            if left <= t <= right:
                for i, arm in enumerate(arms):
                    all_tied[i] |= arm[1] == native[1]
                for initial, arm in delegates.items():
                    if arm[1] == native[1] and first_tie[initial] is None:
                        first_tie[initial] = t
            if t == h:
                break
            native = counted_step(native)
            arms = [counted_step(arm) for arm in arms]
            edge_values = [counted_step(arm) for arm in edge_values]
            delegates = {key: counted_step(arm) for key, arm in delegates.items()}
        bad_direct = any(tied and arm != native for tied, arm in zip(all_tied, arms))
        bad_compressed = any(t is not None and delegates[key] != native
                             for key, t in first_tie.items())
        demand(bad_direct == bad_compressed, "delegate changed stopped-tie event")
        surviving = len(set(arms))
        failed_edges = sum(a != b for a, b in zip(edge_values, edge_values[1:]))
        demand(surviving <= 1 + failed_edges, "adjacent-edge component bound")
        counts["cylinders"] += 1
        counts["original_affine_arms"] += len(original)
        counts["retained_delegates"] += len(representatives)
        counts["stopped_ties"] += sum(t is not None for t in first_tie.values())
        counts["small_horizon_exceptions"] += bad_direct
    return counts


if __name__ == "__main__":
    print(json.dumps(dict(endpoint_counts() + cylinder_counts()), sort_keys=True, indent=2))
