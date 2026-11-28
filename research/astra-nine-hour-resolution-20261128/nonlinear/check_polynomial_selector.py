"""Exact coefficient checker for a nonlinear stateful Collatz certificate.

Polynomials act on a natural score while a finite core tracks the represented
mixed-radix integer modulo three. No SAT code is imported by this checker.
"""

import argparse
import json
from pathlib import Path

MAPS = {"a": (0, 2, 1), "b": (1, 0, 2), "e": (0, 0, 0),
        "f": (1, 1, 1), "g": (2, 2, 2)}
CARRIES = [("ae", "ea"), ("af", "eb"), ("ag", "fa"),
           ("be", "fb"), ("bf", "ga"), ("bg", "gb")]


def require(value, message):
    if not value:
        raise ValueError(message)


def trim(poly):
    poly = list(poly)
    while len(poly) > 1 and not poly[-1]:
        poly.pop()
    return poly


def add(a, b):
    out = [0] * max(len(a), len(b))
    for p in (a, b):
        for i, x in enumerate(p):
            out[i] += x
    return trim(out)


def multiply(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return trim(out)


def compose(outer, inner):
    out = [0]
    for coefficient in reversed(outer):
        out = add(multiply(out, inner), [coefficient])
    return trim(out)


def word(polynomials, symbols, state):
    out = [0, 1]
    for s in symbols:
        out = compose(polynomials[s][state], out)
        state = MAPS[s][state]
    return out, state


def evaluate(poly, x):
    out = 0
    for c in reversed(poly):
        out = out * x + c
    return out


def dominates(left, right, gap=0):
    right = add(right, [gap])
    return all((left[i] if i < len(left) else 0) >=
               (right[i] if i < len(right) else 0)
               for i in range(max(len(left), len(right))))


def check(certificate, allow_control=False):
    ps = certificate["polynomials"]
    initial = certificate["initial_score"]
    strict = certificate["strict_boundary"]
    states = certificate.get("strict_core_states", [1] if strict == "even" else [2])
    omitted = certificate.get("omitted_boundary")
    require(allow_control or omitted is None, "a control omits an ordinary boundary")
    require(omitted in (None, "odd", "even"), "invalid control omission")
    require(type(initial) is int and initial >= 0, "invalid initial score")
    require(strict in ("even", "odd"), "invalid strict boundary")
    require(type(states) is list and states and len(set(states)) == len(states),
            "invalid strict core states")
    require(all(type(s) is int and 0 <= s < 3 for s in states), "invalid core state")
    require((1 if strict == "even" else 2) in states,
            "strict set lacks a proved recurrent boundary state")
    require(set(ps) == set(MAPS), "wrong alphabet")
    for s in ps:
        require(len(ps[s]) == 3, "wrong number of core states")
        for p in ps[s]:
            require(type(p) is list and p and
                    all(type(x) is int and x >= 0 for x in p),
                    "polynomial coefficients must be natural")
    for left, right in CARRIES:
        for state in range(3):
            a, ar = word(ps, left, state)
            b, br = word(ps, right, state)
            require(ar == br, "administrative residue mismatch")
            require(dominates(a, b), f"carry coefficient failure {left}, state {state}")
    for left, right in (("e", "b"), ("f", "aa"), ("g", "ab")):
        a, ar = word(ps, left, 1)
        b, br = word(ps, right, 1)
        require(ar == br, "head residue mismatch")
        require(evaluate(a, initial) >= evaluate(b, initial),
                f"left-boundary failure {left}")
    for state in range(3):
        if omitted != "even":
            require(dominates(ps["a"][state], [0, 1],
                              int(strict == "even" and state in states)),
                    f"even coefficient failure, state {state}")
        if omitted != "odd":
            require(dominates(ps["b"][state], ps["g"][state],
                              int(strict == "odd" and state in states)),
                    f"odd coefficient failure, state {state}")
    return {"result": "all exact coefficient inequalities hold",
            "scope": "proper-system control only" if omitted else
                     "sufficient for every positive ordinary orbit to reach one",
            "maximum_degree": max(len(trim(p)) - 1 for s in ps.values() for p in s),
            "strict_boundary": strict, "strict_core_states": states,
            "initial_score": initial}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", type=Path)
    parser.add_argument("--allow-control", action="store_true")
    args = parser.parse_args()
    print(json.dumps(check(json.loads(args.certificate.read_text()), args.allow_control), indent=2))
