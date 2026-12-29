"""Compile the proof with no project dependencies or pre-existing local objects."""

from pathlib import Path
import os
import subprocess
import tempfile

root = Path(__file__).resolve().parent
modules = ["TwoCore", "Six", "Weights", *sorted(p.stem for p in root.glob("TwoRows*.lean")), "TwoData", "Two"]
with tempfile.TemporaryDirectory(prefix="collatz-two-") as target:
    env = {**os.environ, "LEAN_PATH": target}
    for module in modules:
        print(f"Checking {module}", flush=True)
        subprocess.run(["lean", "-j1", "-o", str(Path(target) / f"{module}.olean"),
                        f"{module}.lean"], cwd=root, check=True, env=env)
