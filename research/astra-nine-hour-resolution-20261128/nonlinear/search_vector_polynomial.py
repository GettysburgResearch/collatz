"""One bounded search outside the scalar polynomial exclusion.

Two interacting natural score coordinates, all quadratic monomials, fixed
three-state arithmetic core. SAT results are independently recomposed.
"""

import argparse
import gc
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time

from check_vector_polynomial import MAPS, CARRIES, check

MONOMIALS = [(0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2)]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--upstream", type=Path, required=True)
    parser.add_argument("--solver", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--cnf-root", type=Path, required=True)
    parser.add_argument("--coefficient-bound", type=int, default=2)
    parser.add_argument("--arithmetic-bound", type=int, default=16)
    parser.add_argument("--strict", choices=("even", "odd"), default="even")
    parser.add_argument("--seconds", type=int, default=1800)
    parser.add_argument("--seed", type=int, default=811)
    parser.add_argument("--omit-boundary", choices=("even", "odd"))
    parser.add_argument("--allow-affine", action="store_true")
    args = parser.parse_args()
    assert 0 <= args.coefficient_bound < args.arithmetic_bound
    assert args.omit_boundary != args.strict
    sys.path.insert(0, str(args.upstream / "prover"))
    from natural import NaturalEncoder
    e = NaturalEncoder(True, 1, args.arithmetic_bound, False)
    args.output.mkdir(parents=True, exist_ok=True)
    args.cnf_root.mkdir(parents=True, exist_ok=True)
    path = args.output / "summary.json"
    summary = {"status": "encoding", "started_unix": time.time(),
               "upstream_commit": subprocess.check_output(
                   ["git", "-C", str(args.upstream), "rev-parse", "HEAD"], text=True).strip(),
               "solver_sha256": hashlib.sha256(args.solver.read_bytes()).hexdigest(),
               "pythonhashseed": os.environ.get("PYTHONHASHSEED"),
               "parameters": {k: str(v) if isinstance(v, Path) else v
                              for k, v in vars(args).items()}}
    path.write_text(json.dumps(summary, indent=2) + "\n")
    cache = {}

    def constant(n):
        key = ("constant", n)
        if key not in cache:
            assert 0 <= n <= e.width
            e.order(key)
            for i in range(e.width):
                e.add(((1 if i < n else -1) * e.index((*key, i)),))
            cache[key] = key
        return key

    zero, one = constant(0), constant(1)

    def op(kind, x, y):
        if kind == "sum":
            if x == zero: return y
            if y == zero: return x
        if kind == "product":
            if x == zero or y == zero: return zero
            if x == one: return y
            if y == one: return x
        if repr(x) > repr(y): x, y = y, x
        key = (kind, x, y)
        if key not in cache:
            cache[key] = getattr(e, kind)(x, y, ("computed", len(cache)))
        return cache[key]

    def poly_add(a, b):
        out = dict(a)
        for m, c in b.items():
            out[m] = op("sum", out.get(m, zero), c)
        return {m: c for m, c in out.items() if c != zero}

    def poly_mul(a, b):
        out = {}
        for u, x in a.items():
            for v, y in b.items():
                m = (u[0] + v[0], u[1] + v[1])
                out[m] = op("sum", out.get(m, zero), op("product", x, y))
        return {m: c for m, c in out.items() if c != zero}

    def compose(outer, inner):
        powers = [{0: {(0, 0): one}, 1: p, 2: poly_mul(p, p)} for p in inner]
        out = {}
        for m, c in outer.items():
            term = poly_mul(powers[0][m[0]], powers[1][m[1]])
            term = {m: op("product", c, x) for m, x in term.items()}
            out = poly_add(out, term)
        return out

    ps = {}
    for symbol in MAPS:
        rows = []
        for state in range(3):
            row = []
            for coordinate in range(2):
                poly = {}
                for m in MONOMIALS:
                    key = ("coefficient", symbol, state, coordinate, *m)
                    e.order(key)
                    e.add((-e.index((*key, args.coefficient_bound)),))
                    poly[m] = key
                row.append(poly)
            rows.append(row)
        ps[symbol] = rows
    if not args.allow_affine:
        e.add(tuple(e.index((*ps[s][r][coordinate][m], 0))
                    for s in ("a", "b") for r in range(3) for coordinate in range(2)
                    for m in MONOMIALS if sum(m) == 2))
    identity = [{(1, 0): one}, {(0, 1): one}]
    words = {}

    def word(symbols, state):
        key = symbols, state
        if key not in words:
            vector, final = identity, state
            for symbol in symbols:
                vector = [compose(p, vector) for p in ps[symbol][final]]
                final = MAPS[symbol][final]
            words[key] = vector, final
        return words[key]

    def dominate(a, b, strict=False):
        for m in sorted(set(a) | set(b) | {(0, 0)}):
            x, y = a.get(m, zero), b.get(m, zero)
            (e.less if strict and m == (0, 0) else e.lessorequal)(y, x)

    for left, right in CARRIES:
        for state in range(3):
            a, ar = word(left, state)
            b, br = word(right, state)
            assert ar == br
            for coordinate in range(2):
                dominate(a[coordinate], b[coordinate])
    for left, right in (("e", "b"), ("f", "aa"), ("g", "ab")):
        a, ar = word(left, 1)
        b, br = word(right, 1)
        assert ar == br
        for coordinate in range(2):
            e.lessorequal(b[coordinate].get((0, 0), zero),
                          a[coordinate].get((0, 0), zero))
    strict_state = 1 if args.strict == "even" else 2
    for state in range(3):
        for coordinate in range(2):
            marked = state == strict_state and coordinate == 0
            if args.omit_boundary != "even":
                dominate(ps["a"][state][coordinate], identity[coordinate],
                         marked and args.strict == "even")
            if args.omit_boundary != "odd":
                dominate(ps["b"][state][coordinate], ps["g"][state][coordinate],
                         marked and args.strict == "odd")
    cnf = args.cnf_root / (args.output.name + ".cnf")
    with cnf.open("w") as stream:
        e.dimacs(file=stream)
    summary.update(status="running", variables=len(e.variables), clauses=len(e.clauses),
                   cnf_sha256=hashlib.sha256(cnf.read_bytes()).hexdigest())
    e.clauses.clear()
    gc.collect()
    path.write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps({k: summary[k] for k in ("status", "variables", "clauses", "cnf_sha256")}), flush=True)
    command = [str(args.solver), "--seed=" + str(args.seed), "--phase=false",
               "--forcephase=true", str(cnf)]
    summary["solver_command"] = command
    model_path = args.output / "solver.out"
    try:
        with model_path.open("w") as out, (args.output / "solver.err").open("w") as err:
            result = subprocess.run(command, stdout=out, stderr=err, timeout=args.seconds)
    except subprocess.TimeoutExpired:
        summary["status"] = "timeout"
        cnf.unlink(missing_ok=True)
        path.write_text(json.dumps(summary, indent=2) + "\n")
        print("timeout", flush=True)
        return
    summary["returncode"] = result.returncode
    if result.returncode != 10:
        summary["status"] = "bounded_unsat_solver_report_only" if result.returncode == 20 else "solver_error"
        cnf.unlink(missing_ok=True)
        path.write_text(json.dumps(summary, indent=2) + "\n")
        print(summary["status"], flush=True)
        return
    model = {}
    for line in model_path.read_text().splitlines():
        if line.startswith("v "):
            for token in line.split()[1:]:
                literal = int(token)
                if literal:
                    assert abs(literal) not in model or model[abs(literal)] == (literal > 0)
                    model[abs(literal)] = literal > 0
    checked = 0
    with cnf.open() as stream:
        for line in stream:
            if line.startswith(("p", "c")) or not line.strip(): continue
            clause = [int(x) for x in line.split()]
            assert clause[-1] == 0
            if not any(abs(x) in model and model[abs(x)] == (x > 0) for x in clause[:-1]):
                summary.update(status="rejected_sat_witness", first_unsatisfied_clause=checked,
                               assigned_variables=len(model))
                path.write_text(json.dumps(summary, indent=2) + "\n")
                cnf.unlink(missing_ok=True)
                raise ValueError("alleged SAT witness fails exact CNF")
            checked += 1
    assert checked == summary["clauses"]
    cnf.unlink(missing_ok=True)
    certificate = {"initial_score": [0, 0], "strict_boundary": args.strict,
                   "strict_core_states": [strict_state], "monomials": [list(m) for m in MONOMIALS],
                   "polynomials": {s: [[[sum(model[e.index((*p[m], i))] for i in range(e.width))
                                           for m in MONOMIALS] for p in row] for row in rows]
                                   for s, rows in ps.items()}}
    if args.omit_boundary: certificate["omitted_boundary"] = args.omit_boundary
    verified = check(certificate, allow_control=bool(args.omit_boundary))
    (args.output / "certificate.json").write_text(json.dumps(certificate, indent=2) + "\n")
    (args.output / "verification.json").write_text(json.dumps(verified, indent=2) + "\n")
    summary.update(status=("exact_proper_system_control_checked" if args.omit_boundary
                           else "exact_global_vector_polynomial_candidate_checked"), verification=verified)
    path.write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(verified), flush=True)


if __name__ == "__main__":
    main()
