"""Build each local Lean source from scratch and inspect printed dependencies."""
import argparse
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
SAFE = {"Classical.choice", "Quot.sound", "propext"}
AX = re.compile(r"'([^']+)' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]*)\])")

def replay(section, mathlib):
    files = {f.stem: f for f in section.glob("*.lean")}
    if not files:
        return (0, 0)
    with tempfile.TemporaryDirectory() as build:
        env = os.environ.copy()
        libs = [Path(build)]
        if mathlib:
            libs += [mathlib / ".lake/build/lib/lean"]
            libs += sorted((mathlib / ".lake/packages").glob("*/.lake/build/lib/lean"))
        else:
            libs += [Path(p).resolve() for p in env.get("LEAN_PATH","").split(os.pathsep)
                     if p and p != "." and not Path(p).resolve().is_relative_to(ROOT)]
        env["LEAN_PATH"] = os.pathsep.join(str(p) for p in libs)
        done = set()
        def visit(n,stack):
            if n in done:
                return 0
            if n in stack:
                raise RuntimeError(f"import cycle at {n}")
            f = files[n]
            text = f.read_text()
            deps = re.findall(r'^\s*(?:(?:public|private|meta)\s+)*import\s+(\w+)',text,re.M)
            total = sum(visit(t,stack+[n]) for t in deps if t in files)
            cmd = ["lean", "-DwarningAsError=true", "-o", str(Path(build)/(n+".olean")), f.name]
            r = subprocess.run(cmd, cwd=section, env=env, text=True, stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT)
            if r.returncode:
                print(r.stdout)
                raise RuntimeError(f"could not build {f}")
            prints = AX.findall(r.stdout)
            if len(prints) != len(re.findall(r"^\s*#print\s+axioms\s+",text,re.M)):
                raise RuntimeError(f"unmatched axiom query at {f}\n{r.stdout}")
            for name, ax in prints:
                extra = {a.strip() for a in ax.split(",") if a.strip()} - SAFE
                if extra:
                    raise RuntimeError(f"{name} in {f} uses {extra}")
            print(f"{section.name}/{f.name}    {len(prints)} axiom queries",flush=True)
            done.add(n)
            return total + len(prints)
        printed = sum(visit(n,[]) for n in sorted(files))
        return len(files), printed

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--mathlib", type=Path, help="compiled Mathlib checkout at v4.36.0")
    parser.add_argument("sections",nargs="*",help="optional list of subdirectories")
    a = parser.parse_args()
    lib = a.mathlib.resolve() if a.mathlib else None
    subprocess.run(["lean","--version"],check=True)
    counts = [replay(p,lib) for p in sorted(ROOT.iterdir())
              if p.is_dir() and (not a.sections or p.name in a.sections)]
    if not sum(k for k,_ in counts):
        raise RuntimeError("no Lean sources selected")
    print(f"Checked {sum(k for k,_ in counts)} Lean files and {sum(v for _,v in counts)} printed axiom lists.")

if __name__ == "__main__":
    main()
