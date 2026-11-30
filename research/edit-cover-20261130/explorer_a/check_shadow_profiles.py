"""Exact finite replay of matched-interior identities and ordinary clock bounds."""

from __future__ import annotations

from collections import Counter
from fractions import Fraction
import json


def step(n: int) -> int:
    return (3 * n + 1) // 2 if n % 2 else n // 2


def terminating_states(n: int) -> list[int]:
    states = [n]
    while states[-1] != 1 and len(states) <= 1000:
        states.append(step(states[-1]))
    if states[-1] != 1:
        raise ValueError("finite fixture did not reach 1")
    return states


def first_states(n: int, clock: int) -> list[int]:
    states = [n]
    for _ in range(clock):
        states.append(step(states[-1]))
    return states


def aligned_columns(a: list[int], b: list[int]) -> list[tuple[int, int]]:
    """One deterministic minimum edit alignment of this particular pair."""
    n = len(a) - 1
    m = len(b) - 1
    rows = [list(range(m + 1))]
    for i in range(1, n + 1):
        row = [i]
        for j in range(1, m + 1):
            toll = (a[i - 1] - b[j - 1]) % 2
            row.append(min(row[-1] + 1, rows[-1][j] + 1, rows[-1][j - 1] + toll))
        rows.append(row)
    i, j = n, m
    path = []
    while i or j:
        if i and j and rows[i][j] == rows[i - 1][j - 1] + (a[i - 1] - b[j - 1]) % 2:
            di, dj = 1, 1
        elif i and rows[i][j] == rows[i - 1][j] + 1:
            di, dj = 1, 0
        else:
            di, dj = 0, 1
        path.append((di, dj))
        i -= di
        j -= dj
    return path[::-1]


def require(ok: bool, label: str) -> None:
    if not ok:
        raise ValueError(label)


def floor_log2(x: Fraction) -> int:
    v = x.numerator.bit_length() - x.denominator.bit_length()
    return v - int(x < Fraction(2) ** v)


def check_pair(a: list[int], b: list[int], counts: Counter) -> None:
    n, m = len(a) - 1, len(b) - 1
    if len(set(a)) != len(a):
        return
    counts["simple_native_pairs"] += 1
    columns = aligned_columns(a, b)
    i = j = s = 0
    runs = []
    run_length = islands = 0
    previous_edit = False
    meeting = False
    for di, dj in columns:
        meeting |= a[i] == b[j]
        matches = di == dj == 1 and a[i] % 2 == b[j] % 2
        if matches:
            if run_length == 0:
                run_start = i, j
            run_length += 1
        else:
            if run_length:
                runs.append((*run_start, run_length))
                run_length = 0
            islands += int(not previous_edit)
            s += 1
        previous_edit = not matches
        i += di
        j += dj
    meeting |= a[i] == b[j]
    if run_length:
        runs.append((*run_start, run_length))
    if meeting:
        return
    counts["nonmeeting_pairs"] += 1
    y = b[0]
    native_source_corrected = Fraction(a[-1] * 2**n, 3 ** sum(u % 2 for u in a[:-1]))
    f = max(Fraction(1), native_source_corrected * 3**s / y)
    tau = b.index(1)
    laps = (m - tau) // 2
    require(y * a[-1] * Fraction(4, 3) ** laps <= native_source_corrected * 3**s, "lap bound")
    counts["later_return_pairs"] += int(laps > 0)
    counts["multi_island_pairs"] += int(islands > 1)
    for i, j, length in runs:
        diff = abs(a[i] - b[j])
        require(diff % 2**length == 0, "initial dyadic power")
        factor = diff // 2**length
        require(factor > 0, "nonzero multiplier")
        grade = 0
        counts["matched_runs"] += 1
        counts["longest_matched_run"] = max(counts["longest_matched_run"], length)
        for offset in range(length + 1):
            predicted = factor * 2 ** (length - offset) * 3**grade
            require(abs(a[i + offset] - b[j + offset]) == predicted, "interior equality")
            require(predicted <= f * b[j + offset], "prefix ratio transfer")
            grade += a[i + offset] % 2
            counts["interior_vertices"] += 1
    for exponent in range(1 + max(b).bit_length()):
        bound = 2**exponent
        count = sum(u <= bound for u in b[:-1])
        require(count <= s + (islands + 1) * floor_log2(bound * f), "small-height occupation")
        counts["dyadic_thresholds"] += 1


def main() -> None:
    counts = Counter()
    cache = {n: terminating_states(n) for n in range(1, 101)}
    short_targets = [path for path in cache.values() if len(path) <= 25]
    for path in cache.values():
        for b in short_targets:
            for laps in range(3):
                compare = b + [2, 1] * laps
                native_clock = min(24, len(path) - 1, max(1, len(compare) - 2))
                check_pair(path[: native_clock + 1], compare, counts)
    # Designed actual positive comparisons with long interior dyadic powers.
    for y in (7, 27, 31, 41, 63, 97):
        b = cache[y]
        for length in (8, 15, 22, 32, 40):
            for shift in (1, 3):
                a = first_states(y + shift * 2**length, len(b) - 1)
                check_pair(a, b, counts)
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
