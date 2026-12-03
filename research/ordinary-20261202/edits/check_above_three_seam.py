"""Generate and replay the two physical endpoint refutations above 3s."""

import argparse
import lzma
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
CREATIVE = HERE.parent / "creative"
sys.path.insert(0, str(CREATIVE))
from check_five_edge_seam import Formula, STEPS, stencil


def build(gap):
    if gap not in (1, 2):
        raise ValueError("the supplied cases have displacement 1 or 2")
    formula = Formula()
    variables = {}

    def bit(row, position):
        if row == "source" and (position <= 0 or position == gap):
            return 1 if position == 0 else -1
        if row == "arrival" and (position >= gap or position == 0):
            return -1 if position == gap else 1
        key = row, position
        if key not in variables:
            variables[key] = formula.variable()
        return variables[key]

    for steps in STEPS + ((1, 1, 2, 3, 4, 5),):
        coefficients = stencil(steps)
        exits = {1: [], -1: []}
        for cut in range(-gap, sum(steps) + 1):
            row = {name: [(bit(name, j - cut), weight) for j, weight in coefficients]
                   for name in ("source", "arrival", "before", "after")}
            middle = ([(v, 3 * w) for v, w in row["source"]]
                      + [(v, 2 * w) for v, w in row["arrival"]])
            attainable = {0}
            for variable, weight in middle:
                if variable != -1:
                    shifted = {value + weight for value in attainable}
                    attainable = shifted if variable == 1 else attainable | shifted
            for before in range(-6, 7):
                for after in range(-6, 7):
                    for target in (269, 512, 525, -269, -512, -525):
                        remainder = target - 27 * before - 32 * after
                        middle_value, residual = divmod(remainder, 12)
                        if residual or middle_value not in attainable:
                            continue
                        witness = formula.candidate((
                            formula.equals(row["before"], before),
                            formula.equals(row["after"], after),
                            formula.equals(middle, middle_value),
                        ))
                        if witness != -1:
                            exits[1 if target > 0 else -1].append(witness)
        for possible in exits.values():
            formula.add(possible)
    for position in range(1, gap):
        formula.add((-bit("source", position), bit("arrival", position)))
    return formula


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gap", type=int, choices=(1, 2), required=True)
    parser.add_argument("--write-cnf", type=Path, help="emit the DIMACS formula only")
    args = parser.parse_args()
    formula = build(args.gap)
    expected = {1: 86736, 2: 100936}
    if len(formula.clauses) != expected[args.gap]:
        raise ArithmeticError("unexpected endpoint formula")
    with tempfile.TemporaryDirectory() as folder:
        temp = Path(folder)
        cnf = args.write_cnf or temp / "seam.cnf"
        formula.write(cnf)
        print("displacement", args.gap, "variables", formula.variables,
              "clauses", len(formula.clauses), flush=True)
        if args.write_cnf:
            return
        proof = temp / "seam.rup"
        with lzma.open(HERE / f"above_three_{args.gap}.rup.xz", "rb") as src, proof.open("wb") as dst:
            shutil.copyfileobj(src, dst)
        executable = temp / "check-rup"
        subprocess.run(["c++", "-O2", "-std=c++17", str(CREATIVE / "check_seam_rup.cpp"),
                        "-o", str(executable)], check=True)
        subprocess.run([str(executable), str(cnf), str(proof)], check=True)


if __name__ == "__main__":
    main()
