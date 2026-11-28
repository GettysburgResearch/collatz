"""Independent exact checker for two-coordinate polynomial selectors.

The only imported operations are standard-library integer and JSON operations.
Coefficient comparisons are sufficient inequalities on the entire natural cone.
"""

import argparse
import json
from pathlib import Path

MAPS = {"a": (0, 2, 1), "b": (1, 0, 2), "e": (0, 0, 0),
        "f": (1, 1, 1), "g": (2, 2, 2)}
CARRIES = [("ae", "ea"), ("af", "eb"), ("ag", "fa"),
           ("be", "fb"), ("bf", "ga"), ("bg", "gb")]
ZERO = (0, 0)
IDENTITY = [{(1, 0): 1}, {(0, 1): 1}]


def require(value, message):
    if not value:
        raise ValueError(message)


def add(a, b):
    out = dict(a)
    for key, value in b.items():
        out[key] = out.get(key, 0) + value
    return {key: value for key, value in out.items() if value}


def multiply(a, b):
    out = {}
    for u, x in a.items():
        for v, y in b.items():
            key = tuple(s + t for s, t in zip(u, v))
            out[key] = out.get(key, 0) + x * y
    return {key: value for key, value in out.items() if value}


def power(poly, exponent):
    out = {ZERO: 1}
    for _ in range(exponent):
        out = multiply(out, poly)
    return out


def compose(outer, inner):
    out = {}
    for powers, coefficient in outer.items():
        term = {ZERO: coefficient}
        for poly, exponent in zip(inner, powers):
            term = multiply(term, power(poly, exponent))
        out = add(out, term)
    return out


def word(polynomials, symbols, state):
    out = IDENTITY
    for symbol in symbols:
        out = [compose(p, out) for p in polynomials[symbol][state]]
        state = MAPS[symbol][state]
    return out, state


def evaluate(poly, initial):
    return sum(c * initial[0] ** p[0] * initial[1] ** p[1]
               for p, c in poly.items())


def dominates(left, right, gap=0):
    rhs = add(right, {ZERO: gap})
    return all(left.get(key, 0) >= value for key, value in rhs.items())


def check(certificate, allow_control=False):
    initial = certificate["initial_score"]
    strict = certificate["strict_boundary"]
    omitted = certificate.get("omitted_boundary")
    require(omitted in (None, "even", "odd"), "invalid boundary omission")
    require(omitted is None or allow_control, "a control omits an ordinary boundary")
    require(strict in ("even", "odd"), "invalid strict boundary")
    require(omitted != strict, "strict boundary was omitted")
    require(type(initial) is list and len(initial) == 2 and
            all(type(x) is int and x >= 0 for x in initial), "invalid initial vector")
    states = certificate.get("strict_core_states", [1] if strict == "even" else [2])
    require(type(states) is list and states and len(states) == len(set(states)) and
            all(type(r) is int and 0 <= r < 3 for r in states), "invalid strict states")
    require((1 if strict == "even" else 2) in states, "missing recurrent marked state")
    monomials = certificate["monomials"]
    require(type(monomials) is list and monomials and
            all(type(v) is list and len(v) == 2 and
                all(type(d) is int and d >= 0 for d in v) for v in monomials),
            "invalid monomials")
    monomials = [tuple(v) for v in monomials]
    require(len(set(monomials)) == len(monomials), "duplicate monomials")
    raw = certificate["polynomials"]
    require(set(raw) == set(MAPS), "wrong alphabet")
    ps = {}
    for symbol, rows in raw.items():
        require(type(rows) is list and len(rows) == 3, "wrong residue count")
        ps[symbol] = []
        for row in rows:
            require(type(row) is list and len(row) == 2, "wrong score dimension")
            decoded = []
            for poly in row:
                require(type(poly) is list and len(poly) == len(monomials) and
                        all(type(c) is int and c >= 0 for c in poly),
                        "invalid coefficient vector")
                decoded.append({m: c for m, c in zip(monomials, poly) if c})
            ps[symbol].append(decoded)
    for left, right in CARRIES:
        for state in range(3):
            a, ar = word(ps, left, state)
            b, br = word(ps, right, state)
            require(ar == br, "carry residue mismatch")
            for coordinate in range(2):
                require(dominates(a[coordinate], b[coordinate]),
                        f"carry failure {left}, state {state}, coordinate {coordinate}")
    for left, right in (("e", "b"), ("f", "aa"), ("g", "ab")):
        a, ar = word(ps, left, 1)
        b, br = word(ps, right, 1)
        require(ar == br, "head residue mismatch")
        for coordinate in range(2):
            require(evaluate(a[coordinate], initial) >= evaluate(b[coordinate], initial),
                    f"head failure {left}, coordinate {coordinate}")
    for state in range(3):
        for coordinate in range(2):
            if omitted != "even":
                gap = int(strict == "even" and state in states and coordinate == 0)
                require(dominates(ps["a"][state][coordinate], IDENTITY[coordinate], gap),
                        f"even failure, state {state}, coordinate {coordinate}")
            if omitted != "odd":
                gap = int(strict == "odd" and state in states and coordinate == 0)
                require(dominates(ps["b"][state][coordinate], ps["g"][state][coordinate], gap),
                        f"odd failure, state {state}, coordinate {coordinate}")
    return {"result": "all exact multivariate coefficient inequalities hold",
            "scope": "proper-system control only" if omitted else
                     "sufficient for every positive ordinary orbit to reach one",
            "dimension": 2, "strict_boundary": strict, "strict_core_states": states,
            "maximum_total_degree": max((sum(m) for rows in ps.values()
                                         for row in rows for p in row for m in p), default=0)}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--allow-control", action="store_true")
    args = parser.parse_args()
    print(json.dumps(check(json.loads(args.certificate.read_text()), args.allow_control), indent=2))
