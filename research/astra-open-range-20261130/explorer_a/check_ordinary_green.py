"""Exact finite checks of the inverse expansion and physical loss identity."""

from collections import defaultdict
from fractions import Fraction


POWER = 2


def check_equal(actual, expected, description):
    if actual != expected:
        raise ValueError(f"{description}: got {actual}, expected {expected}")


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def grade_weight(grades, time):
    return Fraction(3**grades, 2**time) ** POWER


def inverse_layer(n, depth):
    current = {n: 0}
    for _ in range(depth):
        parents = {}
        for y, grade in current.items():
            parents[2 * y] = grade
            if y % 3 == 2:
                parents[(2 * y - 1) // 3] = grade + 1
        current = parents
    return current


def check_endpoint(n, depth):
    actual = inverse_layer(n, depth)
    expected = {}
    # Every inverse move grows by at most two at a positive physical input.
    for x in range(1, (n << depth) + 1):
        y = x
        grade = 0
        for _ in range(depth):
            grade += y % 2
            y = step(y)
        if y == n:
            expected[x] = grade
    check_equal(actual, expected, f"inverse expansion at {(n, depth)}")
    for x, grade in actual.items():
        ratio = Fraction(x, n) ** POWER * grade_weight(grade, depth)
        physical = Fraction(1)
        y = x
        for _ in range(depth):
            if y % 2:
                physical *= Fraction(3 * y, 3 * y + 1) ** POWER
            y = step(y)
        check_equal(ratio, physical, f"corrected weight of {(x, depth)}")
    return len(actual)


def check_occupation(bound, horizon):
    losses_by_site = defaultdict(Fraction)
    lost_by_sources = Fraction(0)
    visits = 0
    for x in range(1, bound + 1):
        y = x
        grade = 0
        for time in range(horizon):
            if y % 2:
                # This quantity is y^(-s) times the truncated incoming Green mass.
                losses_by_site[y] += grade_weight(grade, time) / y**POWER
            grade += y % 2
            y = step(y)
            visits += 1
        lost_by_sources += Fraction(1, x**POWER) - grade_weight(grade, horizon) / y**POWER
    lost_by_sites = sum(
        density * (1 - Fraction(3 * y, 3 * y + 1) ** POWER)
        for y, density in losses_by_site.items()
    )
    check_equal(lost_by_sites, lost_by_sources, f"occupation loss for {(bound, horizon)}")
    return visits


def check_laps(target, horizon):
    period = 2
    lap_weight = Fraction(3, 4) ** POWER
    first_entries = {}
    counted = 0
    for time in range(horizon + 1):
        layer = inverse_layer(target, time)
        for x, grade in layer.items():
            weight = grade_weight(grade, time)
            if x not in first_entries:
                first_entries[x] = time, weight
            first_time, first_weight = first_entries[x]
            elapsed = time - first_time
            check_equal(elapsed % period, 0, "first return periodicity")
            check_equal(weight, first_weight * lap_weight ** (elapsed // period), "return weight")
            counted += 1
    return counted


if __name__ == "__main__":
    trajectories = sum(check_endpoint(n, depth) for n in range(1, 26) for depth in range(9))
    visits = sum(check_occupation(120, horizon) for horizon in range(1, 20))
    laps = sum(check_laps(target, 15) for target in (1, 2))
    print(f"physical inverse paths {trajectories}, loss visits {visits}, cycle visits {laps}")
