#!/usr/bin/env python3
"""Synthesize a whole-problem canonical-string selector, using the AYH encoder.

This is not an expansion of verified residue coverage.  Any returned candidate
must satisfy check_selector.py's exact global sufficient inequalities.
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
from types import SimpleNamespace

from check_selector import MAPS, check


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--upstream", type=Path, required=True)
    parser.add_argument("--solver", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--intermediate", type=int, default=3)
    parser.add_argument("--width", type=int, default=16)
    parser.add_argument("--input-width", type=int, default=4)
    parser.add_argument("--strict", choices=["even", "odd"], default="even")
    parser.add_argument("--strict-states", type=int, nargs="+",
                        help="default: even state 1, or odd state 2")
    parser.add_argument("--terminal", type=int, nargs="+")
    parser.add_argument("--logarithmic", action="store_true")
    parser.add_argument("--append-gain", type=int, default=2)
    parser.add_argument("--odd-allowance", type=int, default=1)
    parser.add_argument("--seconds", type=int, default=7200)
    parser.add_argument("--seed", type=int, default=410)
    args = parser.parse_args()
    states = args.strict_states or ([1] if args.strict == "even" else [2])
    if len(set(states)) != len(states) or any(i not in (0, 1, 2) for i in states):
        raise ValueError("invalid strict core states")
    if (1 if args.strict == "even" else 2) not in states:
        raise ValueError("strict set lacks a proven recurrent boundary state")
    if args.logarithmic and (args.append_gain <= 0 or args.odd_allowance < 0 or
            3 ** args.append_gain <= 2 ** (args.append_gain + args.odd_allowance)):
        raise ValueError("the logarithmic drift is not strictly positive")
    d = 3 + args.intermediate
    terminal = [1, 1, 1] + (args.terminal or [1] * args.intermediate)
    if len(terminal) != d or min(terminal) < 0:
        raise ValueError("bad terminal vector")
    args.output.mkdir(parents=True, exist_ok=True)
    sys.path.insert(0, str(args.upstream / "prover"))
    import main as upstream_main
    import rules as upstream_rules
    system = upstream_rules.parserules(str(args.upstream / "rules/collatz-T.srs"), False)
    if subprocess.check_output(["git", "diff", "HEAD", "--", "prover",
                                "rules/collatz-T.srs"], cwd=args.upstream):
        raise ValueError("upstream encoder or rules were modified")
    system.full = False
    for rule in system.rules:
        rule.strict = False
    if args.logarithmic:
        system.rules = [r for r in system.rules
                        if r.left not in (("a", "d"), ("b", "d"))]
    config = SimpleNamespace(interpretation="natural", negwidth=0,
        dimension=d, resultwidth=args.width - 1, removeany=False,
        inputwidth=args.input_width - 1, marktop=None, markbot=None)
    encoder = upstream_main.encode(system, config)
    if args.logarithmic:
        for symbol in ("a", "b", "g"):
            encoder.concatenate((symbol,), ("d",))

    def fix(key, value):
        if not 0 <= value <= config.resultwidth:
            raise ValueError("fixed value outside encoder range")
        for k in range(config.resultwidth):
            variable = encoder.index((*key, k))
            encoder.add((variable if k < value else -variable,))

    for name, mapping in MAPS.items():
        for i in range(d):
            fix(("v", (name,), i), 0)
            for j in range(3):
                fix(("M", (name,), i, j), int(i < 3 and j == mapping[i]))
    for i in range(d):
        fix(("v", ("c",), i), 0)
        fix(("v", ("d",), i), terminal[i])
        for j in range(d):
            fix(("M", ("c",), i, j), int(i == 0 and j == 1))
            fix(("M", ("d",), i, j), 0)
    if args.logarithmic:
        for i in range(3):
            lower = ("append_lower", i)
            fix(lower, terminal[i] + args.append_gain)
            for symbol in ("a", "b"):
                encoder.lessorequal(lower, ("v", (symbol, "d"), i))
            # Unary exact inequality v(gd) <= v(bd) + allowance.
            for bit in range(args.odd_allowance, config.resultwidth):
                encoder.add((-encoder.index(("v", ("g", "d"), i, bit)),
                             encoder.index(("v", ("b", "d"), i,
                                            bit - args.odd_allowance))))
        for i in range(3, d):
            for symbol in ("a", "b"):
                encoder.lessorequal(("v", ("d",), i),
                                    ("v", (symbol, "d"), i))
            encoder.lessorequal(("v", ("g", "d"), i),
                                ("v", ("b", "d"), i))
    else:
        left, right = (("a", "d"), ("d",)) if args.strict == "even" else (
            ("b", "d"), ("g", "d"))
        for i in states:
            encoder.less(("v", right, i), ("v", left, i))
    cnf_root = Path("/dev/shm/collatz-ninehour-cnfs")
    cnf_root.mkdir(exist_ok=True)
    cnf = cnf_root / (args.output.name + ".cnf")
    with cnf.open("w") as stream:
        encoder.dimacs(file=stream)
    summary = {"status": "solver_running", "started_unix": time.time(),
        "pythonhashseed": os.environ.get("PYTHONHASHSEED", "randomized-unrecorded"),
        "strict_core_states": states,
        "parameters": {k: str(v) if isinstance(v, Path) else v
                       for k, v in vars(args).items()},
        "upstream_commit": subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=args.upstream).decode().strip(),
        "solver_sha256": hashlib.sha256(args.solver.read_bytes()).hexdigest(),
        "variables": len(encoder.variables), "clauses": len(encoder.clauses),
        "cnf_sha256": hashlib.sha256(cnf.read_bytes()).hexdigest()}
    path = args.output / "summary.json"
    encoder.clauses.clear()
    gc.collect()
    path.write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary), flush=True)
    model_path = args.output / "solver.out"
    command = [str(args.solver), "--seed=" + str(args.seed), "--phase=false",
               "--forcephase=true", str(cnf)]
    try:
        with model_path.open("w") as output, (args.output / "solver.err").open("w") as error:
            result = subprocess.run(command, stdout=output, stderr=error,
                                    timeout=args.seconds, check=False)
    except subprocess.TimeoutExpired:
        summary["status"] = "timeout"
        cnf.unlink(missing_ok=True)
        path.write_text(json.dumps(summary, indent=2) + "\n")
        return
    summary["returncode"] = result.returncode
    if result.returncode != 10:
        cnf.unlink(missing_ok=True)
        summary["status"] = ("bounded_unsat_solver_report_only" if result.returncode == 20
                             else "solver_error")
        path.write_text(json.dumps(summary, indent=2) + "\n")
        print(json.dumps(summary), flush=True)
        return
    model = {}
    for line in model_path.read_text().splitlines():
        if line.startswith("v "):
            for token in line.split()[1:]:
                literal = int(token)
                if literal:
                    if abs(literal) in model and model[abs(literal)] != (literal > 0):
                        raise ValueError("inconsistent solver assignment")
                    model[abs(literal)] = literal > 0
    checked_clauses = 0
    with cnf.open() as stream:
        for line in stream:
            if line.startswith(("p", "c")) or not line.strip():
                continue
            clause = [int(x) for x in line.split()]
            if clause[-1:] != [0]:
                raise ValueError("unexpected DIMACS clause framing")
            if not any(abs(lit) in model and model[abs(lit)] == (lit > 0)
                       for lit in clause[:-1]):
                summary["status"] = "rejected_sat_witness"
                summary["first_unsatisfied_clause"] = checked_clauses
                summary["assigned_variables"] = len(model)
                path.write_text(json.dumps(summary, indent=2) + "\n")
                cnf.unlink(missing_ok=True)
                raise ValueError("model fails encoded clause; see exact failure receipt")
            checked_clauses += 1
    cnf.unlink(missing_ok=True)
    if checked_clauses != summary["clauses"]:
        raise ValueError("DIMACS clause count changed")
    matrices = {}
    for name in MAPS:
        matrices[name] = [[sum(model[encoder.variables[("M", (name,), i, j, k)]]
                              for k in range(config.resultwidth))
                           for j in range(d)] for i in range(d)]
    certificate = {"matrices": matrices, "terminal": terminal,
                   "strict_boundary": args.strict, "strict_core_states": states}
    if args.logarithmic:
        certificate.update(mode="logarithmic", append_gain=args.append_gain,
                           odd_allowance=args.odd_allowance)
    verification = check(certificate)
    (args.output / "certificate.json").write_text(json.dumps(certificate, indent=2) + "\n")
    (args.output / "verification.json").write_text(json.dumps(verification, indent=2) + "\n")
    summary["status"] = "exact_global_selector_candidate_checked"
    summary["verification"] = verification
    path.write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
