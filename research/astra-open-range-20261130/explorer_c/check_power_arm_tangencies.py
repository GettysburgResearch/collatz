"""Exact finite checks for the aligned power Taylor law and growing-tower tangent."""
from collections import Counter
from itertools import combinations


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def iterate(value, steps):
    odds = 0
    for _ in range(steps):
        if value % 2:
            value = (3 * value + 1) // 2
            odds += 1
        else:
            value //= 2
    return value, odds


def valuation(value):
    return (value & -value).bit_length() - 1


def check_single_date():
    checks = 0
    energy_checks = 0
    degrees = (1, 2, 3, 4, 5, 6)
    for m in (3, 4, 5, 6):
        for k in range(1, m - 1):
            modulus = 1 << k
            line_data = []
            for low in range(1 << m):
                ordinary_low = 2 * low + 1
                by_degree = {}
                for degree in degrees:
                    binary_order = valuation(degree)
                    date = m + 1 + binary_order
                    endpoint, grade = iterate(ordinary_low ** degree, date)
                    slope = (
                        pow(3, grade, modulus)
                        * (degree >> binary_order)
                        * pow(ordinary_low, degree - 1, modulus)
                    ) % modulus
                    for fresh in range(modulus):
                        ordinary = ordinary_low + (fresh << (m + 1))
                        value = pow(ordinary, degree, 1 << (date + k))
                        actual, actual_grade = iterate(value, date)
                        require(actual_grade == grade, "grade changed within low prefix")
                        require(
                            actual % modulus == (endpoint + slope * fresh) % modulus,
                            "aligned power lift failed",
                        )
                        checks += 1
                    by_degree[degree] = (endpoint % modulus, slope)
                line_data.append(by_degree)
            for left, right in combinations(degrees, 2):
                pair_counts = Counter()
                slopes = []
                for cell in line_data:
                    a, s = cell[left]
                    b, t = cell[right]
                    slopes.append(t * pow(s, -1, modulus) % modulus)
                    for w in range(modulus):
                        pair_counts[(a + s * w) % modulus, (b + t * w) % modulus] += 1
                # Bound the exact squared count by the unconditional incidence
                # ceiling, keeping all low-prefix pairs and their actual slopes.
                incidence_ceiling = sum(
                    modulus if first == second else 1 << valuation(first - second)
                    for first in slopes
                    for second in slopes
                )
                require(
                    sum(count * count for count in pair_counts.values()) <= incidence_ceiling,
                    "two-line collision ceiling failed",
                )
                energy_checks += 1
    return checks, energy_checks


def check_tangent():
    checks = 0
    for m in (2, 4, 6, 8, 10):
        modulus = 1 << (m - 1)
        for z in range(modulus):
            n = 1 + (z << m)
            w = pow(3, m // 2, modulus) * z % modulus
            for j in range(8):
                date = m + j
                precision = 1 << (date + m - 1)
                power = pow(n, 1 << j, precision)
                require((power - 1) >> date == z, "normalized tangent was not z")
                endpoint, grade = iterate(power, date)
                model = pow(3, (j + 1) // 2, modulus) * w + 1 + j % 2
                require(grade == m // 2 + (j + 1) // 2, "tangent prefix grade failed")
                require(endpoint % modulus == model % modulus, "tangent endpoint failed")
                checks += 1
    return checks


def check_fusion_certificates():
    certified = 0
    checked_lifts = 0
    ticks = 12
    for residue in range(1 << ticks):
        affine_states = []
        for j in range(5):
            exponent = (j + 1) // 2
            start = 3 ** exponent * residue + 1 + j % 2
            endpoint, grade = iterate(start, ticks)
            affine_states.append((endpoint, grade + exponent))
        if len(set(affine_states)) != 1:
            continue
        certified += 1
        for high in (1, 2, 3, 9, 17):
            w = residue + (high << ticks)
            endpoints = {
                iterate(3 ** ((j + 1) // 2) * w + 1 + j % 2, ticks)[0]
                for j in range(5)
            }
            require(len(endpoints) == 1, "certified affine fusion failed on lift")
            checked_lifts += 1
    require(certified > 0, "no finite simultaneous fusion certificate")
    return certified, checked_lifts


if __name__ == "__main__":
    lifted, energies = check_single_date()
    tangent = check_tangent()
    certificates, lifts = check_fusion_certificates()
    print(
        f"aligned lifts={lifted}; collision ceilings={energies}; "
        f"tangent endpoints={tangent}; simultaneous prefixes={certificates}; "
        f"certified lifts={lifts}"
    )
