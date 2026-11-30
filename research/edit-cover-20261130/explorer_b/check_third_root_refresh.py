"""Exact finite ternary routing to a deep nonunit, and replay of a paired edit.

For specified precision K, target and odd depth m this computes ALL ternary-unit
roots modulo 3^(K+m) admitting an m-gap route into the target residue.
The outward exponents belong to 1..E. The forward recurrence is exact.
"""
from __future__ import annotations

import argparse
import itertools
import json
import numpy as np


def require(condition: bool, detail: str) -> None:
    if not condition:
        raise ValueError(detail)


def powers_and_logs(modulus: int) -> tuple[np.ndarray, np.ndarray]:
    require(modulus <= np.iinfo(np.int32).max,
            "ternary modulus exceeds exact signed int32 residue storage")
    order = 2 * (modulus // 3)
    powers = np.empty(order, dtype=np.int32)
    logs = np.full(modulus, -1, dtype=np.int32)
    value = 1
    for index in range(order):
        powers[index] = value
        logs[value] = index
        value = (2 * value) % modulus
    require(value == 1 and np.all(logs[powers] >= 0), "invalid power/log table")
    return powers, logs


def cover_layer(states: np.ndarray, modulus: int, cap: int,
                tables: tuple[np.ndarray, np.ndarray]) -> np.ndarray:
    powers, logs = tables
    order = len(powers)
    centers = logs[3 * states + 1]
    if cap >= order:
        return powers.copy()
    if len(centers) * cap < order // 4:
        # Expand only the few existing cyclic intervals at shallow layers.
        selected = (centers[:, None] - np.arange(1, cap + 1)) % order
        return powers[np.unique(selected)]
    # In exponent coordinates each parent gives the whole cyclic interval
    # [center-cap,center). Delta counts allow overlaps without double counting.
    diff = np.zeros(order + 1, dtype=np.int32)
    starts = (centers - cap) % order
    ends = centers
    np.add.at(diff, starts, 1)
    np.add.at(diff, ends, -1)
    diff[0] += np.count_nonzero(starts > ends)
    return powers[np.cumsum(diff[:-1]) > 0]


def covered(k: int, depth: int, cap: int, tables: dict[int, tuple[np.ndarray, np.ndarray]],
            target: int = 0) -> np.ndarray:
    states = np.array([target % (3**k)], dtype=np.int32)
    for j in range(1, depth + 1):
        modulus = 3**(k+j)
        if modulus not in tables:
            tables[modulus] = powers_and_logs(modulus)
        states = cover_layer(states, modulus, cap, tables[modulus])
    return states


def physical_layers(target: int, precision: int, depth: int, cap: int,
                    tables: dict[int, tuple[np.ndarray, np.ndarray]]) -> list[np.ndarray]:
    levels = []
    states = np.array([target % (3**precision)], dtype=np.int32)
    for j in range(depth):
        modulus = 3**(precision+j)
        present = np.zeros(modulus, dtype=bool)
        present[states] = True
        levels.append(present)
        next_modulus = 3*modulus
        if next_modulus not in tables:
            tables[next_modulus] = powers_and_logs(next_modulus)
        states = cover_layer(states, next_modulus, cap, tables[next_modulus])
    return levels


def physical_word(root: int, target: int, precision: int, depth: int, cap: int,
                  levels: list[np.ndarray]) -> list[int]:
    """Reconstruct outward labels for an ordinary root on its certified class."""
    value = root
    labels = []
    for j in range(depth, 0, -1):
        previous_modulus = 3**(precision+j-1)
        for e in range(1, cap + 1):
            numerator = (value << e) - 1
            if numerator % 3:
                continue
            parent = numerator // 3
            if levels[j-1][parent % previous_modulus]:
                labels.append(e)
                value = parent
                break
        else:
            raise ValueError("root has no certified route")
    require(value % (3**precision) == target % (3**precision), "incorrect terminal residue")
    return labels


def inverse_gap(value: int, e: int) -> int:
    numerator = (value << e) - 1
    require(numerator > 0 and numerator % 3 == 0, "illegal physical odd inverse")
    return numerator // 3


def exact_paired_replay(target: int, k: int, depth: int, cap: int,
                        tables: dict[int, tuple[np.ndarray, np.ndarray]]) -> int:
    levels = physical_layers(target, k, depth, cap, tables)
    count = 0
    for u in (1, 5, 7, 11, 13):
        for coefficient in (2, 4, 8, 10):
            v = u + coefficient * 3**depth
            third = 2 * v - u
            word = physical_word(third, target, k, depth, cap, levels)
            ua, va, ra = u, v, third
            for e in word:
                ua, va, ra = (inverse_gap(z, e) for z in (ua, va, ra))
                require(ra == 2*va-ua, "physical third-coordinate identity failed")
            require(ua % 3 and va % 3 and (2*va-ua) % (3**k) == target,
                    "terminal pair failed its unit or residue test")
            count += 1
    return count


def naive(k: int, depth: int, cap: int, target: int) -> set[int]:
    modulus = 3**(k+depth)
    output = set()
    for word in itertools.product(range(1, cap+1), repeat=depth):
        z = target
        for e in word:
            z = (3*z+1)*pow(2, -e, modulus) % modulus
        output.add(z)
    return output


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-precision", type=int, default=5)
    parser.add_argument("--max-cap", type=int, default=100)
    opts = parser.parse_args()
    if opts.max_precision < 1 or opts.max_cap < 1:
        parser.error("precision and gap cap must be positive")
    # 3^(2m+1) is the largest modulus, and int32 is used for every residue.
    # The bound on m is checked before exponentiating user input or allocating.
    if opts.max_precision > 9:
        parser.error("2m+1 exceeds 19, the largest signed int32 ternary exponent")
    tables: dict[int, tuple[np.ndarray, np.ndarray]] = {}
    for k in range(1, 4):
        for d in range(1, 4):
            for e in range(1, 6):
                for target in (0, 1, 3**(k-1)):
                    fast = set(map(int, covered(k, d, e, tables, target)))
                    require(fast == naive(k, d, e, target), "direct-word crosscheck failed")
    output = []
    for depth in range(1, opts.max_precision+1):
        cases = ((depth, 0), (depth+1, 3**depth), (depth+1, 0))
        for k, target in cases:
            total_units = 2 * 3**(k+depth-1)
            lo, hi = 0, opts.max_cap
            if len(covered(k, depth, hi, tables, target)) < total_units:
                output.append(dict(residue_digits=k, target=target, depth=depth,
                                   cap_tested=hi, covers_every_unit=False))
                continue
            while lo+1 < hi:
                mid = (lo+hi)//2
                if len(covered(k, depth, mid, tables, target)) == total_units:
                    hi = mid
                else:
                    lo = mid
            predecessor_count = len(covered(k, depth, hi-1, tables, target))
            require(predecessor_count < total_units, "claimed minimal cap was not minimal")
            physical = exact_paired_replay(target, k, depth, hi, tables)
            output.append(dict(residue_digits=k, target=target, depth=depth,
                               units=total_units, least_complete_gap_cap=hi,
                               uncovered_at_preceding_cap=total_units-predecessor_count,
                               physical_pairs=physical))
    print(json.dumps(dict(exhaustive_crosschecks=135, rows=output), indent=2))


if __name__ == "__main__":
    main()
