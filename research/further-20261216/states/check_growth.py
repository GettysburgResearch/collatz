"""Exact replay for GROWTH.md. Run alongside the Band verifier."""
from pathlib import Path
import json

from check_band import band_columns
from check_cube import verify


def growth_columns(mask, lo, hi):
    for rows in band_columns(mask, "loop"):
        d = [-sum(rows[f"S{j}"][0] for j in range(i + 1)) for i in range(4)]
        m = [rows[f"F{i}"][0] + d[i] for i in range(4)]
        w = -rows["W000+"][0]
        del rows["test"]
        for i in range(4):
            rows[f"T{i}"] = [200*d[i] - hi*m[i]]
            for j in range(i):
                rows[f"T{j}{i}"] = [200*(d[i]-d[j]) - hi*(m[i]-m[j])]
                q = min(d[i], d[j])
                rows[f"J{j}{i}"] = [
                    z*(d[i]-m[i]) + (317-z)*(m[j]+q) - 117*(d[i]-d[j])
                    for z in (lo, hi)
                ]
        rows["obj"] = [101*(317*d[3]-lo*m[3]) - 60*(317-lo)*(101*w+d[3])]
        yield rows


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    assert 1000**30000 < 2**29000 * 609**18270 * 391**11730
    assert 3**200 < 2**317 and 609*317*30 < 29*1000*200
    weights = json.loads(Path(__file__).with_name("growth_weights.json").read_text())
    grid = {
        10: [200, 258, 287, 317],
        12: [200, 280, 300, 317],
        14: [200, 250, 260, 270, 280, 290, 295, 297, 300, 305, 310, 317],
    }
    count = leaves = 0
    for mask, ends in grid.items():
        for lo, hi in zip(ends, ends[1:]):
            cols = list(growth_columns(mask, lo, hi))
            leaves += verify(cols, weights[f"{mask}:{lo}:{hi}"], {})
            count += 1
    print(f"Verified {count} cases and {leaves} nonnegative integer row sums.")
