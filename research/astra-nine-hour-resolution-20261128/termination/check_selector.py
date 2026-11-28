#!/usr/bin/env python3
"""Exact checker for a sufficient canonical-string termination certificate.

The persistent three-state core tracks the mixed-radix value modulo three.
Extra states are unrestricted nonnegative natural matrix states.  The checker
does not import the SAT encoder.  No successful Collatz certificate is assumed.
"""
import argparse
import json
from pathlib import Path


MAPS = {"a": (0, 2, 1), "b": (1, 0, 2), "e": (0, 0, 0),
        "f": (1, 1, 1), "g": (2, 2, 2)}
CARRY = [("ae", "ea"), ("af", "eb"), ("ag", "fa"),
         ("be", "fb"), ("bf", "ga"), ("bg", "gb")]


def require(condition, message):
    if not condition:
        raise ValueError(message)


def mul(a, b):
    d = len(a)
    return [[sum(a[i][k] * b[k][j] for k in range(d))
             for j in range(d)] for i in range(d)]


def word(matrices, text):
    value = matrices[text[0]]
    for symbol in text[1:]:
        value = mul(value, matrices[symbol])
    return value


def row(a, b):
    return [sum(a[i] * b[i][j] for i in range(len(a)))
            for j in range(len(a))]


def column(a, b):
    return [sum(x * y for x, y in zip(r, b)) for r in a]


def check(certificate):
    matrices, terminal = certificate["matrices"], certificate["terminal"]
    strict = certificate["strict_boundary"]
    require(set(matrices) == set(MAPS), "wrong digit alphabet")
    require(strict in {"even", "odd"}, "unknown strict boundary")
    d = len(terminal)
    require(d > 3, "missing intermediate block")
    require(terminal[:3] == [1, 1, 1], "terminal core must be one")
    require(all(type(x) is int and x >= 0 for x in terminal),
            "invalid terminal vector")
    for name, matrix in matrices.items():
        require(len(matrix) == d and all(len(r) == d for r in matrix),
                "invalid matrix shape")
        require(all(type(x) is int and x >= 0 for r in matrix for x in r),
                "matrix is not natural")
        require(all(matrix[i][j] == int(j == MAPS[name][i])
                    for i in range(3) for j in range(3)), "wrong persistent core")
        require(all(matrix[i][j] == 0 for i in range(3, d)
                    for j in range(3)), "return into the persistent core")
    for left, right in CARRY:
        a, b = word(matrices, left), word(matrices, right)
        require(all(a[i][j] >= b[i][j] for i in range(d) for j in range(d)),
                "carry comparison failed: " + left)
    initial = [int(i == 1) for i in range(d)]
    for left, right in [("e", "b"), ("f", "aa"), ("g", "ab")]:
        a, b = row(initial, word(matrices, left)), row(initial, word(matrices, right))
        require(all(x >= y for x, y in zip(a, b)), "left boundary failed: " + left)
    even = [x - y for x, y in zip(column(matrices["a"], terminal), terminal)]
    odd = [x - y for x, y in zip(column(matrices["b"], terminal),
                               column(matrices["g"], terminal))]
    require(all(x >= 0 for x in even + odd), "right boundary is not weak")
    gap = even if strict == "even" else odd
    require(all(x >= 1 for x in gap[:3]), "strict boundary misses a core state")
    return {"dimension": d, "strict_boundary": strict,
            "minimum_core_decrease": min(gap[:3]),
            "result": "all exact sufficient canonical-string inequalities hold"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    args = parser.parse_args()
    print(json.dumps(check(json.loads(args.certificate.read_text())), indent=2))
