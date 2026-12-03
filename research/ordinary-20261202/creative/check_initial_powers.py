"""Replay frequency bounds and the all-parent 85-copy certificate."""

from dataclasses import dataclass
from fractions import Fraction
from functools import cache
from math import lcm


WORD = "10101011"
COPIES = 85
EXTRA_BITS = 30
CASES = {
    "23": Fraction(4, 5),
    "2223": 0,
    "2233": Fraction(32, 31),
    "2333": 0,
    "222233": 0,
    "223333": 0,
    "233333": Fraction(1, 7),
    "222222223": 0,
    "222322333": 0,
    "222333233": 0,
}


def require(condition, description):
    if not condition:
        raise ValueError(description)


@dataclass
class Pilot:
    path: list
    preperiod: int
    period: int
    period_odds: int

    def at(self, clock):
        if clock < self.preperiod:
            return self.path[clock]
        laps, remainder = divmod(clock - self.preperiod, self.period)
        grade, value = self.path[self.preperiod + remainder]
        return grade + laps * self.period_odds, value


def pilot(value, denominator):
    seen, path = {}, []
    grade = 0
    while value not in seen:
        require(len(path) < 10000, "cycle search budget")
        seen[value] = len(path)
        path.append((grade, value))
        odd = value % 2
        value = ((3 * value + denominator) if odd else value) // 2
        grade += odd
    preperiod = seen[value]
    return Pilot(path, preperiod, len(path) - preperiod, grade - path[preperiod][0])


def phase_table(word):
    theta = Fraction(int(word, 2), 2**len(word) - 1)
    r, d = theta.numerator, theta.denominator
    phases = []
    for _ in word:
        phases.append((pilot(-r, d), pilot(d-r, d)))
        r = 2*r % d
    return theta, phases


def audit_frequencies():
    for paired, expected in CASES.items():
        word = "".join(format(int(char), "02b") for char in paired)
        _, phases = phase_table(word)
        rates = [{Fraction(p[side].period_odds, p[side].period) for p in phases}
                 for side in (0, 1)]
        best = min(max(x/y, y/x) - 1 for x in rates[0] for y in rates[1])
        require(best == expected, (word, best, expected))
        if paired == "222222223":
            states = [{value for p in phases for _, value in p[side].path}
                      for side in (0, 1)]
            require(states[0].isdisjoint(states[1]), "intersecting signed ghosts")


@cache
def three_power(grade):
    return 3**grade


def extended_forms(phases, v, width):
    lower, upper = {}, {}
    for age in range(width + 1):
        for side, forms in enumerate((lower, upper)):
            grade, offset = phases[age % len(phases)][side].at(age + v)
            forms[grade, offset] = age
    minimum = min(g for forms in (lower, upper) for g, _ in forms)
    normalized = [{(three_power(g - minimum), z): h for (g, z), h in forms.items()}
                  for forms in (lower, upper)]
    return minimum, normalized


def expose(forms, digit, denominator):
    result = {}
    for (slope, offset), age in forms.items():
        z = offset + slope * digit
        if z % 2:
            slope *= 3
            z = 3*z + denominator
        result[slope, z//2] = age
    return result


def cover(forms, denominator):
    leaves = []

    def visit(lower, upper, bits, residue):
        intersection = lower.keys() & upper.keys()
        if intersection:
            pair = min(intersection)
            leaves.append((bits, residue, lower[pair], upper[pair]))
            return
        require(bits < EXTRA_BITS, ("open cylinder", bits, residue))
        for digit in (0, 1):
            visit(expose(lower, digit, denominator), expose(upper, digit, denominator),
                  bits + 1, residue + (digit << bits))

    visit(expose(forms[0], 1, denominator), expose(forms[1], 1, denominator), 1, 1)
    return leaves


def raw(value, clock):
    for _ in range(clock):
        value = ((3*value + 1) if value % 2 else value) // 2
    return value


def verify_leaves(theta, prefixes, v, minimum, leaves):
    partition = set()
    for bits, residue, lh, rh in leaves:
        require(0 < bits <= EXTRA_BITS and 0 <= residue < 2**bits
                and residue % 2 == 1, "invalid odd cylinder")
        require((bits, residue) not in partition, "repeated cylinder")
        partition.add((bits, residue))
        # Solve 3^minimum * (d*n+r)/2^v = residue mod 2^bits.
        width = 2**(bits + v)
        b = (residue * pow(three_power(minimum), -1, 2**bits)) % 2**bits
        n = ((2**v * b - theta.numerator) * pow(theta.denominator, -1, width)) % width
        if n == 0:
            n += width
        # Equality at two positive lifts checks both the offset and free slope.
        for parent in (n, n + width):
            left = (parent << lh) + prefixes[lh]
            right = (parent << rh) + prefixes[rh] + 1
            require(raw(left, lh + v + bits) == raw(right, rh + v + bits),
                    ("invalid physical merger", v, bits, residue, lh, rh))
    for bits, residue in partition:
        require(all((h, residue % 2**h) not in partition for h in range(1, bits)),
                "nested cylinders")
    require(sum(2**(EXTRA_BITS-h) for h, _ in partition) == 2**(EXTRA_BITS-1),
            "incomplete odd cover")


if __name__ == "__main__":
    audit_frequencies()
    theta, phases = phase_table(WORD)
    pilots = [p for pair in phases for p in pair]
    start = max(p.preperiod for p in pilots)
    period = lcm(*(p.period for p in pilots))
    common_growth = {p.period_odds * (period // p.period) for p in pilots}
    require((start, period, common_growth) == (27, 100, {56}), "valuation reduction")
    prefixes = [0]
    for char in WORD * COPIES:
        prefixes.append(2*prefixes[-1] + int(char))
    total = deepest = 0
    for v in range(start + period):
        minimum, forms = extended_forms(phases, v, len(prefixes)-1)
        leaves = cover(forms, theta.denominator)
        verify_leaves(theta, prefixes, v, minimum, leaves)
        total += len(leaves)
        deepest = max(deepest, max(bits for bits, *_ in leaves))
    require((total, deepest) == (18422, 30), "expected certificate dimensions")
    print("ten rate pairs checked, seven have zero slope")
    print("word", WORD, "copies", COPIES, "valuation cases", start + period)
    print("physical merger cylinders", total, "largest additional lookahead", deepest)
