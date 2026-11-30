#!/usr/bin/env python3
"""Exact finite interfaces for HARDY_FIXED_CURRENT_OBSTRUCTION.md."""

from collections import defaultdict
from fractions import Fraction
import hashlib
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def step(n):
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2


def children(y):
    require(y > 0 and y % 2 == 1 and y % 3 != 0, "invalid odd unit")
    candidates = (3, 5, 7) if y % 3 == 2 else (4, 6, 8)
    result = []
    for exponent in candidates:
        numerator = 2**exponent * y - 1
        require(numerator % 3 == 0, "nonintegral predecessor")
        x = numerator // 3
        require(x > y and x % 2 == 1, "nonincreasing or even predecessor")
        if x % 3:
            result.append((x, exponent))
    require(len(result) == 2, "two-child rule failed")
    return result


def current(root, depth):
    require(depth >= 1, "positive depth required")
    raw = defaultdict(Fraction)
    seen_odd = {root}
    layer = [(root, Fraction(0))]
    odd_counts = []
    odd_square_mass = []
    odd_absolute_mass = []
    for date in range(1, depth + 1):
        next_layer = []
        for y, parent_current in layer:
            pair = children(y)
            for branch, (x, exponent) in enumerate(pair):
                require(x not in seen_odd, "repeated selected odd vertex")
                seen_odd.add(x)
                flow = Fraction(1 if branch == 0 else -1) if date == 1 else parent_current / 2
                next_layer.append((x, flow))
                z = x
                for _ in range(exponent):
                    raw[z] += flow
                    z = step(z)
                require(z == y, "raw path failed to reach its odd parent")
        layer = next_layer
        odd_counts.append(len(layer))
        odd_square_mass.append(sum((flow * flow for _, flow in layer), Fraction(0)))
        odd_absolute_mass.append(sum((abs(flow) for _, flow in layer), Fraction(0)))
    raw = {n: value for n, value in raw.items() if value}
    pushed = defaultdict(Fraction)
    for n, value in raw.items():
        pushed[step(n)] += value
    residual = {n: pushed[n] - raw.get(n, Fraction(0)) for n in set(pushed) | set(raw)}
    residual = {n: value for n, value in residual.items() if value}
    expected = {n: -flow for n, flow in layer}
    require(residual == expected, "interior flow or leaf residual mismatch")
    energy = sum((value * value for value in raw.values()), Fraction(0))
    residual_energy = sum((value * value for value in residual.values()), Fraction(0))
    require(energy <= 60, "uniform square summability bound failed")
    require(residual_energy == Fraction(4, 2**depth), "residual norm formula failed")
    for date, (count, square, absolute) in enumerate(zip(odd_counts, odd_square_mass, odd_absolute_mass), 1):
        require(count == 2**date, "odd generation size mismatch")
        require(square == Fraction(4, 2**date), "odd square mass mismatch")
        require(absolute == 2, "odd absolute mass mismatch")
    require(raw.get(root, 0) == 0, "root leakage")
    return raw, {
        "root": root,
        "depth": depth,
        "odd_vertices": len(seen_odd),
        "nonzero_raw_vertices": len(raw),
        "square_norm": str(energy),
        "residual_square_norm": str(residual_energy),
    }


def main():
    branch_cases = 0
    for y in range(1, 10002, 2):
        if y % 3:
            for x, exponent in children(y):
                z = x
                odd_departures = 0
                for _ in range(exponent):
                    odd_departures += z % 2
                    z = step(z)
                require(z == y and odd_departures == 1, "branch physical replay failed")
            branch_cases += 1
    require(children(1) == [(5, 4), (85, 8)], "root branch control failed")
    records = []
    for depth in (1, 2, 3, 5, 8, 12):
        _, record = current(1, depth)
        records.append(record)
    roots = []
    spine = 1
    for _ in range(8):
        left, right = children(spine)
        roots.append(left[0])
        spine = right[0]
    supports = []
    for root in roots:
        raw, record = current(root, 7)
        records.append(record)
        require(all(not set(raw).intersection(other) for other in supports), "antichain supports overlap")
        supports.append(set(raw))
    payload = {
        "status": "passed",
        "two_child_cases": branch_cases,
        "current_cases": len(records),
        "disjoint_current_roots": roots,
        "records": records,
        "scope": "exact finite raw-flow interfaces; infinite proof remains written",
    }
    encoded = json.dumps(payload, sort_keys=True, separators=(",", ":")).encode()
    payload["sha256"] = hashlib.sha256(encoded).hexdigest()
    print(json.dumps(payload, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
