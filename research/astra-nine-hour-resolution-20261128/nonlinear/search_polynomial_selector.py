"""Bounded SAT synthesis for the separately checked nonlinear selector.

Uses only the pinned upstream natural-number arithmetic encoder. Every alleged
SAT assignment is checked against the exact emitted DIMACS, then the decoded
polynomials are recomposed by an independent arbitrary-precision checker.
"""

import argparse
import gc
import hashlib
import json
import os
import subprocess
import sys
import time
from pathlib import Path

from check_polynomial_selector import MAPS, CARRIES, check


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--upstream", type=Path, required=True)
    parser.add_argument("--solver", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--cnf-root", type=Path, required=True)
    parser.add_argument("--degree", type=int, default=2)
    parser.add_argument("--coefficient-bound", type=int, default=2)
    parser.add_argument("--arithmetic-bound", type=int, default=32)
    parser.add_argument("--initial-score", type=int, default=0)
    parser.add_argument("--strict", choices=("even", "odd"), default="even")
    parser.add_argument("--strict-states", type=int, nargs="+")
    parser.add_argument("--seconds", type=int, default=900)
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--allow-linear", action="store_true")
    parser.add_argument("--omit-boundary", choices=("even", "odd"),
                        help="Proper-system control only; cannot prove Collatz")
    args = parser.parse_args()
    assert 0 <= args.coefficient_bound < args.arithmetic_bound
    assert args.degree >= 2 and args.initial_score >= 0
    assert args.omit_boundary != args.strict
    states = args.strict_states or ([1] if args.strict == "even" else [2])
    assert (1 if args.strict == "even" else 2) in states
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

    def operation(kind, x, y):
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
        return [operation("sum", a[i] if i < len(a) else zero,
                          b[i] if i < len(b) else zero)
                for i in range(max(len(a), len(b)))]

    def poly_mul(a, b):
        out = [zero] * (len(a) + len(b) - 1)
        for i, x in enumerate(a):
            for j, y in enumerate(b):
                out[i + j] = operation("sum", out[i + j], operation("product", x, y))
        return out

    def compose(outer, inner):
        out = [zero]
        for c in reversed(outer):
            out = poly_add(poly_mul(out, inner), [c])
        return out

    ps = {}
    for symbol in MAPS:
        ps[symbol] = []
        for state in range(3):
            poly = []
            for degree in range(args.degree + 1):
                key = ("coefficient", symbol, state, degree)
                e.order(key)
                e.add((-e.index((*key, args.coefficient_bound)),))
                poly.append(key)
            ps[symbol].append(poly)
    if not args.allow_linear:
        e.add(tuple(e.index((*ps[s][r][d], 0)) for s in ("a", "b")
                    for r in range(3) for d in range(2, args.degree + 1)))

    words = {}

    def word(symbols, state):
        key = symbols, state
        if key not in words:
            poly, final = [zero, one], state
            for symbol in symbols:
                poly = compose(ps[symbol][final], poly)
                final = MAPS[symbol][final]
            words[key] = poly, final
        return words[key]

    def dominate(a, b, strict=False):
        for i in range(max(len(a), len(b))):
            x, y = a[i] if i < len(a) else zero, b[i] if i < len(b) else zero
            (e.less if strict and i == 0 else e.lessorequal)(y, x)

    def at_initial(poly):
        out = zero
        init = constant(args.initial_score)
        for coefficient in reversed(poly):
            out = operation("sum", operation("product", out, init), coefficient)
        return out

    for left, right in CARRIES:
        for state in range(3):
            a, ar = word(left, state)
            b, br = word(right, state)
            assert ar == br
            dominate(a, b)
    for left, right in (("e", "b"), ("f", "aa"), ("g", "ab")):
        a, ar = word(left, 1)
        b, br = word(right, 1)
        assert ar == br
        e.lessorequal(at_initial(b), at_initial(a))
    for state in range(3):
        if args.omit_boundary != "even":
            dominate(ps["a"][state], [zero, one], args.strict == "even" and state in states)
        if args.omit_boundary != "odd":
            dominate(ps["b"][state], ps["g"][state], args.strict == "odd" and state in states)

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
            if line.startswith(("p", "c")) or not line.strip():
                continue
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
    certificate = {"initial_score": args.initial_score, "strict_boundary": args.strict,
                   "strict_core_states": states,
                   "polynomials": {s: [[sum(model[e.index((*key, i))] for i in range(e.width))
                                          for key in p] for p in rows]
                                   for s, rows in ps.items()}}
    if args.omit_boundary:
        certificate["omitted_boundary"] = args.omit_boundary
    verified = check(certificate, allow_control=bool(args.omit_boundary))
    (args.output / "certificate.json").write_text(json.dumps(certificate, indent=2) + "\n")
    (args.output / "verification.json").write_text(json.dumps(verified, indent=2) + "\n")
    summary.update(status=("exact_proper_system_control_checked" if args.omit_boundary
                           else "exact_global_polynomial_candidate_checked"), verification=verified)
    path.write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(verified), flush=True)


if __name__ == "__main__":
    main()
