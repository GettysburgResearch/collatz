"""Exact checks of the attaining comparisons in Layers.md, both edit caps.

Run with python -B check_layers.py. Only actual choices are checked here,
not the comparison barriers or any distributional limit.
"""

from itertools import product


def ordinary(label):
    x, g = label
    return ((3*x+1)//2, g+1) if x % 2 else (x//2, g)


def extra(label):
    x, g = label
    return 9*x+2, g+2


def verify(x, h, K, cap):
    start = (x, 0)
    possible = {start: 0}
    upper = [start]*(K+1)
    lower = [start]*(K+1)
    noise = [[0]*(K+1) for _ in range(2)]
    activation = [[0]*(K+1) for _ in range(2)]
    active = [False]*(K+1)
    tests = [None]*(K+1)
    for t in range(1, h+1):
        # Exhaust all reachable labels and their minimum costs.
        fresh = {}
        for label, cost in possible.items():
            nxt = ordinary(label)
            for fee in range(min(cap, K-cost)+1):
                fresh[nxt] = min(fresh.get(nxt, K+1), cost+fee)
                nxt = extra(nxt)
        possible = fresh

        chosen = [upper.copy(), lower.copy()]
        plain = [True]*(K+1)
        for side in range(2):
            trial = chosen[side]
            sign = 1 if side == 0 else -1
            for k, prev in enumerate(trial):
                candidate = ordinary(prev)
                trial[k] = candidate
                noise[side][k] += candidate[1] - prev[1]
                if not k:
                    continue
                parent = trial[k-1]
                if side == 0:
                    if candidate[1] <= parent[1]:
                        changed = extra(ordinary(upper[k-1])) if cap == 1 else extra(parent)
                        trial[k] = changed if changed[1] > parent[1] else parent
                elif active[k]:
                    if candidate[1] >= parent[1]:
                        trial[k] = parent
                        active[k] = plain[k] = False
                else:
                    trial[k] = parent
                    plain[k] = plain[k-1]
                    if tests[k] is None:
                        tests[k] = t, ordinary(lower[k-1]), True
                    when, initial, quiet = tests[k]
                    tests[k] = when, initial, quiet and plain[k-1]
                    if t == when+4:
                        if tests[k][2] and initial[0] % 16 == 14:
                            value = extra(initial)
                            for _ in range(4):
                                value = ordinary(value)
                            assert parent == (3*value[0]+2, value[1]+1)
                            trial[k] = value
                            active[k], plain[k] = True, False
                        tests[k] = None
                assert possible[trial[k]] <= k
                assert sign*(trial[k][1]-candidate[1]) >= 0
                assert sign*(trial[k][1]-parent[1]) >= 0
                # The adjustment is within two of its running minimum cost.
                floor = max(activation[side][k], sign*(parent[1]-noise[side][k]))
                activation[side][k] = floor
                assert floor <= sign*(trial[k][1]-noise[side][k]) <= floor+2
        upper, lower = chosen
        assert upper[0] == lower[0]
    return upper, lower


if __name__ == "__main__":
    for h, k, cap in product(range(1, 9), (2, 3), (1, 3)):
        for x in range(2**h, 2**(h+1)):
            top, bottom = verify(x, h, k, cap)
            # Same low bits give the same grades and affine state lifts.
            lifted = verify(x+2**h, h, k, cap)
            for old, new in zip((top, bottom), lifted):
                assert [(y+3**p, p) for y, p in old] == new
    print("All 2040 budget and cap cases and their lifts passed")
    for x in (1, 28, 29, 2**30-1, 3141592653, 2718281828):
        for cap in (1, 3):
            verify(x, 30, 3, cap)
    for cap in (1, 4):
        _, bottom = verify(1154953, 20, 4, cap)
        assert [g for _, g in bottom] == [15, 13, 11, 10, 9]
    print("Longer checks and a four-level negative comparison passed")
