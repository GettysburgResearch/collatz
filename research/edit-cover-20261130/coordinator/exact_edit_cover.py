#!/usr/bin/env python3
"""Exact bounded Levenshtein search against the ordinary inverse tree.

No convergence assumption, floating arithmetic, artificial height cutoff, or
fixed comparison depth is used. A negative result means only distance > budget.
The record-time polynomial state bound is proved in EXACT_EDIT_AUTOMATON.md.
"""
from __future__ import annotations

import argparse
from collections import deque
from dataclasses import asdict, dataclass
import json
from pathlib import Path
import time


def step(n: int) -> int:
    if n < 1:
        raise ValueError("ordinary positive states required")
    return (3 * n + 1) // 2 if n & 1 else n // 2


def trajectory(seed: int, length: int) -> tuple[list[int], tuple[int, ...]]:
    if seed < 1 or length < 0:
        raise ValueError("seed must be positive and length nonnegative")
    states = [seed]
    bits = []
    for _ in range(length):
        bits.append(states[-1] & 1)
        states.append(step(states[-1]))
    return states, tuple(bits)


def inverse_children(z: int) -> tuple[tuple[int, int], ...]:
    even = (0, 2 * z)
    if z % 3 == 2:
        return even, (1, (2 * z - 1) // 3)
    return (even,)


def levenshtein(a: tuple[int, ...], b: tuple[int, ...]) -> int:
    row = list(range(len(b) + 1))
    for i, x in enumerate(a, 1):
        out = [i]
        for j, y in enumerate(b, 1):
            out.append(min(out[-1] + 1, row[j] + 1, row[j - 1] + (x != y)))
        row = out
    return row[-1]


@dataclass
class SearchResult:
    source_word: str
    target: int
    budget: int
    status: str
    distance: int | None
    comparison_source: int | None
    comparison_word: str | None
    alignment: list[tuple[int | None, int | None]] | None
    visited_states: int
    expanded_states: int
    max_comparison_height: int
    elapsed_seconds: float


def search(bits: tuple[int, ...], budget: int, target: int = 1,
           max_states: int | None = None) -> SearchResult:
    """Return an exact minimum witness if its distance is at most budget.

    Resource exhaustion is explicit UNRESOLVED, never a false negative.
    In state (i,z), the source suffix starting at i has been read backwards,
    and z is the positive comparison state at the current alignment vertex.
    """
    if budget < 0 or target < 1 or any(a not in (0, 1) for a in bits):
        raise ValueError("binary word, nonnegative budget, positive target required")
    started = time.perf_counter()
    root = (len(bits), target)
    dist = {root: 0}
    parent: dict[tuple[int, int], tuple[tuple[int, int], tuple[int | None, int | None]]] = {}
    queue = deque([(root, 0)])
    expanded = 0
    largest = target
    goal = None
    status = "DISTANCE_EXCEEDS_BUDGET"

    while queue:
        state, old_cost = queue.popleft()
        cost = dist[state]
        if old_cost != cost:
            continue
        i, z = state
        expanded += 1
        if i == 0:
            goal = state
            status = "EXACT_WITNESS"
            break

        edges = []
        a = bits[i - 1]
        edges.append(((i - 1, z), 1, (a, None)))
        for e, y in inverse_children(z):
            edges.append(((i, y), 1, (None, e)))
            edges.append(((i - 1, y), int(a != e), (a, e)))
        for next_state, toll, column in edges:
            new_cost = cost + toll
            if new_cost > budget or new_cost >= dist.get(next_state, budget + 1):
                continue
            if max_states is not None and next_state not in dist and len(dist) >= max_states:
                status = "UNRESOLVED_RESOURCE_LIMIT"
                queue.clear()
                break
            dist[next_state] = new_cost
            parent[next_state] = (state, column)
            largest = max(largest, next_state[1])
            item = (next_state, new_cost)
            if toll:
                queue.append(item)
            else:
                queue.appendleft(item)
        if status == "UNRESOLVED_RESOURCE_LIMIT":
            break

    columns = None
    comp_word = None
    comp_source = None
    answer = None
    if goal is not None:
        columns = []
        cursor = goal
        while cursor != root:
            cursor, column = parent[cursor]
            columns.append(column)
        comp = tuple(b for _, b in columns if b is not None)
        reconstructed = tuple(a for a, _ in columns if a is not None)
        if reconstructed != bits:
            raise RuntimeError("source alignment reconstruction failed")
        answer = sum(a != b for a, b in columns)
        if answer != dist[goal] or answer != levenshtein(bits, comp):
            raise RuntimeError("shortest-path/alignment distance disagreement")
        comp_source = goal[1]
        replay, replay_bits = trajectory(comp_source, len(comp))
        if replay_bits != comp or replay[-1] != target:
            raise RuntimeError("comparison is not an actual positive terminal path")
        comp_word = "".join(map(str, comp))
    return SearchResult(
        source_word="".join(map(str, bits)), target=target, budget=budget,
        status=status, distance=answer, comparison_source=comp_source,
        comparison_word=comp_word, alignment=columns, visited_states=len(dist),
        expanded_states=expanded, max_comparison_height=largest,
        elapsed_seconds=round(time.perf_counter() - started, 6),
    )


def ordinary_search(seed: int, length: int, budget: int, target: int = 1,
                    max_states: int | None = None) -> dict:
    states, bits = trajectory(seed, length)
    result = search(bits, budget, target, max_states)
    data = asdict(result)
    simple = len(set(states[:-1])) == length
    record = states[-1] == max(states)
    data.update(seed=seed, length=length, native_endpoint=states[-1],
                native_peak=max(states), distinct_departures=simple,
                endpoint_is_record=record)
    if simple and record:
        height_bound = target * 3 ** budget * (length + 1)
        data["proved_record_height_bound"] = height_bound
        data["proved_record_state_bound"] = (length + 1) * height_bound
        if result.max_comparison_height > height_bound:
            raise RuntimeError("proved record height bound was violated")
        if result.visited_states > (length + 1) * height_bound:
            raise RuntimeError("proved record state bound was violated")
    if result.distance is not None:
        s = result.distance
        bound = seed * target * 3 ** s * (length + 1)
        log_floor = bound.bit_length() - 1
        data["finite_record_meeting_test"] = bool(
            simple and record and length > (s + 1) * log_floor + s)
        if data["finite_record_meeting_test"]:
            check_states, _ = trajectory(seed, length + s)
            if target not in check_states:
                raise RuntimeError("finite meeting certificate failed native replay")
    return data


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument("--seed", type=int)
    source.add_argument("--word")
    parser.add_argument("--length", type=int)
    parser.add_argument("--budget", type=int, required=True)
    parser.add_argument("--target", type=int, default=1)
    parser.add_argument("--max-states", type=int)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.seed is not None:
        if args.length is None:
            parser.error("--seed requires --length")
        data = ordinary_search(args.seed, args.length, args.budget,
                               args.target, args.max_states)
    else:
        if args.length is not None or any(c not in "01" for c in args.word):
            parser.error("--word must be binary and cannot be combined with --length")
        data = asdict(search(tuple(map(int, args.word)), args.budget,
                             args.target, args.max_states))
    output = json.dumps(data, indent=2) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(output, encoding="utf-8")
    else:
        print(output, end="")


if __name__ == "__main__":
    main()
