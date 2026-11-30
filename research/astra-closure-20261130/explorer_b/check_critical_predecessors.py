"""Exhaust small inverse-prefix encodings and positive lift bounds."""
from collections import defaultdict
from math import comb, gcd


def require(condition, context):
    if not condition:
        raise ArithmeticError(context)


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def check_inverse_gaps():
    path_count = 0
    row_sets = defaultdict(set)
    targets = (*range(1, 33), 2**61 - 1, 3**91 + 2)
    length = 12
    for target in targets:
        # Each tuple holds the current state and the edges read backward from the target.
        frontier = [(target, ())]
        for depth in range(length + 1):
            seen = defaultdict(set)
            next_frontier = []
            for source, bits in frontier:
                odd = sum(bits)
                even = depth - odd
                gaps = []
                gap = 0
                for bit in bits:
                    if bit:
                        gaps.append(gap // 2)
                        gap = 0
                    else:
                        gap += 1
                code = tuple(gaps)
                require(code not in seen[odd], (target, bits, code))
                seen[odd].add(code)
                value = target
                run_even = 0
                for half_gap in code:
                    require(value % 3 != 0, value)
                    gap_length = 2 * half_gap + int(value % 3 == 1)
                    run_even += gap_length
                    parent = (2 * (value << gap_length) - 1) // 3
                    require(step(parent) == value << gap_length, parent)
                    value = parent
                require(run_even <= even and value << (even - run_even) == source, source)
                future = target
                grade = odd
                for _ in range(length - depth):
                    grade += future % 2
                    future = step(future)
                row_sets[grade].add(source % (1 << length))
                next_frontier.append((2 * source, bits + (0,)))
                if source % 3 == 2:
                    next_frontier.append(((2 * source - 1) // 3, bits + (1,)))
                path_count += 1
            for odd, codes in seen.items():
                require(len(codes) <= comb(odd + (depth - odd) // 2, odd), (target, depth, odd))
            frontier = next_frontier
    for grade, words in row_sets.items():
        bound = len(targets) * (length + 1) * comb(grade + (length - grade) // 2, grade)
        require(len(words) <= bound, (grade, len(words), bound))
    return path_count


def check_lifts():
    lift_count = 0
    return_count = 0
    for length in range(2, 13):
        modulus = 1 << length
        for pilot in range(1, modulus):
            for offset in (0, 1, 17):
                source = pilot + offset * modulus
                value = source
                minimum = value
                odd = 0
                power_three = 1
                numerator = 0
                for date in range(length):
                    if value % 2:
                        odd += 1
                        power_three *= 3
                        numerator = 3 * numerator + (1 << date)
                    value = step(value)
                    minimum = min(minimum, value)
                determinant = modulus - power_three
                require(modulus * value == power_three * source + numerator, (source, length))
                if determinant <= 0 or not numerator:
                    continue
                common = gcd(numerator, determinant)
                denominator = determinant // common
                signed_gap = (source - value) // common
                context = (source, length, value)
                require(common == gcd(source - value, determinant), context)
                require(denominator * (source - value) == signed_gap * determinant, context)
                require(numerator // common == denominator * value - signed_gap * power_three, context)
                if not signed_gap:
                    require(value == source and denominator == 1, context)
                    return_count += 1
                else:
                    threshold = min(determinant, power_three)
                    require(denominator * value > threshold, context)
                    require(denominator * (minimum + 1) * power_three > (1 << odd) * threshold, context)
                lift_count += 1
    return lift_count, return_count


def check_even_tail_completions():
    routed = 0
    logarithms = {}
    for length in range(1, 9):
        for pilot in range(1, 1 << length):
            bits = []
            terminal = pilot
            for _ in range(length):
                bits.append(terminal % 2)
                terminal = step(terminal)
            grade = sum(bits)
            modulus = 3**grade
            period = 2 * 3**(grade - 1)
            if grade not in logarithms:
                powers = {}
                value = 1
                for exponent in range(period):
                    powers[value] = exponent
                    value = 2 * value % modulus
                require(len(powers) == period and value == 1, grade)
                logarithms[grade] = powers
            for target in (1, 5, 31):
                phase = terminal * pow(target, -1, modulus) % modulus
                exponent = logarithms[grade][phase]
                while target << exponent < terminal:
                    exponent += period
                for height in (exponent, exponent + period):
                    endpoint = target << height
                    lift = pilot + ((endpoint - terminal) // modulus << length)
                    for bit in bits:
                        require(lift % 2 == bit, (pilot, target, height))
                        lift = step(lift)
                    require(lift == endpoint and lift >> height == target, (pilot, target))
                    routed += 1
    return routed


if __name__ == "__main__":
    print(f"Inverse paths through depth 12 at 34 targets: {check_inverse_gaps()}")
    lifts, returns = check_lifts()
    print(f"Positive determinant, nonzero-grade lifts through length 12: {lifts}; returns: {returns}")
    print(f"Positive lifts to three prescribed targets, two heights each through length 8: {check_even_tail_completions()}")
