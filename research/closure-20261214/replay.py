"""Replay this packet's finite checks. No analytic claims are checked here."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent


def run(path):
    path = ROOT / path
    if path.suffix == ".py":
        command = [sys.executable, "-X", "utf8", "-B", path.name]
    elif path.suffix == ".lean":
        command = ["lean", "-DwarningAsError=true", path.name]
    else:
        command = ["bash", path.name]
    process = subprocess.run(command, cwd=path.parent, stdout=subprocess.PIPE,
                             stderr=subprocess.STDOUT, text=True, encoding="utf-8")
    label = path.relative_to(ROOT)
    print(f"[{'PASS' if process.returncode == 0 else 'FAIL'}] {label}\n"
          + process.stdout.rstrip(), flush=True)
    return process.returncode == 0


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("-j", "--jobs", type=int, default=1,
                   help="parallel Python processes (default 1)")
    p.add_argument("--lean", action="store_true",
                   help="also check the formal modules with Lean 4.36 on PATH")
    args = p.parse_args()
    if args.jobs < 1:
        p.error("jobs must be positive")
    checks = sorted(ROOT.glob("*/*.py"))
    if not checks:
        p.error("missing subdirectories with Python checks")
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        results = list(pool.map(run, checks))
    print(f"Python scripts passed {sum(results)}/{len(results)}", flush=True)
    if args.lean:
        results.append(run("formal/replay.sh"))
        results.append(run("trits/Crossing.lean"))
        print(f"Lean groups passed {sum(results[-2:])}/2", flush=True)
    return int(not all(results))


if __name__ == "__main__":
    sys.exit(main())
