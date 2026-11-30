"""Exact rational-cycle probes for periodic words in the boundary cover.

For a period with value a/(2**period-1), each binary shift corresponds to a
signed pair -r/q, 1-r/q.  A synchronized equal-grade merger of any such pair
excludes the periodic tail.  Periodic rational cycles of the pair, including
the accumulated grade difference, can certify permanent nonmerger.

This is an exploratory finite computation, not a classification theorem.
"""

import argparse
import json
from math import gcd


def shortcut_numerator(n, odd_denominator):
    return (3 * n + odd_denominator) // 2 if n % 2 else n // 2


def pair_status(r, q, horizon):
    x, y = -r, q - r
    gap = 0
    seen = {}
    for t in range(horizon + 1):
        if x == y:
            return ("merge" if gap == 0 else "same_state_wrong_grade", t, gap)
        # A repeated pair of physical states repeats both future words.
        # If the state pair is unequal, it can never subsequently meet.
        key = (x, y)
        if key in seen:
            return ("disjoint_periodic", t - seen[key], gap)
        seen[key] = t
        if t == horizon:
            return ("unresolved", t, gap)
        gap += x % 2 - y % 2
        x = shortcut_numerator(x, q)
        y = shortcut_numerator(y, q)
    raise RuntimeError("unreachable")


def primitive_period(a, p):
    bits = format(a, f"0{p}b")
    return not any(p % d == 0 and bits == bits[:d] * (p // d)
                   for d in range(1, p))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--period", type=int, default=14)
    parser.add_argument("--horizon", type=int, default=2000)
    args = parser.parse_args()
    if not (1 <= args.period <= 22 and 1 <= args.horizon <= 100000):
        raise ValueError("finite bounds out of range")
    rows = []
    for p in range(1, args.period + 1):
        excluded = unresolved = 0
        permanent = []
        q = 2**p - 1
        for a in range(1, q):
            if not primitive_period(a, p):
                continue
            # A cheap exact universal forbidden factor, including wrapping.
            bits = format(a, f"0{p}b")
            if "100" in (bits * 3):
                excluded += 1
                continue
            orbit = []
            r = a
            while r not in orbit:
                orbit.append(r)
                r = 2 * r % q
            statuses = [pair_status(r, q, args.horizon) for r in orbit]
            if any(s[0] == "merge" for s in statuses):
                excluded += 1
            elif any(s[0] == "unresolved" for s in statuses):
                unresolved += 1
            else:
                d = gcd(a, q)
                permanent.append({"bits": bits, "numerator": a // d,
                                  "denominator": q // d,
                                  "phase_certificates": statuses})
        rows.append({"period": p, "excluded": excluded,
                     "unresolved": unresolved, "permanent": permanent})
    print(json.dumps({"scope": "exact finite periodic rational-pair probes",
                      "horizon": args.horizon, "rows": rows}, indent=2))


if __name__ == "__main__":
    main()
