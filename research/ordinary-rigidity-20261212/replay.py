"""Compile local Lean sources from scratch, and check printed axiom lists.

Run with stock Lean 4.36.0 on PATH. To include all Mathlib proofs pass
--mathlib /path/to/mathlib4 with v4.36.0 and compiled dependencies.
"""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import os
import re
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def run(cmd, cwd, env=None):
    proc = subprocess.run(cmd, cwd=cwd, env=env, encoding="utf-8",
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if proc.returncode:
        raise RuntimeError(f"{cmd} failed\n{proc.stdout}")
    return proc.stdout.strip()


def main():
    ap = ArgumentParser(description=__doc__)
    ap.add_argument("--mathlib", type=Path)
    ap.add_argument("--jobs", type=int, default=2)
    args = ap.parse_args()
    print(run(["lean", "--version"], HERE), flush=True)
    extras = ""
    if args.mathlib:
        base = args.mathlib.resolve()
        raw = run(["lake", "env", "printenv", "LEAN_PATH"], base).splitlines()[-1]
        extras = os.pathsep.join(str((base / p).resolve()) for p in raw.split(os.pathsep) if p)
    paths = sorted(HERE.glob("*/*.lean"))
    files = {path.stem: path for path in paths}
    if not paths or len(paths) != len(files):
        raise ValueError("Empty proof packet or ambiguous module name")
    imports = {}
    counts = {}
    for name, path in files.items():
        data = path.read_text(encoding="utf-8")
        imports[name] = set(re.findall(r"^import\s+(\w+)", data, re.M))
        counts[name] = len(re.findall(r"^\s*#print\s+axioms\b", data, re.M))
        if not counts[name]:
            raise ValueError(f"No printed theorem audits for {path}")

    with tempfile.TemporaryDirectory() as out:
        def compile_module(name):
            path = files[name].relative_to(HERE)
            env = dict(os.environ, LEAN_PATH=out + (os.pathsep + extras if extras else ""))
            cmd = ["lean", "-DwarningAsError=true", "-o", str(Path(out) / (name+".olean")), str(path)]
            log = run(cmd, HERE, env)
            audits = re.findall(r"depends on axioms:\s*\[([^\]]*)\]", log)
            free = log.count("does not depend on any axioms")
            if len(audits) + free != counts[name]:
                raise ValueError(f"Missing audit in {path}\n{log}")
            for audit in audits:
                extra = {s.strip() for s in audit.split(",") if s.strip()} - ALLOWED
                if extra:
                    raise ValueError(f"Unexpected axioms {extra} in {path}")
            return f"PASS  {path}   {counts[name]} printed axiom lists"

        pending = set(files)
        skipped = set() if args.mathlib else {"Mathlib"}
        done = 0
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            while pending:
                batch = sorted(n for n in pending if not imports[n].intersection(pending))
                if not batch:
                    raise ValueError(f"Local import cycle among {pending}")
                ready = []
                for name in batch:
                    if imports[name].intersection(skipped):
                        skipped.add(name)
                        print(f"SKIP  {files[name].relative_to(HERE)}   needs --mathlib", flush=True)
                    else:
                        ready.append(name)
                for outcome in pool.map(compile_module, ready):
                    print(outcome, flush=True)
                    done += 1
                pending.difference_update(batch)
    print(f"Compiled {done}/{len(files)} files. Axiom checks cover the listed declarations.")


if __name__ == "__main__":
    main()
