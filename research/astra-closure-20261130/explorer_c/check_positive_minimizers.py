"""Replay finite positive inverse-cost minima, including every possible rival source."""

from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction
from math import gcd


def require(condition, explanation):
    if not condition:
        raise ValueError(explanation)


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def prefix(value, length):
    grade = 0
    for date in range(length + 1):
        yield value, date, grade
        grade += value % 2
        value = step(value)


def first_arrival(source, target):
    seen = set()
    value = source
    grade = 0
    while value not in seen:
        if value == target:
            return len(seen), grade
        seen.add(value)
        grade += value % 2
        value = step(value)
    return None


@dataclass(frozen=True)
class Arm:
    source: int
    length: int
    grade: int

    @property
    def cost(self):
        return Fraction(2**self.length, 3**self.grade)


def exhaustive_minima(caps):
    """For target v no source above floor(v*cap) can achieve cost <= cap."""
    winners = {}
    bounds = {v: int(v * cost) for v, cost in caps.items()}
    for source in range(1, max(bounds.values()) + 1):
        value = source
        seen = set()
        grade = 0
        while value not in seen:
            require(len(seen) < 2000, "unclassified finite test source")
            if source <= bounds.get(value, 0):
                arm = Arm(source, len(seen), grade)
                leader = winners.get(value)
                ceiling = caps[value] if leader is None else leader.cost
                if arm.cost <= ceiling:
                    winners[value] = arm
            seen.add(value)
            grade += value % 2
            value = step(value)
    require(winners.keys() == caps.keys(), "a cap lacks an attaining source")
    return winners


def central_ancestors(target, grade, length):
    if not grade:
        if not length:
            yield target
        return
    for exponent in range(1, length - grade + 2):
        numerator = (target << exponent) - 1
        if numerator % 3 == 0:
            yield from central_ancestors(numerator // 3, grade - 1, length - exponent)


def source_requests():
    rows = []
    for terminal in (1, 2, 4, 5, 7):
        distance = next(e for e in range(3, 9) if (terminal << e) % 9 == 4)
        parent = ((terminal << distance) - 1) // 3
        require(gcd(parent, 6) == 1, "nonunit parent")
        require(first_arrival(parent, terminal) == (distance, 1), "wrong parent clock")
        require(first_arrival(terminal, parent) is None, "cyclic parent")
        for grade in (16, 18, 20, 22):
            length = 2 * grade
            targets = list(central_ancestors(parent, grade, length))
            require(len(targets) == len(set(targets)), "duplicate inverse word source")
            for target in targets:
                require(first_arrival(target, parent) == (length, grade), "wrong root clock")
                require(first_arrival(target, terminal) == (length + distance, grade + 1),
                        "wrong first terminal clock")
                for horizon in range(1, 5):
                    if (target + 1) % 3**horizon == 0:
                        rows.append((terminal, distance, grade, horizon, target))
    return rows


def main():
    direct = [(n, 3**n - 1) for n in range(1, 16)]
    requests = source_requests()
    caps = {}
    for n, target in direct + [(n, v) for _, _, _, n, v in requests]:
        cap = Fraction(2, 3)**n
        caps[target] = min(cap, caps.get(target, cap))
    winners = exhaustive_minima(caps)
    direct_table = []
    strict_improvements = 0
    for n, target in direct:
        arm = winners[target]
        require(arm.source <= 2**n - 1 and arm.length >= n, "elementary scale failure")
        direct_table.append((n, arm.source, arm.length, arm.grade))
        strict_improvements += arm.cost < Fraction(2, 3)**n

    groups = defaultdict(set)
    for terminal, distance, grade, n, target in requests:
        arm = winners[target]
        require(arm.length >= n, "short winning arm")
        require(first_arrival(arm.source, terminal)
                == (arm.length + 2 * grade + distance, arm.grade + grade + 1),
                "first synchronized terminal arrival failed")
        key = (terminal, grade, n)
        require(arm.source not in groups[key], "collision after minimization")
        groups[key].add(arm.source)

    # Every intermediate endpoint is also globally minimized by the same source.
    prefix_caps = {}
    expected = {}
    for target, winner in winners.items():
        for value, date, grade in prefix(winner.source, winner.length):
            arm = Arm(winner.source, date, grade)
            require(date == 0 or 3**grade > 2**date, "non-expanding prefix")
            require(value not in expected or expected[value] == arm, "conflicting prefix winner")
            expected[value] = arm
            prefix_caps[value] = arm.cost
        require(value == target, "bad last endpoint")
    observed = exhaustive_minima(prefix_caps)
    require(observed == expected, "all-source prefix minima disagree")
    print("elementary (horizon, maximal source, first clock, grade):", direct_table)
    print("strict improvements over the all-odd competitor:", strict_improvements)
    print("fixed-tree (terminal, clock group, horizon, endpoint) rows:", len(requests))
    print("distinct sampled winning endpoints:", len(winners))
    print("distinct full-prefix unrestricted minima replayed:", len(observed))
    print("largest rigorously exhausted source bound:",
          max(int(v * cost) for v, cost in prefix_caps.items()))


if __name__ == "__main__":
    main()
