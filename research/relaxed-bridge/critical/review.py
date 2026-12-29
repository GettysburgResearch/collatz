"""Run the bounded Python checks. Large certificates and Lean have separate replays."""

from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
CHECKS = (
    "check_arc.py",
    "check_cells.py",
    "check_edits.py",
    "check_experiment.py",
    "check_records.py",
    "check_sparse.py",
    "erase/check_branching.py",
    "erase/check_excess.py",
    "erase/check_linear.py",
    "erase/check_near.py",
    "erase/check_routes.py",
    "erase/check_spikes.py",
    "supply/check_above_fair.py",
    "supply/check_biased_shifts.py",
    "supply/check_bridge_envelope.py",
    "supply/check_ladder.py",
    "supply/check_leakage.py",
    "supply/check_moving_floor.py",
    "supply/check_offsets.py",
    "supply/check_real_collision.py",
    "supply/check_translations.py",
)


def main() -> None:
    for i, name in enumerate(CHECKS, 1):
        path = HERE / name
        print(f"[{i}/{len(CHECKS)}] {name}", flush=True)
        subprocess.run([sys.executable, "-B", path.name], cwd=path.parent, check=True)
    print(f"PASS ({len(CHECKS)} finite Python checks)")


if __name__ == "__main__":
    main()
