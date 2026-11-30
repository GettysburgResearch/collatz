"""Compare the native polynomial search with the independent full inverse optimizer."""

import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coordinator"))
from normalized_offset import descent_witness

from native_scalar_witness import earliest_witness, require


def replay():
    positives, negatives, compared = 0, 0, 0
    for source in range(1, 258, 2):
        reference = None
        for depth in range(1, 9):
            if descent_witness(source, depth) is not None:
                reference = depth
                break
        for cap in range(9):
            outcome = earliest_witness(source, cap)["earliest_witness"]
            answer = outcome["odd_depth"] if outcome is not None else None
            expected = reference if reference is not None and reference <= cap else None
            require(answer == expected, f"source {source}, cap {cap}: {answer} != {expected}")
            if outcome:
                require(outcome["aligned_raw_clock"] <= 5 * outcome["native_raw_clock"],
                        "aligned clock exceeded native bound")
                require(outcome["initial_even_steps"] >= 2, "short first crossing")
                positives += 1
            else:
                negatives += 1
            compared += 1
    standard = earliest_witness(1, 60)
    require(standard["earliest_witness"] is None, "standard source acquired a witness")
    require(earliest_witness(3, 2)["earliest_witness"]["affine_comparison_source"] == 8,
            "fixed positive affine comparison changed")
    return {
        "scope": "exact finite native search versus independent rooted optimizer",
        "positive_odd_sources": 129,
        "all_depth_caps": list(range(9)),
        "comparisons": compared,
        "strict_witness_cases": positives,
        "bounded_negative_cases": negatives,
        "source_one_extra_cap": 60,
        "source_one_extra_result": standard["earliest_witness"],
        "first_crossing_example": earliest_witness(7, 5)["earliest_witness"],
    }


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2))
