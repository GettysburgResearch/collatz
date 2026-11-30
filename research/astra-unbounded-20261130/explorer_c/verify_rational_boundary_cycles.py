"""Replay every stored rational orbit and regenerate all period classes by brute force."""

import json
import sys
from fractions import Fraction
from itertools import product
from pathlib import Path


def all_words(length):
    result = set()
    for digits in product("01", repeat=length):
        word = "".join(digits)
        rotations = {word[k:] + word[:k] for k in range(length)}
        if len(rotations) == length:
            result.add(min(rotations))
    return result


def step(value):
    p, q = value.as_integer_ratio()
    assert q % 2
    return (3 * value + 1) / 2 if p % 2 else value / 2


def check(seed, entry, period, recurrent, odds, q, allowed):
    assert seed in allowed and entry >= 0 and period > 0 and odds > 0
    x = Fraction(seed, q)
    visited = set()
    for _ in range(entry):
        assert x and x not in visited
        visited.add(x)
        x = step(x)
    base = Fraction(recurrent, q)
    assert base == x
    tally = 0
    for _ in range(period):
        assert x and x not in visited
        visited.add(x)
        tally += x.numerator % 2
        x = step(x)
    assert x == base and tally == odds


def verify(path):
    data = json.loads(path.read_text())
    upper = data["maximum_tested_pair_period"]
    assert data["minimum_tested_pair_period"] == 2 and not data["unresolved"]
    expected = set().union(*(all_words(m) for m in range(2, upper + 1)))
    seen = set()
    by_length = {}
    for word, p, q, left, right in data["certificates"]:
        assert word in expected and word not in seen
        seen.add(word)
        bits = "".join("10" if char == "0" else "11" for char in word)
        fraction = Fraction(int(bits, 2), 2 ** len(bits) - 1)
        assert fraction.as_integer_ratio() == (p, q)
        orbit = {pow(2, j, q) * p % q for j in range(len(bits))}
        assert len(orbit) == len(bits) and pow(2, len(bits), q) == 1
        check(*left, q, {-s for s in orbit})
        check(*right, q, {q - s for s in orbit})
        n, t, h = by_length.get(len(bits), (0, 0, 0))
        by_length[len(bits)] = (n + 1, max(t, left[1], right[1]),
                                max(h, left[2], right[2]))
    assert seen == expected and len(seen) == data["total_verified"]
    for item in data["summaries"]:
        n, t, h = by_length[item["binary_period"]]
        assert n == item["verified"] == item["primitive_necklaces"]
        assert t == item["maximum_recorded_entry"]
        assert h == item["maximum_recorded_cycle_length"]
    return {"complete_periods": sorted(by_length), "primitive_cycles": len(seen),
            "rational_controls": 2 * len(seen), "largest_entry": max(t for _, t, _ in by_length.values()),
            "largest_raw_cycle": max(h for _, _, h in by_length.values())}


if __name__ == "__main__":
    print(json.dumps(verify(Path(sys.argv[1])), sort_keys=True))
