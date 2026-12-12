"""Build the Lean modules with clean local imports, then run finite checks."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ORDER = {
    "linear": ["Pair", "Drive", "Fuse", "Landing", "Shift", "Greedy", "Clock", "Translate", "Finite", "Eight"],
    "adaptive": ["Probe", "Quotient", "Rank"],
    "law": ["Reciprocal", "Peaks", "Atom"],
    "marks": ["Sharp", "Blocks"],
}
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
CHECKS = ["curvature/check_difference.py", "curvature/check_triples.py", "curvature/check_sparse_packets.py", "law/check_angles.py", "marks/check_sharp.py", "marks/check_trit_growth.py", "linear/check_linear.py"]


def main():
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled")
    lean = shutil.which("lean")
    if lean is None:
        raise RuntimeError("Lean not found")
    version = subprocess.check_output([lean, "--version"], text=True).strip()
    print(version, flush=True)
    paths = [str(Path(p).resolve()) for p in
             os.environ.get("LEAN_PATH", "").split(os.pathsep) if p and p != "."]
    folders = sorted({path.parent for path in HERE.rglob("*.lean")})
    count = checks = 0
    with tempfile.TemporaryDirectory() as temp:
        for i, source in enumerate(folders):
            out = Path(temp) / str(i)
            out.mkdir()
            env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(out), *paths]))
            found = {p.stem for p in source.glob("*.lean")}
            order = ORDER.get(source.name, [])
            if not set(order) <= found:
                raise ValueError("Missing source in " + str(source))
            for name in [*order, *sorted(found - set(order))]:
                src = source / (name + ".lean")
                shutil.copyfile(src, out / src.name)
                cmd = [lean, "-DwarningAsError=true", "-o", name + ".olean", src.name]
                build = subprocess.run(cmd, cwd=out, env=env, stdout=subprocess.PIPE,
                                       stderr=subprocess.STDOUT, text=True)
                print(src.relative_to(HERE), flush=True)
                print(build.stdout, end="", flush=True)
                build.check_returncode()
                printed = re.findall(r"depends on axioms:\s*\[([^\]]*)\]", build.stdout)
                for block in printed:
                    axioms = {a.strip() for a in block.split(",") if a.strip()}
                    if axioms - ALLOWED:
                        raise ValueError(f"Unexpected axiom in {src.name}: {axioms - ALLOWED}")
                checks += len(printed) + build.stdout.count("does not depend on any axioms")
                count += 1
    print(f"Lean modules {count}, printed axiom checks {checks}", flush=True)
    for test in CHECKS:
        subprocess.run([sys.executable, "-B", test], cwd=HERE, check=True)
    print("PASS for these modules and finite checks only.")


if __name__ == "__main__":
    main()
