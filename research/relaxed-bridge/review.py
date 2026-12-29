"""Run the bounded Python checks. Large certificates and Lean have separate replays."""

from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
CHECKS = (
    "eliminate/check_density.py",
    "eliminate/check_entropy.py",
    "eliminate/check_exact_adjustment.py",
    "eliminate/check_first.py",
    "eliminate/check_five.py",
    "eliminate/check_forward.py",
    "eliminate/check_gap.py",
    "eliminate/check_ghost.py",
    "eliminate/check_ghost_density.py",
    "eliminate/check_moment.py",
    "eliminate/check_orders.py",
    "eliminate/check_pareto.py",
    "eliminate/check_postfix.py",
    "eliminate/check_six.py",
    "eliminate/check_three_density.py",
    "eliminate/check_twentyseven.py",
    "eliminate/check_two.py",
    "eliminate/check_weights.py",
    "exceptions/check_adaptive.py",
    "exceptions/check_blocks.py",
    "exceptions/check_count.py",
    "exceptions/check_half.py",
    "exceptions/check_lags.py",
    "exceptions/check_layers.py",
    "exceptions/check_profile.py",
    "exceptions/check_residues.py",
    "exceptions/check_rivals.py",
    "exceptions/check_window.py",
    "grid/check_balanced.py",
    "grid/check_exact.py",
    "grid/check_offsets.py",
    "grid/check_spaced.py",
    "strict/check_pressure.py",
    "strict/check_sixth.py",
)


def main() -> None:
    for i, name in enumerate(CHECKS, 1):
        path = HERE / name
        print(f"[{i}/{len(CHECKS)}] {name}", flush=True)
        subprocess.run([sys.executable, "-B", path.name], cwd=path.parent, check=True)
    print(f"PASS ({len(CHECKS)} finite Python checks)")


if __name__ == "__main__":
    main()
