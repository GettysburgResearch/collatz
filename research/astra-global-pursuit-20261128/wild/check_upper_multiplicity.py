"""Replay the signed-tree first exits after transfer to positive targets."""

from collections import defaultdict
from fractions import Fraction


def require(condition):
    if not condition:
        raise ValueError("inconsistent upper-fibre lift")


def unit_parents(target):
    exponents = (2, 4, 6) if target % 3 == 1 else (3, 5, 7)
    result = []
    for exponent in exponents:
        numerator = 2 ** exponent * target - 1
        require(numerator % 3 == 0)
        parent = numerator // 3
        if parent % 3:
            result.append((parent, exponent))
    require(len(result) == 2)
    return result


def replay(source, height, expected_time, expected_grade, expected_target):
    current = source
    odds = 0
    for time in range(1, expected_time + 1):
        odd = current % 2
        odds += odd
        current = (3 ** odd * current + odd) // 2
        crosses = 3 ** odds * height.denominator >= 2 ** time * height.numerator
        require(crosses == (time == expected_time))
    require(current == expected_target and odds == expected_grade)


def check(levels, height):
    layer = [(-1, 0)]
    for _ in range(levels):
        layer = [(parent, total + exponent)
                 for target, total in layer
                 for parent, exponent in unit_parents(target)]
    require(len({source for source, _ in layer}) == 2 ** levels)
    by_total = defaultdict(list)
    for source, total in layer:
        by_total[total].append(source)
    total, roots = max(by_total.items(), key=lambda row: len(row[1]))
    initial_halves = 1
    gain = Fraction(3 ** levels, 2 ** (initial_halves + total))
    laps = 0
    while gain < height:
        gain *= Fraction(3, 2)
        laps += 1
    time = initial_halves + total + laps
    grade = levels + laps
    target = 3 ** grade - 1
    for root in roots:
        source = root * 2 ** initial_halves
        replay(source, height, time, grade, -1)
        positive = source + 2 ** time
        require(positive > 0)
        replay(positive, height, time, grade, target)
    return len(roots)


if __name__ == "__main__":
    count = sum(check(levels, height)
                for levels in range(1, 10)
                for height in (Fraction(5, 4), Fraction(2), Fraction(5)))
    print(f"{count} signed and {count} positive first-upcrossing paths")
