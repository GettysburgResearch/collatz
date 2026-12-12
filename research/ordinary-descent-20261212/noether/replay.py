"""Rebuild the isolation, graded-cut, and run proofs from clean sources and run the finite checks."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import re
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
MODULES = (
    "IsoBasic", "IsoSteer", "IsoBalance", "IsoPair",
    "IsoIsolation", "IsoRank", "IsoShift",
    "GradedCut", "GradedWalk", "GradedCones",
    "RunTransfer", "RunSum", "DenseResidue", "Puncture", "Macro", "Branching",
)
PROOFS = {
    "freeze_band", "protected_tie", "balance", "uniform_merge", "reduce",
    "isolate", "isolate_values", "isolate_color", "zero_column",
    "coefficients", "canonical_pair", "shifted_separation", "shifted_coefficients",
    "right_gap", "well_ordered", "finite_cut", "derivative", "slice_closure",
    "omega_intersection", "late", "odd_derivative", "odd_finite_cut",
    "cones", "unique_exit",
    "stay_near", "orbit_transfer", "Counts.area_bound", "Counts.low_bound",
    "stay_multiplier", "multiplier_transfer", "Puncture.hit_iff_change",
    "Puncture.no_return", "Puncture.disjoint",
    "Block.nonzero", "Block.size", "Block.weight", "Block.separated",
    "Block.ratio", "Block.volume", "Block.excludes",
    "Launch.nonzero", "Launch.common", "Launch.distinct",
    "Launch.separated", "Launch.ratio", "Launch.close_excludes",
    "Launch.far_excludes", "Branch.step", "Branch.predecessor", "Branch.within",
    "Branch.growth",
}
ALLOW = {"propext", "Classical.choice", "Quot.sound"}


def main():
    found = set()
    subprocess.run(["lean", "--version"], check=True)
    with TemporaryDirectory() as directory:
        path = Path(directory)
        env = os.environ.copy()
        env["LEAN_PATH"] = os.pathsep.join(
            [str(path)] + [str(Path(p).resolve()) for p in env.get("LEAN_PATH", "")
                           .split(os.pathsep) if p and Path(p).resolve() != ROOT]
        )
        for module in MODULES:
            src = module + ".lean"
            shutil.copyfile(ROOT / src, path / src)
            run = subprocess.run(
                ["lean", "-DwarningAsError=true", "-o", module + ".olean", src],
                cwd=path, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                encoding="utf-8",
            )
            print(module, run.returncode, flush=True)
            print(run.stdout, end="", flush=True)
            run.check_returncode()
            for name, declarations in re.findall(
                r"'(?:Iso|GradedCut|Runs)\.([A-Za-z_0-9.]+)' depends on axioms: \[([^\]]*)\]", run.stdout
            ):
                unexpected = {x.strip() for x in declarations.split(",")} - ALLOW
                if unexpected:
                    raise RuntimeError((module, name, unexpected))
                found.add(name)
        if found != PROOFS:
            raise RuntimeError(("missing or unexpected axiom lists", found ^ PROOFS))
        print(len(found), "axiom lists checked", flush=True)
    for test in ("check_isolation.py", "check_graded.py", "check_runs.py", "check_dense.py",
                 "check_patterns.py", "check_macro.py"):
        subprocess.run([sys.executable, "-B", test], cwd=ROOT, check=True)


if __name__ == "__main__":
    main()
