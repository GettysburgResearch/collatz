"""Exact replay for STATEPRIMES.md. Run alongside the Band verifier."""
from pathlib import Path
import json

from check_band import band_columns
from check_cube import verify


def simple_columns(mask):
    for rows in band_columns(mask, "loop"):
        d = -sum(rows[f"S{i}"][0] for i in range(4))
        e = -rows["F3"][0]
        # test = 8*q33 - d in the loop case.
        rows["test"] = [8 * (rows["test"][0] + d) - 32 * e - d]
        yield rows


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    weights = json.loads(Path(__file__).with_name("simple_weights.json").read_text())
    leaves = sum(verify(list(simple_columns(m)), weights[str(m)], {}) for m in (10, 12, 14))
    print(f"Verified 3 cases and {leaves} nonnegative integer row sums.")
