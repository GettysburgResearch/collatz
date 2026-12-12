"""Rebuild the Lean modules and run the finite checks without local build products.

Use Python 3.10+, Lean 4.36.0 with Mathlib available via LEAN_PATH,
and g++ with C++17 support for the peak count.
"""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from graphlib import TopologicalSorter
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
AREAS = ["section", "backward", "horizon", "returns"]
AUDIT = r"""
open Lean

run_meta do
  let env ← getEnv
  let mut total : Nat := 0
  for m in [MODULES] do
    let some i := env.getModuleIdx? m | throwError "No module {m}"
    for c in env.header.moduleData[i.toNat]!.constants do
      if c.isTheorem then
        total := total + 1
        for a in ← collectAxioms c.name do
          unless [`propext, `Classical.choice, `Quot.sound].contains a do
            throwError "unexpected axiom {a} in {c.name}"
  if total == 0 then throwError "No theorem declarations"
  logInfo m!"Checked axiom dependencies of {total} theorem declarations."
"""


def run(args, work, env, verbose=False):
    result = subprocess.run(args, cwd=work, env=env, text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if result.returncode != 0:
        raise RuntimeError(f"{work.name} / {' '.join(args)}\n{result.stdout}")
    if verbose and result.stdout:
        print(f"{work.name} / {result.stdout.rstrip()}", flush=True)


def replay_area(area, args):
    checked = Counter()
    with TemporaryDirectory() as tmp:
        work = Path(tmp) / area
        work.mkdir()
        for f in (ROOT / area).iterdir():
            if f.suffix in {".lean", ".py", ".cpp"}:
                shutil.copyfile(f, work / f.name)
        env = os.environ.copy()
        env.pop("PYTHONOPTIMIZE", None)
        previous = [str(Path(p).resolve()) for p in env.get("LEAN_PATH", "").split(os.pathsep)
                    if p and Path(p).resolve() not in {ROOT / x for x in AREAS}]
        env["LEAN_PATH"] = os.pathsep.join([str(work), *previous])
        if args.only != "python":
            sources = {f.stem: f for f in sorted(work.glob("*.lean"))}
            graph = {}
            for name, path in sources.items():
                imports = re.findall(r"^import\s+(\w+)", path.read_text(), re.M)
                graph[name] = [key for key in imports if key in sources]
            lean = ["lean", "-DwarningAsError=true"]
            for name in TopologicalSorter(graph).static_order():
                run([*lean, "-o", name + ".olean", name + ".lean"], work, env, args.verbose)
                print(f"PASS {area}/{name}.lean", flush=True)
                checked["lean"] += 1
            if sources:
                modules = ", ".join("`" + name for name in sources)
                imports = "".join(f"import {name}\n" for name in ["Lean", *sources])
                (work / "PacketAudit.lean").write_text(imports + AUDIT.replace("MODULES", modules))
                run([*lean, "PacketAudit.lean"], work, env, True)
                checked["audits"] += 1
        if args.only != "lean":
            for path in sorted(work.glob("*.py")):
                if path.name.startswith(("check_", "test_")):
                    run([sys.executable, "-B", path.name], work, env, args.verbose)
                    print(f"PASS {area}/{path.name}", flush=True)
                    checked["python"] += 1
    return checked


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", choices=["lean", "python"])
    parser.add_argument("--area", choices=AREAS, action="append")
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--verbose", action="store_true")
    args = parser.parse_args()
    if args.only != "python":
        print(subprocess.check_output(["lean", "--version"], text=True).strip(), flush=True)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        counts = sum(pool.map(lambda a: replay_area(a, args), args.area or AREAS), Counter())
    print("PASS", counts["lean"], "Lean modules,", counts["audits"], "axiom audits,",
          counts["python"], "finite checks.")


if __name__ == "__main__":
    main()
