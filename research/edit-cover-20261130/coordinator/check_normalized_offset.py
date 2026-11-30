"""Finite independent interfaces for the exact normalized-offset optimizer."""

import json
from fractions import Fraction
from normalized_offset import (
    counted_path, descent_witness, inverse_word, optimal_offset, require,
)


def brute(z, q, limit):
    if q == 0:
        return Fraction(0), ()
    best = None
    for e in range(1, limit + 1):
        numerator = (1 << e) * z - 1
        if numerator % 3:
            continue
        parent = numerator // 3
        if q > 1 and parent % 3 == 0:
            continue
        rest = brute(parent, q - 1, limit)
        if rest is None:
            continue
        candidate = ((1 + 3 * rest[0]) / (1 << e), (e,) + rest[1])
        if best is None or candidate[0] > best[0]:
            best = candidate
    return best


def replay():
    checked = 0
    for q in range(1, 5):
        modulus = 3**q
        for residue in range(1, modulus):
            if residue % 3 == 0:
                continue
            # This is an actual positive odd terminal, not just a ternary residue.
            z = residue if residue % 2 else residue + modulus
            optimum = optimal_offset(z, q)
            source, total, beta = inverse_word(z, optimum[1])
            require(beta == optimum[0], "score and physical word disagree")
            require(total <= min(4 * q - 2, 3 * q + 2), "proved total-clock cap failed")
            require(counted_path(source, total) == (z, q), "raw replay failed")
            independent = brute(z, q, q + 4)
            require(optimum == independent, "residue DP disagrees with ordinary inverse tree")
            checked += 1
    require(optimal_offset(19, 4) == (Fraction(85, 256), (4, 1, 2, 1)),
            "non-greedy exact control changed")
    for q in range(1, 7):
        require(descent_witness(1, q) is None, "false descent from standard protected source")
    witnesses = [descent_witness(x, q) for x, q in [(5, 1), (3, 2), (7, 5)]]
    require(all(w is not None for w in witnesses), "missing explicit standard witness")
    print(json.dumps({
        "scope": "fixed-depth exact finite replay; no universal witness assertion",
        "positive_roots_checked": checked,
        "largest_odd_depth_in_complete_residue_checks": 4,
        "proved_total_clock_cap": "min(4q-2,3q+2)",
        "non_greedy_control": {"terminal": 19, "depth": 4, "beta": "85/256", "word": [4, 1, 2, 1]},
        "standard_protected_depths": 6,
        "physical_witnesses": witnesses,
    }, indent=2))


if __name__ == "__main__":
    replay()
