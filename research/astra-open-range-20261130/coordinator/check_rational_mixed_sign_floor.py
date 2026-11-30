#!/usr/bin/env python3
"""Exact rational cycle certificate; no universal integer Collatz assertion."""

from __future__ import annotations

import hashlib
import json


NUMERATOR = 548440271
DENOMINATOR = 5077565
EXPECTED = [
    (1, 0, 27, 17),
    (-1, 13397, 27, 17),
    (-3, 13370, 27, 17),
    (-5, 251, 54, 34),
    (-7, 25756, 54, 34),
    (-9, 13370, 27, 17),
    (-11, 15015, 135, 85),
    (-13, 907, 54, 34),
    (-15, 278, 54, 34),
    (-17, 1530, 54, 34),
    (-19, 2460, 27, 17),
    (-21, 25783, 54, 34),
    (-23, 1030, 108, 68),
    (-25, 232, 135, 85),
    (-27, 13424, 27, 17),
    (-29, 4963, 54, 34),
    (-31, 2569, 108, 68),
]


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def main() -> None:
    require(DENOMINATOR % 2 == 1, "The denominator must be odd.")
    rows = []
    transcript = hashlib.sha256()
    global_deficit = 0
    for multiplier, expected_preperiod, expected_period, expected_grade in EXPECTED:
        n = multiplier * NUMERATOR
        seen: dict[int, tuple[int, int]] = {}
        numerators = []
        elapsed = grade = deficit = 0
        deadline = expected_preperiod + expected_period
        while n not in seen:
            require(elapsed < deadline, f"Missed prescribed return for {multiplier}.")
            seen[n] = (elapsed, grade)
            numerators.append(n)
            deficit = max(deficit, 17 * elapsed - 27 * grade)
            transcript.update(f"{multiplier}:{elapsed}:{n}:{grade}\n".encode())
            odd = n % 2
            grade += odd
            numerator = 3 * n + DENOMINATOR if odd else n
            require(numerator % 2 == 0, "Nonintegral numerator update.")
            n = numerator // 2
            elapsed += 1
        deficit = max(deficit, 17 * elapsed - 27 * grade)
        preperiod, old_grade = seen[n]
        period, cycle_grade = elapsed - preperiod, grade - old_grade
        require(
            (preperiod, period, cycle_grade)
            == (expected_preperiod, expected_period, expected_grade),
            f"Wrong first cycle for {multiplier}.",
        )
        require(27 * cycle_grade == 17 * period, "Wrong periodic grade ratio.")
        cycle_minimum = min(numerators[preperiod:])
        require(cycle_minimum > 0, "The recorded cycle is not positive.")
        if multiplier == 1:
            require(cycle_minimum == NUMERATOR, "Wrong minimum of the base cycle.")
            require(NUMERATOR > 108 * DENOMINATOR, "Wrong base lower bound.")
        global_deficit = max(global_deficit, deficit)
        rows.append(
            {
                "multiplier": multiplier,
                "preperiod": preperiod,
                "period": period,
                "cycle_grade": cycle_grade,
                "maximum_prefix_deficit": deficit,
                "cycle_minimum_numerator": cycle_minimum,
            }
        )
    require(global_deficit == 95794, "Wrong uniform prefix deficit.")
    require(439**17 > 2**27 * 146**17, "Wrong comparison at B=146.")
    require(442**17 < 2**27 * 147**17, "Wrong comparison at B=147.")
    require(3**7 > 2**9, "The strengthened entropy floor must exceed epsilon minus.")
    result = {
        "scope": "Seventeen exact rational orbits and a uniform prefix certificate.",
        "base": [NUMERATOR, DENOMINATOR],
        "grade_ratio": [17, 27],
        "uniform_prefix_deficit": global_deficit,
        "transcript_sha256": transcript.hexdigest(),
        "arms": rows,
        "success": True,
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
