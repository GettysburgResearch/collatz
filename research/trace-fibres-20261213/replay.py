"""Replay this proposed packet from a Lean 4.36 + Mathlib environment.

No downloads or modifications of the working tree. See README for scope.
"""
import argparse
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
AUDITS = {
    "ClockBand": "CorrectionSampling.ClockBand.exact_test",
    "Endpoint": "CorrectionSampling.adaptiveTest",
    "RayOrder": "CorrectionSampling.RayOrder.force",
    "Tie": "CorrectionSampling.Tie.five",
}


def run(*command, cwd=ROOT, **kwargs):
    print("RUN", " ".join(map(str, command)), flush=True)
    return subprocess.run(command, cwd=cwd, check=True, **kwargs)


def check_lean(tmp):
    run("lean", "--version")
    env = dict(os.environ)
    env["LEAN_PATH"] = str(tmp) + os.pathsep + env.get("LEAN_PATH", "")
    files = sorted(ROOT.glob("*/*.lean"))
    modules = {path.stem: path for path in files}
    assert len(modules) == len(files)
    compiled = set()

    def build(name):
        if name in compiled:
            return
        path = modules[name]
        source = path.read_text(encoding="utf-8")
        for dep in re.findall(r"^import (\w+)\s*$", source, re.MULTILINE):
            if dep in modules:
                build(dep)
        if name in AUDITS:
            source += "\n#print axioms " + AUDITS[name] + "\n"
        assert "#print axioms" in source, path
        (tmp / path.name).write_text(source, encoding="utf-8")
        try:
            result = run("lean", "-DwarningAsError=true", "-o", name + ".olean",
                         path.name, cwd=tmp, env=env, stdout=subprocess.PIPE,
                         text=True, encoding="utf-8", stderr=subprocess.STDOUT)
        except subprocess.CalledProcessError as exc:
            print(exc.stdout, flush=True)
            raise
        print(result.stdout, end="", flush=True)
        lists = re.findall(r"depends on axioms:\s*\[([^\]]+)\]", result.stdout)
        for axioms in lists:
            assert set(re.split(r",\s*", axioms)) <= {
                "propext", "Classical.choice", "Quot.sound"}, (path, axioms)
        assert lists or "does not depend on any axioms" in result.stdout, path
        compiled.add(name)

    for name in modules:
        build(name)
    print("Lean files checked", len(compiled), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("parts", nargs="*", help="lean, python, cpp (default all)")
    args = parser.parse_args()
    allowed = {"lean", "python", "cpp"}
    parts = set(args.parts) or allowed
    if not parts <= allowed:
        parser.error("unknown suite")
    if not __debug__:
        parser.error("run without Python optimizations")
    with tempfile.TemporaryDirectory(prefix="trace-replay-") as tmp:
        tmp = Path(tmp)
        if "lean" in parts:
            check_lean(tmp)
        if "python" in parts:
            import sys
            checks = sorted(ROOT.glob("*/check_*.py"))
            for path in checks:
                run(sys.executable, "-X", "utf8", "-B", path.name, cwd=path.parent)
            print("Python scripts completed", len(checks), flush=True)
        if "cpp" in parts:
            for path in sorted(ROOT.glob("*/*.cpp")):
                exe = tmp / path.stem
                run("g++", "-O3", "-std=c++17", "-Wall", "-Wextra", "-Werror",
                    path, "-lgmpxx", "-lgmp", "-o", exe)
                run(exe)
                if path.name == "sample_clock.cpp":
                    run(exe, "--neighbors")
    print("Replay complete. Written arguments have separate review scope.")


if __name__ == "__main__":
    main()
