"""Replay the finite calendar alignment and transfer of a counted suffix."""
from collections import Counter
from fractions import Fraction
import json


def require(check, why):
    if not check:
        raise ValueError(why)


def orbit(start, ticks):
    value = start
    count = 0
    for _ in range(ticks):
        odd = value % 2
        count += odd
        value = ((1 + 2 * odd) * value + odd) // 2
    return value, count


def odd_prefix(start, depth):
    value, raw, carry = start, 0, 0
    for _ in range(depth):
        raised = 3 * value + 1
        gap = (raised & -raised).bit_length() - 1
        value = raised >> gap
        carry = 3 * carry + (1 << raw)
        raw += gap
    return value, raw, carry


def main():
    counts = Counter()
    for start in range(1, 768, 2):
        for depth in range(1, 5):
            x, raw, carry = odd_prefix(start, depth)
            for precision in range(1, depth + 1):
                modulus = 3**precision
                require(x % modulus == carry * pow(2, -raw, modulus) % modulus,
                        "prior odd word did not determine the cut residue")
                counts["frozen_ternary_residues"] += 1

    g_cap, delay, horizon = 2, 3, 11
    modulus = 3**g_cap * 2**delay
    for x in range(81, 401, 2):
        rho = x % modulus
        base = (x - rho) // modulus
        native, native_odds = orbit(x, delay)
        native_rho, _ = orbit(rho, delay)
        require(native == 3**(g_cap + native_odds) * base + native_rho,
                "native affine slope")
        for grade in range(-g_cap, g_cap + 1):
            for delta in range(-delay, delay + 1):
                scale = Fraction(2)**delta * Fraction(3)**grade
                candidate_constant = (scale * rho).__floor__()
                for shift in range(-2, 3):
                    c = candidate_constant + shift
                    z = 2**(delay + delta) * 3**(g_cap + grade) * base + c
                    if z < 1:
                        continue
                    require(z == (scale * x).__floor__() + shift,
                            "relative box specialization")
                    arm, arm_odds = orbit(z, delay + delta)
                    arm_c, c_odds = orbit(c, delay + delta)
                    require(arm_odds == c_odds and
                            arm == 3**(g_cap + grade + arm_odds) * base + arm_c,
                            "competitor affine slope")
                    ideal = Fraction(rho, modulus)
                    residual = Fraction(arm_c) - 3**(g_cap + grade + arm_odds) * ideal
                    bound = 4 * Fraction(3, 2)**(delay + delta) + 1
                    require(abs(residual) <= bound, "centered offset budget")
                    counts["aligned_candidates"] += 1
                    final, later_odds = orbit(native, horizon)
                    other, other_odds = orbit(arm, horizon)
                    if final != other or grade + arm_odds + other_odds != native_odds + later_odds:
                        continue
                    target, tail_odds = orbit(final, 7)
                    s = delay + horizon + 7
                    j = native_odds + later_odds + tail_odds
                    require(orbit(x, s) == (target, j), "native suffix replay")
                    require(orbit(z, s + delta) == (target, j - grade),
                            "calibrated arm clock or count")
                    counts["counted_suffix_certificates"] += 1
                    if delta < 0:
                        counts["shorter_arm_certificates"] += 1
                    if grade < 0:
                        counts["higher_odd_count_certificates"] += 1
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
