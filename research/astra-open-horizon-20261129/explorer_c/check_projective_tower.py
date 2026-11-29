"""Replay finite common-clock windows and all visits of selected ordinary sources."""
from __future__ import annotations

import json
from collections import Counter, defaultdict
from functools import cache


def step(x: int) -> int:
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


@cache
def after(x: int, t: int) -> int:
    for _ in range(t):
        x = step(x)
    return x


def odd_core(x: int) -> tuple[int, int]:
    e = (x & -x).bit_length() - 1
    return x >> e, e


def orbit(seed: int) -> tuple[list[int], list[int]]:
    first: dict[int, int] = {}
    sites = []
    x = seed
    while x not in first and len(sites) < 10000:
        first[x] = len(sites)
        sites.append(x)
        x = step(x)
    if x not in first:
        raise RuntimeError("finite witness has not closed")
    return sites[:first[x]], sites[first[x]:]


def require(test: bool, reason: str) -> None:
    if not test:
        raise ArithmeticError(reason)


def exercise(a: int, b: int, first: int, count: int, radius: int, t: int, limit: int) -> dict:
    centers = [a * 3**j + b for j in range(first, first + count + 1)]
    windows = [list(range(z - radius, z + radius + 1)) for z in centers[:-1]]
    require(windows[0][0] > 0, "positive windows")
    require(all(w[-1] < v[0] for w, v in zip(windows, windows[1:])), "disjoint windows")
    ends = [after(z, t) for z in centers]
    good = [
        all(after(y, t) == ends[j] for y in w) and ends[j] == ends[j + 1]
        for j, w in enumerate(windows)
    ]
    runs: list[list[int]] = []
    for j, ok in enumerate(good):
        if ok:
            if j == 0 or not good[j - 1]:
                runs.append([])
            runs[-1].append(j)
    for run in runs:
        require(len({after(y, t) for j in run for y in windows[j]}) == 1, "run agreement")

    levels = [[odd_core(y) for y in w] for w in windows]
    small = [all(s <= limit for _, s in row) for row in levels]
    core_indices: dict[int, set[int]] = defaultdict(set)
    for j, row in enumerate(levels):
        for u, _ in row:
            core_indices[u].add(j)
    seeds = sorted(set(centers[:-1]) | set(core_indices))
    peak_visits = peak_retained = max_length = 0
    histogram: Counter[int] = Counter()
    trims = set()
    for seed in seeds:
        transient, cycle = orbit(seed)
        trims.add(tuple(sorted(cycle)))
        complete = set(transient + cycle)
        retained = set((transient[:-t] if t else transient) + cycle)
        occupied = {j for u in complete for j in core_indices.get(u, ())}
        kept_indices = {j for u in retained for j in core_indices.get(u, ())}
        good_small = {j for j in range(count) if good[j] and small[j]}
        peak_visits = max(peak_visits, len(occupied))
        discarded_hits = (occupied - kept_indices) & good_small
        require(len(discarded_hits) <= t * (limit + 1), "total transient charge")
        for run in runs:
            chosen = [j for j in run if small[j] and j in kept_indices]
            peak_retained = max(peak_retained, len(chosen))
            require(len(chosen) <= limit + 1, "projective incidence per run")
        bound = (count - len(good_small)) + (limit + 1) * (len(runs) + t)
        require(len(occupied) <= bound, "all-time projective incidence")
        histogram[len(occupied)] += 1
        max_length = max(max_length, len(complete))
    return {
        "A": a, "b": b, "first_exponent": first, "exponent_count": count,
        "radius": radius, "raw_date": t, "maximum_kept_valuation": limit,
        "wholly_good_indices": sum(good), "good_runs": len(runs),
        "maximum_good_run": max(map(len, runs), default=0),
        "high_valuation_indices": sum(not ok for ok in small),
        "seeds_with_fully_replayed_orbits": len(seeds), "longest_orbit": max_length,
        "observed_cycles": sorted(trims), "maximum_occupied_indices": peak_visits,
        "maximum_projective_hits_in_a_good_run_after_trim": peak_retained,
        "occupied_indices_histogram": dict(sorted(histogram.items())),
    }


if __name__ == "__main__":
    cases = [
        (2, -1, 2, 160, 0, 32, 7),
        (1, 2, 2, 110, 2, 40, 8),
        (2, -5, 2, 85, 4, 48, 6),
    ]
    print(json.dumps({"finite_projective_towers": [exercise(*c) for c in cases]}, indent=2))
