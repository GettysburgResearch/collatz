"""Build only in scratch space. Run from a Lean 4.29.0 environment on Linux."""
import argparse
from pathlib import Path
import shutil
import subprocess
import tempfile
import os
import time

SOURCE = Path(__file__).resolve().parent
CORE = ["Slots", "Geometry", "Table"]
LOGIC = CORE + ["Dense", "Words", "Base", "Entrance", "Lift", "Induction", "SignedGrid"]


def verify(d, logic_only):
    env = {**os.environ, "LEAN_PATH": str(d)}
    start = time.monotonic()

    def run(*args):
        print(f"[{time.monotonic()-start:.1f}s]", *args, flush=True)
        subprocess.run(args, cwd=d, env=env, check=True)

    run("lean", "--version")
    for name in LOGIC:
        src = SOURCE.parent / "strict" if name == "Dense" else SOURCE
        shutil.copy(src / (name+".lean"), d)
        c = ["-c", name+".c"] if name in CORE and not logic_only else []
        run("lean", "-o", name+".olean", *c, name+".lean")
    if logic_only:
        return

    # Compile just the executable specification and its imports. The
    # generator never interacts with Lean except via the ASCII witness.
    lib = d / "libTable.so"
    run("leanc", "-shared", "-O3", "-fPIC", "-DLEAN_EXPORTING",
        *(m+".c" for m in CORE), "-o", lib)
    run("c++", "-std=c++17", "-O3", "-Wall", "-Wextra", "-pedantic",
        SOURCE / "slots.cpp", "-o", d / "slots")
    run(d / "slots", "--packed")
    if (d / "slots.txt").stat().st_size != 200*180*162*11:
        raise RuntimeError("unexpected data length")
    shutil.copy(SOURCE / "Finish.lean", d)
    run("lean", f"--plugin={lib}", "-o", "Finish.olean", d / "Finish.lean")
    print(f"Full run completed in {time.monotonic()-start:.1f}s", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--logic-only", action="store_true",
                        help="verify universal soundness without the large witness")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="capthree-") as directory:
        verify(Path(directory), opts.logic_only)
