"""Generate the physical seam formula and check its supplied RUP refutation."""

import argparse
from functools import cache
import hashlib
import lzma
from pathlib import Path
import shutil
import subprocess
import tempfile


HERE = Path(__file__).resolve().parent
STEPS = ((1,1,2,3,3), (1,1,2,3,4), (1,1,2,3,5), (1,2,3,4,5),
         (1,2,3,4,7), (1,2,3,5,7), (1,2,3,5,8), (1,3,4,5,6),
         (1,3,4,5,7), (2,2,4,6,6))
FORMULA_SHA256 = 'e08ce5c1e511d1b3eeb61dc8d63cff27cbd65b3ee29eca56464eb90309b5305c'
PROOF_SHA256 = 'e6924409d45f84e2ac2cdb9b0ce4295cf6de3cf98d033706bf47cfe34c2cc6b1'


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def stencil(strides):
    coefficients = [1]
    for stride in strides:
        new = [0] * (len(coefficients) + stride)
        for j, weight in enumerate(coefficients):
            new[j] -= weight
            new[j + stride] += weight
        coefficients = new
    require(sum(abs(w) for w in coefficients) <= 12, 'stencil mass')
    return tuple((j, w) for j, w in enumerate(coefficients) if w)


class Formula:
    """Integer literals ±1 are fixed true/false. Other variables start at two."""

    def __init__(self):
        self.variables = 1
        self.clauses = [[1]]

    def variable(self):
        self.variables += 1
        return self.variables

    def add(self, literals):
        literals = set(literals)
        if 1 in literals or any(-lit in literals for lit in literals):
            return
        self.clauses.append(sorted(literals - {-1}, key=lambda lit: (abs(lit), lit < 0)))

    @cache
    def sum_node(self, terms, target):
        """Literal equivalent to the exact weighted Boolean sum equalling target."""
        if not terms:
            return 1 if target == 0 else -1
        if target < sum(min(0, w) for _, w in terms) or target > sum(max(0, w) for _, w in terms):
            return -1
        (variable, weight), remaining = terms[0], terms[1:]
        low = self.sum_node(remaining, target)
        high = self.sum_node(remaining, target - weight)
        if low == high:
            return low
        if (low, high) == (-1, 1):
            return variable
        if (low, high) == (1, -1):
            return -variable
        z = self.variable()
        self.add((-z, -variable, high))
        self.add((-z, variable, low))
        self.add((z, -variable, -high))
        self.add((z, variable, -low))
        return z

    def equals(self, terms, target):
        fixed = sum(w for v, w in terms if v == 1)
        free = tuple(sorted((v, w) for v, w in terms if v > 1))
        return self.sum_node(free, target - fixed)

    def candidate(self, conditions):
        """An optional witness can be chosen only if every condition holds."""
        if -1 in conditions:
            return -1
        witness = self.variable()
        for condition in conditions:
            self.add((-witness, condition))
        return witness

    def write(self, path):
        with path.open('w', encoding='ascii', newline='\n') as out:
            print('p cnf', self.variables, len(self.clauses), file=out)
            for clause in self.clauses:
                print(*clause, 0, file=out)


def build_formula():
    polynomials = sorted(map(stencil, STEPS), key=lambda p: (p[-1][0], p))
    f = Formula()
    width = max(p[-1][0] for p in polynomials)
    sites = range(-width, width)
    before = {y: f.variable() for y in sites}
    after = {y: f.variable() for y in sites}
    source = {y: -1 if y < 0 else f.variable() for y in sites}
    arrival = {y: 1 if y >= 0 else f.variable() for y in sites}
    for polynomial in polynomials:
        signs = [[], []]
        for cut in range(1, polynomial[-1][0] + 1):
            for side in (-1, 1):
                bound = sum(max(0, 3*side*w) if j >= cut else max(0, -2*side*w)
                            for j, w in polynomial)
                require(bound <= 20, 'physical cut forcing exceeds twenty')
            e = [(before[j-cut], w) for j, w in polynomial]
            b = [(after[j-cut], w) for j, w in polynomial]
            middle = ([(source[j-cut], 3*w) for j, w in polynomial]
                      + [(arrival[j-cut], 2*w) for j, w in polynomial])
            for index, sign in enumerate((-1, 1)):
                for de, combined, db in ((3,5,4), (3,13,1), (-1,14,4)):
                    witness = f.candidate((f.equals(e, sign*de), f.equals(middle, sign*combined),
                                           f.equals(b, sign*db)))
                    if witness != -1:
                        signs[index].append(witness)
        for choices in signs:
            f.add(choices)
    require((f.variables, len(f.clauses)) == (24950, 90425), 'formula dimensions')
    return f


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write-cnf', type=Path, help='write the formula for use by an independent checker')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as folder:
        temp = Path(folder)
        cnf = args.write_cnf if args.write_cnf else temp / 'seam.cnf'
        build_formula().write(cnf)
        require(hashlib.sha256(cnf.read_bytes()).hexdigest() == FORMULA_SHA256, 'formula digest')
        print('physical formula verified: 24,950 variables, 90,425 clauses', flush=True)
        if args.write_cnf:
            return
        compressed = HERE / 'five_edge_seam.rup.xz'
        require(hashlib.sha256(compressed.read_bytes()).hexdigest() == PROOF_SHA256, 'refutation digest')
        rup = temp / 'seam.rup'
        with lzma.open(compressed, 'rb') as source, rup.open('wb') as destination:
            shutil.copyfileobj(source, destination)
        executable = temp / 'check-rup'
        subprocess.run(['c++', '-O2', '-std=c++17', str(HERE / 'check_seam_rup.cpp'), '-o', str(executable)], check=True)
        subprocess.run([str(executable), str(cnf), str(rup)], check=True)


if __name__ == '__main__':
    main()
