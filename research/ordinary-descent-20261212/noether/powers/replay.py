"""Rebuild the powers and Collatz digit proofs in a fresh directory with the current external Lean environment."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
TARGETS = {
    "PowerArray": ["PowerChanges.score"],
    "PowerArithmetic": [
        "PowerChanges.dense", "PowerChanges.powers", "PowerChanges.Small.budget"
    ],
    "RunTransfer": [
        "Runs.stay_near", "Runs.orbit_transfer",
        "Runs.stay_multiplier", "Runs.multiplier_transfer",
    ],
    "PowerOrbit": ["PowerChanges.orbit"],
}
AX = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")


def main():
    prefix = subprocess.check_output(["lean", "--print-prefix"], text=True).strip()
    lean = Path(prefix).resolve() / "bin" / "lean"
    version = subprocess.check_output([lean, "--version"], text=True).strip()
    print(version, flush=True)
    if "4.35.0-rc3" not in version:
        raise RuntimeError("Use the toolchain pinned in Subspace-Theorems")
    libs = [Path(p).resolve() for p in os.environ["LEAN_PATH"].split(os.pathsep)
            if p and Path(p).resolve() != ROOT]
    if not any((p / "DiophantineApproximation/SubspaceTheorem.olean").exists() for p in libs):
        raise RuntimeError("Build Subspace-Theorems first and run inside its Lake environment")
    with tempfile.TemporaryDirectory() as tmp:
        build = Path(tmp)
        env = os.environ.copy()
        env["LEAN_PATH"] = os.pathsep.join(map(str, [build] + libs))
        for stem, expected in TARGETS.items():
            source = stem + ".lean"
            folder = ROOT.parent if stem == "RunTransfer" else ROOT
            shutil.copyfile(folder / source, build / source)
            cmd = [lean, "-j1", "-DwarningAsError=true", "-o", stem + ".olean", source]
            r = subprocess.run(cmd, cwd=build, env=env, text=True,
                               stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            print(r.stdout, end="", flush=True)
            r.check_returncode()
            queries = AX.findall(r.stdout)
            if [name for name, _ in queries] != expected:
                raise RuntimeError("Missing or unexpected axiom queries in " + source)
            for name, axioms in queries:
                extra = {a.strip() for a in axioms.split(",")} - AXIOMS
                if extra:
                    raise RuntimeError(f"{name} depends on {extra}")
    print("Checked four files and nine axiom lists.")


if __name__ == "__main__":
    main()
