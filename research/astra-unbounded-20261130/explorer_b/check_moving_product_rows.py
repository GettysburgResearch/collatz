"""Replay count and state identities on complete small binary cylinders."""
from hashlib import sha256
import json
from math import prod


def shortcut(value):
    bit = value & 1
    return (3 * value + 1) // 2 if bit else value // 2, bit


def insertion(source, horizon, factors, dates):
    value, grade = source, 0
    for t in range(horizon + 1):
        value *= prod(p for p, date in zip(factors, dates) if date == t)
        if t < horizon:
            value, bit = shortcut(value)
            grade += bit
    return value, grade


def quotient(source, horizon, p, date):
    value, grade = source, 0
    for t in range(horizon + 1):
        if t == date:
            value //= p
        if t < horizon:
            value, bit = shortcut(value)
            grade += bit
    return value, grade


def check(test, message):
    if not test:
        raise ArithmeticError(message)


def check_pool(first, second, slope, ledger):
    for (x, grade), (y, next_grade) in zip(first, second):
        check(grade == next_grade, "prefix grade changes across lifts")
        check(y - x == slope * 3**grade, "endpoint affine slope")
    full = len(set(first)) == 1
    check(full == (len(set(second)) == 1), "whole-family lift invariance")
    ledger.update(bytes((full,)))
    for state, grade in first:
        ledger.update(f"{state},{grade}\n".encode("ascii"))
    return int(full)


def main():
    horizon, cutoff = 11, 3
    modulus = 2**horizon
    schedule_dates = [(i, j) for i in range(cutoff + 1)
                      for j in range(cutoff + 1)]
    insertion_hits, quotient_hits, pools, comparisons = 0, 0, 0, 0
    ledger = sha256()
    for residue in range(modulus):
        q = modulus + residue
        for p, r in [(5, 0), (127, 63), (2**41 + 1, 2**40)]:
            q1, q2 = p*q + r, p*(q + modulus) + r
            first = [quotient(q1, horizon, p, k) for k in range(cutoff + 1)]
            second = [quotient(q2, horizon, p, k) for k in range(cutoff + 1)]
            quotient_hits += check_pool(first, second, 1, ledger)
            comparisons += len(first)
            pools += 1
        first = [insertion(q, horizon, (3, 5), dates) for dates in schedule_dates]
        second = [insertion(q + modulus, horizon, (3, 5), dates)
                  for dates in schedule_dates]
        insertion_hits += check_pool(first, second, 15, ledger)
        comparisons += len(first)
        pools += 1
    print(json.dumps({"horizon": horizon, "cutoff": cutoff,
                      "whole_binary_residue_system": modulus,
                      "two_lift_pools": pools, "two_lift_arm_replays": comparisons,
                      "successful_insertion_pools": insertion_hits,
                      "successful_quotient_pools": quotient_hits,
                      "ledger_sha256": ledger.hexdigest()}, indent=2))


if __name__ == "__main__":
    main()
