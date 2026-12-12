"""Compile this packet with stock Lean 4.36.0, without cached project artifacts."""

from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def main():
    print(subprocess.check_output(["lean", "--version"], text=True).strip(), flush=True)
    sources = sorted(ROOT.glob("*/*.lean"))
    files = {path.stem: path for path in sources}
    if len(files) != len(sources) or not sources:
        raise ValueError("Missing Lean sources or duplicate module names")
    pending = {}
    for name, path in files.items():
        imports = re.findall(r"^import\s+(\w+)", path.read_text(), re.M)
        pending[name] = {dep for dep in imports if dep in files}

    with TemporaryDirectory() as out:
        env = dict(os.environ, LEAN_PATH=out)

        def compile_module(name):
            src = files[name].relative_to(ROOT)
            cmd = ["lean", "-DwarningAsError=true", "-o", f"{out}/{name}.olean", str(src)]
            task = subprocess.run(cmd, cwd=ROOT, env=env, capture_output=True, text=True)
            log = task.stdout + task.stderr
            if task.returncode:
                raise RuntimeError(f"{src}\n{log}")
            audits = re.findall(r"depends on axioms:\s*\[([^\]]*)\]", log)
            empty = log.count("does not depend on any axioms")
            for line in audits:
                extra = {a.strip() for a in line.split(",") if a.strip()} - STANDARD
                if extra:
                    raise RuntimeError(f"{src} uses {extra}")
            print(f"OK  {src}  ({len(audits)} standard lists, {empty} axiom-free)", flush=True)

        with ThreadPoolExecutor(max_workers=3) as pool:
            while pending:
                ready = sorted(n for n, deps in pending.items() if not deps.intersection(pending))
                if not ready:
                    raise ValueError(f"Cyclic imports {pending}")
                list(pool.map(compile_module, ready))
                for name in ready:
                    pending.pop(name)


if __name__ == "__main__":
    main()
