"""Exact compressed reverse templates; large odd-date exponents stay in binary."""

from fractions import Fraction
from math import gcd


def require(condition, name):
    if not condition:
        raise AssertionError(name)


def unit_log2(unit, level):
    value = 0 if unit % 3 == 1 else 1
    period = 2
    modulus = 3
    for _ in range(1, level):
        modulus *= 3
        for lift in (value, value + period, value + 2 * period):
            if pow(2, lift, modulus) == unit % modulus:
                value = lift
                break
        else:
            raise AssertionError("unit discrete-log lift")
        period *= 3
    require(pow(2, value, modulus) == unit % modulus, "unit logarithm")
    return value


def tiny_gaps(residue, k, floor):
    """Return K increasing gaps with the prescribed unit correction mod 3^K."""
    modulus = 3 ** k
    period = 2 * (modulus // 3)
    tail = sum(3 ** j for j in range(1, k))
    required = (residue - tail) % modulus
    require(gcd(required, 3) == 1, "first odd residue must be a unit")
    first = floor + (unit_log2(pow(required, -1, modulus), k) - floor) % period
    stride = max(3, period)
    if stride % period:
        stride += period - stride % period
    second = ((first + 3 + stride - 1) // stride) * stride
    return [first] + [second + i * stride for i in range(k - 1)]


def correction_mod(gaps, modulus):
    return sum(pow(3, i, modulus) * pow(2, -h, modulus)
               for i, h in enumerate(gaps)) % modulus


def correction_real(gaps):
    return sum((Fraction(3 ** i, 2 ** h) for i, h in enumerate(gaps)), Fraction())


def append_until(gaps, target, tolerance):
    value = correction_real(gaps)
    require(value <= target, "starting correction")
    while target - value > tolerance:
        term = Fraction(3 ** len(gaps), 2 ** (gaps[-1] + 1))
        gap = gaps[-1] + 1
        while term > target - value:
            term /= 2
            gap += 1
        value += term
        gaps.append(gap)
    return value


def main():
    cases = 0
    max_grade = 0
    max_gap_bits = 0
    for n1 in range(1, 7):
        for n2 in range(1, 7):
            delta = int(n1 % 3 != 0 and n1 % 3 == n2 % 3)
            for level in (1, 2):
                ell = level + delta
                for theta in range(1, 3 ** level):
                    if theta % 3 == 0 or not (n1 - 3 ** delta * theta) % 3:
                        continue
                    if not (n2 + 3 ** delta * theta) % 3:
                        continue
                    for fraction in (Fraction(1, 3), Fraction(2, 3)):
                        # E1/n1 approximates fraction while E2/n2 approximates one.
                        target = n1 * (1 - fraction)
                        tol = Fraction(1, 128)
                        left = tiny_gaps(n1 - 3 ** delta * theta, ell, 10)
                        value = append_until(left, target, tol)
                        require(0 <= target - value <= tol, "real correction")
                        k = len(left)
                        modulus = 3 ** k
                        left_residue = (n1 - correction_mod(left, modulus)) % modulus
                        right = tiny_gaps(n2 + left_residue, k, 16 + k)
                        right_residue = (n2 - correction_mod(right, modulus)) % modulus
                        require((left_residue + right_residue) % modulus == 0,
                                "exact summed-carry cancellation")
                        for residue, angle in ((left_residue, theta), (right_residue, -theta)):
                            require(residue % (3 ** ell) == (3 ** delta * angle) % (3 ** ell),
                                    "reduced angular mark and valuation")
                        require(right[0] >= 16 and all(v - u >= 3 for u, v in zip(right, right[1:])),
                                "real upper bound on second correction")
                        require(all(v > u for u, v in zip(left, left[1:])), "legal first gaps")
                        max_grade = max(k, max_grade)
                        max_gap_bits = max(right[-1].bit_length(), max_gap_bits)
                        cases += 1
    print("compressed synchronized two-target templates:", cases)
    print("maximum exact grade:", max_grade)
    print("maximum binary length of a stored odd-date gap:", max_gap_bits)

    switches = 0
    for m in range(1, 200):
        if gcd(m, 6) > 1:
            continue
        weights = [pow(2, 13 * i + 7, m) * pow(3, -5 * i - 3, m) % m
                   for i in range(m - 1)]
        residues = {0}
        for w in weights:
            residues |= {(x + w) % m for x in residues}
        require(len(residues) == m, "all residue classes reached")
        switches += 1
    print("auxiliary unit-subset-sum moduli:", switches)


if __name__ == "__main__":
    main()
