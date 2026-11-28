#!/usr/bin/env python3
"""Search the complete AYH system, retaining source pins and exact candidates.

The published encoder is imported from an explicitly supplied checkout.  Solver
models are checked against every CNF clause, and every candidate interpretation
is independently recomposed by check_interpretation.py using Python integers.
Timeouts and unproved bounded UNSAT reports are not mathematical obstructions.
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

from check_interpretation import check, interpret


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def dump(path, value):
    path.write_text(json.dumps(value, indent=2) + "\n")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--upstream", type=Path, required=True)
    parser.add_argument("--solver", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--cnf-root", type=Path,
                        default=Path("/dev/shm/collatz-ninehour-cnfs"))
    parser.add_argument("--kind", choices=["natural", "arctic"], required=True)
    parser.add_argument("--dimension", type=int, required=True)
    parser.add_argument("--width", type=int, required=True)
    parser.add_argument("--input-width", type=int)
    parser.add_argument("--negative-width", type=int, default=0)
    parser.add_argument("--dependency-pairs", action="store_true")
    parser.add_argument("--reverse", action="store_true")
    parser.add_argument("--tile", action="store_true")
    parser.add_argument("--seconds", type=int, default=3600)
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--rules", default="rules/collatz-T.srs")
    parser.add_argument("--resume-stages", type=Path,
                        help="recheck and replay accepted stages from this directory")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    args.cnf_root.mkdir(parents=True, exist_ok=True)
    require(args.width >= 2, "width must be at least two")
    sys.path.insert(0, str(args.upstream / "prover"))
    import main as upstream_main
    import rules as upstream_rules
    system = upstream_rules.parserules(str(args.upstream / args.rules), False)
    if args.reverse:
        system.reverserules()
    if args.dependency_pairs:
        system = upstream_rules.dp(system)
    if args.tile:
        system = upstream_rules.tile(system)
    require(not (args.kind == "natural" and args.negative_width),
            "natural weights must be nonnegative")
    require(not (system.full and args.negative_width),
            "negative arctic weights require a relative/top system")
    root_hash = subprocess.check_output(
        ["git", "rev-parse", "HEAD"], cwd=args.upstream).decode().strip()
    require(not subprocess.check_output(
        ["git", "diff", "HEAD", "--", "prover", args.rules],
        cwd=args.upstream), "upstream encoder or rules were changed")
    summary = {"upstream_commit": root_hash,
               "solver_sha256": hashlib.sha256(args.solver.read_bytes()).hexdigest(),
               "pythonhashseed": os.environ.get("PYTHONHASHSEED", "randomized-unrecorded"),
               "started_unix": time.time(),
               "parameters": {k: str(v) if isinstance(v, Path) else v
                              for k, v in vars(args).items()},
               "stages": [], "status": "running"}
    def rule_list():
        return [{"left": list(r.left), "right": list(r.right),
                 "strict": r.strict, "top": r.top} for r in system.rules]

    if args.resume_stages:
        summary["replayed_initial_stages"] = []
        for path in sorted(args.resume_stages.glob("stage_*/certificate.json")):
            certificate = json.loads(path.read_text())
            require(certificate["kind"] == args.kind and
                    certificate["full"] == system.full and
                    certificate["rules"] == rule_list(),
                    "resume stage does not match the current exact rules")
            verification = check(certificate)
            summary["replayed_initial_stages"].append({
                "source": str(path),
                "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                "verification": verification})
            copied = args.output / ("replayed_%02d.json" %
                                    (len(summary["replayed_initial_stages"]) - 1))
            dump(copied, certificate)
            deleted = set(certificate["removed_indices"])
            system.rules = [r for ri, r in enumerate(system.rules) if ri not in deleted]
            system.symbols = {(s,) for r in system.rules for s in r.left + r.right}
    summary_path = args.output / "summary.json"
    dump(summary_path, summary)
    deadline = time.monotonic() + args.seconds
    config = SimpleNamespace(
        interpretation=args.kind, negwidth=args.negative_width,
        dimension=args.dimension, resultwidth=args.width - 1, removeany=True,
        inputwidth=None if args.input_width is None else args.input_width - 1,
        marktop=None, markbot=None)

    while any(rule.strict for rule in system.rules):
        index = len(summary["stages"])
        directory = args.output / ("stage_%02d" % index)
        directory.mkdir(exist_ok=True)
        start = time.monotonic()
        encoder = upstream_main.encode(system, config)
        cnf = args.cnf_root / (args.output.name + "_stage_%02d.cnf" % index)
        with cnf.open("w") as stream:
            encoder.dimacs(file=stream)
        record = {"index": index, "variables": len(encoder.variables),
                  "clauses": len(encoder.clauses),
                  "cnf_sha256": hashlib.sha256(cnf.read_bytes()).hexdigest(),
                  "strict_before": sum(rule.strict for rule in system.rules),
                  "status": "solver_running"}
        summary["stages"].append(record)
        encoder.clauses.clear()
        gc.collect()
        dump(summary_path, summary)
        print(json.dumps(record), flush=True)
        remaining = deadline - time.monotonic()
        if remaining <= 0:
            record["status"] = summary["status"] = "timeout"
            dump(summary_path, summary)
            return
        model_path, log_path = directory / "solver.out", directory / "solver.err"
        command = [str(args.solver), "--seed=" + str(args.seed + index),
                   "--phase=false", "--forcephase=true", str(cnf)]
        record["solver_command"] = command
        try:
            with model_path.open("w") as output, log_path.open("w") as error:
                result = subprocess.run(command, stdout=output, stderr=error,
                                        timeout=remaining, check=False)
        except subprocess.TimeoutExpired:
            cnf.unlink(missing_ok=True)
            record["status"] = summary["status"] = "timeout"
            record["elapsed_seconds"] = time.monotonic() - start
            dump(summary_path, summary)
            print(json.dumps(record), flush=True)
            return
        record["returncode"] = result.returncode
        record["elapsed_seconds"] = time.monotonic() - start
        if result.returncode != 10:
            cnf.unlink(missing_ok=True)
            record["status"] = summary["status"] = (
                "bounded_unsat_solver_report_only" if result.returncode == 20
                else "solver_error")
            dump(summary_path, summary)
            print(json.dumps(record), flush=True)
            return
        model = {}
        for line in model_path.read_text().splitlines():
            if line.startswith("v "):
                for token in line.split()[1:]:
                    literal = int(token)
                    if literal:
                        require(abs(literal) not in model or
                                model[abs(literal)] == (literal > 0),
                                "conflicting SAT assignments")
                        model[abs(literal)] = literal > 0
        bad_clause, checked_clauses = None, 0
        with cnf.open() as stream:
            for line in stream:
                if line.startswith(("p", "c")) or not line.strip():
                    continue
                clause = [int(x) for x in line.split()]
                require(clause[-1:] == [0], "unexpected DIMACS clause framing")
                if not any(abs(lit) in model and model[abs(lit)] == (lit > 0)
                           for lit in clause[:-1]):
                    bad_clause = checked_clauses
                    break
                checked_clauses += 1
        cnf.unlink(missing_ok=True)
        if bad_clause is not None:
            record["status"] = summary["status"] = "rejected_sat_witness"
            record["first_unsatisfied_clause"] = bad_clause
            record["assigned_variables"] = len(model)
            dump(summary_path, summary)
            raise RuntimeError("SAT witness rejected; see exact failure receipt")
        require(checked_clauses == record["clauses"], "DIMACS clause count changed")

        def coefficient(key):
            bits = [model[encoder.variables[(*key, k)]]
                    for k in range(config.resultwidth)]
            require(bits == sorted(bits, reverse=True), "unordered coefficient")
            raw = sum(bits)
            return raw if args.kind == "natural" else (
                None if raw == 0 else raw - args.negative_width - 1)

        symbols = {}
        d = args.dimension
        for symbol in system.symbols:
            matrix = [[coefficient(("M", symbol, i, j)) for j in range(d)]
                      for i in range(d)]
            vector = None if args.kind == "arctic" and system.full else [
                coefficient(("v", symbol, i)) for i in range(d)]
            symbols[symbol[0]] = {"matrix": matrix, "vector": vector}
        certificate = {"kind": args.kind, "full": system.full,
                       "dimension": d, "symbols": symbols,
                       "rules": rule_list(),
                       "removed_indices": []}
        for ri, rule in enumerate(system.rules):
            if not rule.strict or not (system.full or rule.top):
                continue
            left = interpret(rule.left, symbols, args.kind)
            right = interpret(rule.right, symbols, args.kind)
            if args.kind == "natural":
                strict = left["vector"][0] > right["vector"][0]
            else:
                pairs = [(left["matrix"][i][j], right["matrix"][i][j])
                         for i in range(d) for j in range(d)]
                if left["vector"] is not None:
                    pairs += list(zip(left["vector"], right["vector"]))
                strict = all((x is None and y is None) or
                             (x is not None and (y is None or x > y))
                             for x, y in pairs)
            if strict:
                certificate["removed_indices"].append(ri)
        verification = check(certificate)
        dump(directory / "certificate.json", certificate)
        dump(directory / "verification.json", verification)
        record["status"] = "exact_stage_checked"
        record["verification"] = verification
        deleted = set(certificate["removed_indices"])
        system.rules = [r for ri, r in enumerate(system.rules) if ri not in deleted]
        system.symbols = {(s,) for r in system.rules for s in r.left + r.right}
        dump(summary_path, summary)
        print(json.dumps(record), flush=True)

    summary["status"] = "all_strict_rules_removed_exactly"
    summary["finished_unix"] = time.time()
    dump(summary_path, summary)
    print(json.dumps({"status": summary["status"]}), flush=True)


if __name__ == "__main__":
    main()
