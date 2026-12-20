"""Reproduce this directory's finite tests. Python 3.10+, no network.

Run without options for the self-contained Python checks. Use --table with
the pinned A5 CSV and --lean with the Mathlib v4.24.0 environment activated.
"""
import argparse
from hashlib import sha256
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
CHECKS = """
sources/cycles/replay.py
descent/check_collatz_descent.py
feedback/check_feedback.py
feedback/check_first_hit.py
feedback/check_intervals.py
growth/check_beyond.py
growth/check_full.py
growth/check_linear.py
growth/check_synchronous.py
growth/check_unlimited.py
growth/check_xor.py
incoming/check_binary.py
incoming/check_incoming.py
incoming/check_signed.py
incoming/check_stream.py
programs/check_carries.py
programs/check_periods.py
programs/check_reset.py
programs/check_sensitivity.py
space/check_after.py
space/check_communication.py
space/check_cut.py
space/check_gap.py
space/check_inner.py
space/check_records.py
space/check_survivors.py
critical/check_alignment.py
critical/check_band.py
critical/check_dip.py
critical/check_shared.py
extensions/check_blocks.py
extensions/check_denominators.py
extensions/check_height.py
extensions/check_long.py
extensions/check_sums.py
landing/check_bands.py
landing/check_binary_law.py
landing/check_clocks.py
landing/check_landing.py
landing/check_masks.py
landing/check_native.py
landing/check_summary.py
oracle/check_deadline.py
oracle/check_records.py
oracle/check_signal.py
orbit/check_phase.py
orbit/check_rank.py
orbit/check_spectrum.py
orbit/check_staircase.py
prediction/check_ancestors.py
prediction/check_paths.py
prediction/check_renew.py
residue/check_balance.py
residue/check_clock.py
time/check_batch.py
time/check_decoder.py
time/check_delay.py
time/check_labels.py
time/check_matching.py
time/check_order.py
time/check_parallel.py
time/check_search.py
time/check_union.py
basin/check_readout.py
coupled/check_rigidity.py
invariant/check_frequencies.py
opposed/check_witnesses.py
response/check_spectrum.py
basin/check_entrance.py
basin/check_finite.py
basin/check_flow.py
basin/check_tangent.py
basin/check_weighted.py
collective/check_collective.py
coupled/check_ancestors.py
coupled/check_lags.py
coupled/check_swap.py
flip_audit/check_probes.py
flip_audit/check_renewal.py
flip_audit/check_single.py
invariant/check_recoding.py
invariant/check_shifts.py
invariant/check_transition.py
opposed/check_contacts.py
response/check_concentration.py
response/check_counts.py
response/check_kernel.py
response/check_ones.py
response/check_translate.py
signed/check_bridge.py
signed/check_cycles.py
signed/check_heat.py
signed/check_law.py
signed/check_local.py
signed/check_rate.py
continuity/check_barrier.py
continuity/check_bridge.py
continuity/check_late.py
continuity/check_records.py
continuity/check_window.py
micro/check_micro.py
micro/check_moving.py
micro/check_redraw.py
slope/check_fibres.py
slope/check_plant.py
slope/check_point.py
reverse/check_ray.py
reverse/check_valuation.py
survive/check_survive.py
logic/check_guard.py
logic/check_machine.py
logic/check_pairing.py
strike/check_green.py
strike/check_lift.py
strike/check_color.py
strike/check_surgery.py
strike/check_erase.py
""".split()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--table", type=Path)
    parser.add_argument("--lean", action="store_true")
    args = parser.parse_args()
    if sys.version_info < (3, 10):
        parser.error("Python 3.10 or later required")
    python = [sys.executable, "-B"]
    commands = [python+[s] for s in CHECKS]
    if args.table:
        data = args.table.read_text(encoding="utf8").strip().encode()
        if sha256(data).hexdigest() != "1796ae43f06f5bfe2f214c4fdb9d20d7ad8cc6dbe54c328975765a08e3dda023":
            parser.error("table does not match the pinned Stérin source")
        commands.append(python+["descent/replay_table.py", str(args.table.resolve())])
    if args.lean:
        commands += [["lean", s+".lean"] for s in (
            "lean/Readout", "lean/LastEntrance", "lean/Signal", "lean/TwoCounts", "critical/Dip", "collective/Gate"
        )]
    for i, cmd in enumerate(commands, 1):
        print(f"\n[{i}/{len(commands)}] " + " ".join(cmd), flush=True)
        subprocess.run(cmd, cwd=ROOT, check=True)
    print(f"\nPassed {len(commands)} commands including {len(CHECKS)} self-contained Python replays.")


if __name__ == "__main__":
    main()
