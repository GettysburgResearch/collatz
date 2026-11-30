"""Finite periodic-word census and exact rational cycle certificates.

An ordinary-boundary exclusion also uses the written affine-fusion theorem;
this program verifies only its rational-pilot hypotheses and the finite census.
"""

import json
from fractions import Fraction
from math import gcd

from probe_periodic_boundary_tails import pair_status, primitive_period, shortcut_numerator


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def cycle_certificate(v, q, bound=2000):
    seen = {}
    path = []
    while v not in seen and len(path) <= bound:
        seen[v] = len(path)
        path.append(v)
        v = shortcut_numerator(v, q)
    check(v in seen, ("unresolved rational orbit", q, path[0]))
    onset = seen[v]
    cycle = path[onset:]
    return {"onset": onset, "period": len(cycle),
            "odd_departures": sum(x % 2 for x in cycle),
            "cycle_numerators": cycle}


def native_trace(v, h):
    grade = 0
    for _ in range(h):
        grade += v % 2
        v = shortcut_numerator(v, 1)
    return grade, v


def verify_affine_pilots(a, q, maximum=32):
    for h in range(1, maximum + 1):
        residue = (2 ** h * a) % q
        prefix = (2 ** h * a) // q
        for increment in (0, 1):
            numerator = increment * q - residue
            grade = 0
            for _ in range(h):
                grade += numerator % 2
                numerator = shortcut_numerator(numerator, q)
            actual_grade, endpoint = native_trace(prefix + increment, h)
            check(actual_grade == grade, (a, q, h, "native grade"))
            check(Fraction(endpoint) == Fraction(3 ** grade * a + numerator, q),
                  (a, q, h, "native affine representative"))


def main():
    expected = {2: 2, 4: 4, 8: 24, 10: 30, 12: 48}
    rows = []
    total_noncorner = 0
    for period in range(2, 13):
        q0 = 2 ** period - 1
        records = []
        for a0 in range(1, q0):
            if not primitive_period(a0, period):
                continue
            bits = format(a0, f"0{period}b")
            if "100" in bits * 3:
                continue
            phase_status = []
            r = a0
            while True:
                phase_status.append(pair_status(r, q0, 2000))
                r = 2 * r % q0
                if r == a0:
                    break
            if any(s[0] == "merge" for s in phase_status):
                continue
            check(not any(s[0] == "unresolved" for s in phase_status),
                  (period, bits, "unresolved phase"))
            divisor = gcd(a0, q0)
            a, q = a0 // divisor, q0 // divisor
            left = cycle_certificate(-a, q)
            right = cycle_certificate(q - a, q)
            noncorner = left["odd_departures"] > 0 and right["odd_departures"] > 0
            check(noncorner == (period != 2), (period, bits, "corner classification"))
            verify_affine_pilots(a, q)
            total_noncorner += noncorner
            records.append({"bits": bits, "a": a, "q": q,
                            "all_phase_pair_certificates": phase_status,
                            "left": left, "right": right,
                            "ordinary_exclusion_hypotheses": noncorner})
        check(len(records) == expected.get(period, 0), (period, "survivor count"))
        rows.append({"period": period, "native_survivors": len(records),
                     "ordinary_exclusions": sum(x["ordinary_exclusion_hypotheses"] for x in records),
                     "records": records})
    check(total_noncorner == 106, "total noncorner exclusions")
    print(json.dumps({"scope": "exact finite hypotheses, not the analytic fusion theorem",
                      "maximum_period": 12, "native_affine_depth": 32,
                      "noncorner_words": total_noncorner, "rows": rows}, indent=2))


if __name__ == "__main__":
    main()
