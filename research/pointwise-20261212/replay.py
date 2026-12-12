"""Replay the Lean files in temporary, separate import roots."""

from __future__ import annotations

import os
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory


ROOT = Path(__file__).resolve().parent
TRUSTED = {"propext", "Classical.choice", "Quot.sound"}
REPORT = re.compile(r"depends on axioms:\s*\[([^\]]*)\]")


def run() -> None:
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    print(version, flush=True)
    if "version 4.36.0," not in version and "version 4.36.0 " not in version:
        raise SystemExit("This packet uses Lean 4.36.0")
    count = reports = 0
    with TemporaryDirectory(prefix="pointwise-") as tmp:
        for directory in sorted({p.parent for p in ROOT.rglob("*.lean")}):
            work = Path(tmp) / directory.relative_to(ROOT)
            work.mkdir(parents=True, exist_ok=True)
            sources = sorted(directory.glob("*.lean"))
            if directory == ROOT / "grid":
                sources.sort(key=lambda p: p.stem != "DynamicsReach")
            if directory == ROOT / "marked":
                names = ["Marked", "Uniform", "Window"]
                sources.sort(key=lambda p: names.index(p.stem))
            if directory == ROOT / "boundary":
                names = ["BoundaryCollision", "PrefixRigidity", "PrefixWindow", "PolynomialCut"]
                sources.sort(key=lambda p: names.index(p.stem))
            env = os.environ.copy()
            paths = [str(work)] + [
                str(Path(p).resolve()) for p in env.get("LEAN_PATH", "").split(os.pathsep)
                if p and p != "."
            ]
            env["LEAN_PATH"] = os.pathsep.join(paths)
            for src in sources:
                shutil.copyfile(src, work / src.name)
                print(f"Checking {src.relative_to(ROOT)}", flush=True)
                check = subprocess.run(
                    ["lean", "-o", src.with_suffix(".olean").name, src.name],
                    cwd=work,
                    env=env,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.STDOUT,
                    text=True,
                )
                print(check.stdout, end="", flush=True)
                check.check_returncode()
                if "sorry" in check.stdout:
                    raise SystemExit(f"Unfinished proof reported in {src}")
                for row in REPORT.findall(check.stdout):
                    extra = {s.strip() for s in row.split(",") if s.strip()} - TRUSTED
                    if extra:
                        raise SystemExit(f"Unexpected printed axioms in {src}: {extra}")
                    reports += 1
                count += 1
    print(f"Checked {count} files and {reports} printed axiom lists.")
    print("This replay does not check the written arguments.")


if __name__ == "__main__":
    run()
