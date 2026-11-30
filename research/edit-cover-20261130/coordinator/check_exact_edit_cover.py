#!/usr/bin/env python3
"""Independent finite-tree enumeration checks for exact_edit_cover.py."""
from __future__ import annotations
import argparse
import itertools
import json
from pathlib import Path
import time
from exact_edit_cover import ordinary_search, search, trajectory


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def tree_words(target: int, depth: int) -> list[tuple[int, ...]]:
    levels = [[(target, ())]]
    words = [()]
    for _ in range(depth):
        next_level = []
        for z, w in levels[-1]:
            next_level.append((2*z, (0,) + w))
            if (2*z - 1) % 3 == 0:
                next_level.append(((2*z - 1)//3, (1,) + w))
        levels.append(next_level)
        words.extend(w for _, w in next_level)
    return words


def full_string_distance(a: tuple[int, ...], b: tuple[int, ...]) -> int:
    table = [[0]*(len(b)+1) for _ in range(len(a)+1)]
    for i in range(len(a)+1):
        table[i][0] = i
    for j in range(len(b)+1):
        table[0][j] = j
    for i in range(1, len(a)+1):
        for j in range(1, len(b)+1):
            table[i][j] = min(table[i-1][j]+1, table[i][j-1]+1,
                              table[i-1][j-1]+int(a[i-1] != b[j-1]))
    return table[-1][-1]


def run(max_length: int = 7) -> dict:
    started = time.perf_counter()
    cases = witnesses = exclusions = record_cases = 0
    for target in (1, 2, 5, 7):
        for n in range(max_length+1):
            # Every word at edit distance <=2 has length <=n+2.
            candidates = tree_words(target, n+2)
            for bits in itertools.product((0, 1), repeat=n):
                expected = min(full_string_distance(bits, v) for v in candidates)
                got = search(bits, 2, target)
                cases += 1
                if expected <= 2:
                    require(got.status == "EXACT_WITNESS", "missed bounded witness")
                    require(got.distance == expected, "wrong minimum distance")
                    witnesses += 1
                else:
                    require(got.status == "DISTANCE_EXCEEDS_BUDGET", "false finite exclusion")
                    exclusions += 1
                for budget in (0, 1):
                    small = search(bits, budget, target)
                    if expected <= budget:
                        require(small.distance == expected, "lower-budget wrong distance")
                    else:
                        require(small.status == "DISTANCE_EXCEEDS_BUDGET", "lower-budget false answer")
    largest_states = 0
    for seed in range(1, 201):
        values, _ = trajectory(seed, 60)
        seen = set()
        peak = seed
        for n in range(1, 61):
            if values[n-1] in seen:
                break
            seen.add(values[n-1])
            if values[n] < peak:
                continue
            peak = values[n]
            got = ordinary_search(seed, n, 4)
            require(got["distinct_departures"] and got["endpoint_is_record"], "bad record selection")
            record_cases += 1
            largest_states = max(largest_states, got["visited_states"])
    limited = search((1,)*20, 8, max_states=1)
    require(limited.status == "UNRESOLVED_RESOURCE_LIMIT", "resource limit is not explicit")
    return dict(scope="Finite independent inverse-tree/string-DP comparison and exact record caps; no universal covering theorem",
                exhaustive_max_word_length=max_length, targets=[1,2,5,7],
                finite_language_cases=cases, total_budget_queries=3*cases,
                witnesses_at_budget_two=witnesses, exclusions_at_budget_two=exclusions,
                ordinary_record_cases=record_cases, ordinary_seed_range=[1,200],
                ordinary_max_clock=60, ordinary_budget=4,
                largest_record_state_count=largest_states,
                resource_limit_checked=True, elapsed_seconds=round(time.perf_counter()-started,6))


if __name__ == "__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--max-length",type=int,default=7)
    p.add_argument("--output",type=Path)
    args=p.parse_args()
    data=run(args.max_length)
    txt=json.dumps(data,indent=2)+"\n"
    if args.output:
        args.output.parent.mkdir(parents=True,exist_ok=True)
        args.output.write_text(txt,encoding="utf-8")
    else:
        print(txt,end="")
