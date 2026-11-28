#!/usr/bin/env python3
"""Check one matrix-interpretation stage with Python integers, independently.

No SAT encoder or upstream decoder is imported.  Arctic -infinity is JSON null.
This checks the algebraic certificate, not the published rewrite/Collatz or
dependency-pair equivalence theorem.  A partial removal is not a full proof.
"""
import argparse
import json
from pathlib import Path


def require(condition, message):
    if not condition:
        raise ValueError(message)


def compose(left, right, kind):
    a, b = left["matrix"], right["matrix"]
    x, y = left["vector"], right["vector"]
    d = len(a)
    if kind == "natural":
        matrix = [[sum(a[i][k] * b[k][j] for k in range(d))
                   for j in range(d)] for i in range(d)]
        vector = [x[i] + sum(a[i][k] * y[k] for k in range(d))
                  for i in range(d)]
        return {"matrix": matrix, "vector": vector}

    def maximum(values):
        finite = [v for v in values if v is not None]
        return max(finite) if finite else None

    def product(u, v):
        return None if u is None or v is None else u + v

    matrix = [[maximum(product(a[i][k], b[k][j]) for k in range(d))
               for j in range(d)] for i in range(d)]
    vector = None if x is None else [
        maximum([x[i]] + [product(a[i][k], y[k]) for k in range(d)])
        for i in range(d)
    ]
    return {"matrix": matrix, "vector": vector}


def interpret(word, symbols, kind):
    require(bool(word), "empty word is outside this certificate format")
    value = symbols[word[0]]
    for symbol in word[1:]:
        value = compose(value, symbols[symbol], kind)
    return value


def check(stage):
    kind, full = stage["kind"], stage["full"]
    require(kind in {"natural", "arctic"}, "unsupported interpretation")
    symbols = stage["symbols"]
    d = stage["dimension"]
    require(isinstance(d, int) and d >= 1, "invalid dimension")
    for name, value in symbols.items():
        matrix, vector = value["matrix"], value["vector"]
        require(len(matrix) == d and all(len(row) == d for row in matrix),
                "invalid matrix shape: " + name)
        require((vector is None and kind == "arctic" and full) or
                (isinstance(vector, list) and len(vector) == d),
                "invalid vector shape: " + name)
        entries = [x for row in matrix for x in row]
        entries += [] if vector is None else vector
        for x in entries:
            require((x is None and kind == "arctic") or type(x) is int,
                    "nonintegral coefficient: " + name)
            if kind == "natural" or full:
                require(x is None or x >= 0, "negative natural/full weight")
        if full:
            require(matrix[0][0] is not None and
                    matrix[0][0] >= (1 if kind == "natural" else 0),
                    "context monotonicity failed: " + name)
        elif kind == "arctic":
            require((matrix[0][0] is not None and matrix[0][0] >= 0) or
                    (vector[0] is not None and vector[0] >= 0),
                    "arctic domain preservation failed: " + name)

    def ge(x, y):
        return y is None or (x is not None and x >= y)

    def gt(x, y):
        return (x is None and y is None) or (
            x is not None and (y is None or x > y))

    removable = []
    for index, rule in enumerate(stage["rules"]):
        left = interpret(rule["left"], symbols, kind)
        right = interpret(rule["right"], symbols, kind)
        pairs = [(left["matrix"][i][j], right["matrix"][i][j])
                 for i in range(d) for j in range(d)]
        if left["vector"] is not None:
            pairs += list(zip(left["vector"], right["vector"]))
        require(all(ge(x, y) for x, y in pairs),
                "weak rule comparison failed: " + str(index))
        strict = (left["vector"][0] > right["vector"][0]
                  if kind == "natural" else all(gt(x, y) for x, y in pairs))
        if rule["strict"] and strict and (full or rule["top"]):
            removable.append(index)
    require(bool(removable), "no strict rule is removed")
    require(removable == stage["removed_indices"], "removal list mismatch")
    return {"checked_rules": len(stage["rules"]), "removed": removable,
            "remaining_strict": sum(r["strict"] for r in stage["rules"]) -
                                len(removable),
            "scope": "one exact algebraic stage; no Collatz conclusion alone"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    args = parser.parse_args()
    print(json.dumps(check(json.loads(args.certificate.read_text())), indent=2))
