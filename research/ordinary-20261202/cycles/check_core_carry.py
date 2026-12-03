"""Exact sixty-four-edge fourth moments at the least-core floor q<=3u."""

from collections import Counter
from functools import cache
from itertools import product

from check_isolated_ones import ALPHA, Q, TAG_FOUR_START, TAG_ONE_END, constants, log_bounds, require
from fractions import Fraction


DOUBLE_START = 923000000


@cache
def one_arm(terminal, winding, mask):
    next_tag, next_ones = divmod(terminal, 3)
    answers = []
    for tag in (1, 2, 4):
        if not mask & tag:
            continue
        for valuation in (1, 2):
            if tag << valuation != next_tag << winding:
                continue
            if valuation == 1:
                if tag == 1 or next_ones == 2:
                    continue
                if next_ones and tag == 4 and not mask & 8:
                    continue
            ones = 1 + next_ones if valuation == 1 else 0
            answers.append((3*tag + ones, tag))
    return tuple(answers)


@cache
def predecessors(terminals, carry, winding, mask):
    counts = Counter()
    for arms in product(*(one_arm(t, winding, mask) for t in terminals)):
        states, digits = zip(*arms)
        delta = digits[0] + digits[1] - digits[2] - digits[3]
        earlier, remainder = divmod((carry << winding) + delta, 3)
        if remainder:
            continue
        plus = tuple(sorted(states[:2]))
        minus = tuple(sorted(states[2:]))
        if plus > minus or (plus == minus and earlier < 0):
            plus, minus, earlier = minus, plus, -earlier
        counts[plus + minus, earlier] += 1
    return tuple(counts.items())


def energy(rows, tag):
    layer = {((3*tag,)*4, 0): 1}
    for winding, mask in reversed(rows):
        prev = {}
        for (states, carry), count in layer.items():
            for dest, multiplicity in predecessors(states, carry, winding, mask):
                prev[dest] = prev.get(dest, 0) + multiplicity*count
        layer = prev
    return sum(layer.values())


def literal_energy(rows, tag):
    modulus = 3**len(rows)
    paths = [(3*tag, 0)]
    power = 1
    for t, (winding, mask) in enumerate(reversed(rows)):
        power <<= winding
        unit = 3**t*pow(power, -1, modulus)
        paths = [(earlier, (residue+unit*digit) % modulus)
                 for state, residue in paths for earlier, digit in one_arm(state, winding, mask)]
    sums = Counter((a+b) % modulus for _, a in paths for _, b in paths)
    return sum(count*count for count in sums.values())


def row(phase, t):
    f = (phase + 2*t*ALPHA) % (2*Q)
    winding = 1 + int(f + 2*ALPHA >= 2*Q)
    mask = 2
    if f <= 2*TAG_ONE_END:
        mask |= 1
    if f >= 2*TAG_FOUR_START:
        mask |= 4
    if f >= 2*DOUBLE_START:
        mask |= 8
    return winding, mask


def check():
    constants()
    ln_two = log_bounds(Fraction(2))
    gate = log_bounds(Fraction(256,135))
    require(Q*gate[0]/ln_two[1] > DOUBLE_START+800, "physical double-one gate")
    n = 64
    cut = {0, Q}
    for threshold in (0, TAG_FOUR_START, TAG_ONE_END, DOUBLE_START):
        for t in range(n+1):
            cut.add((threshold-t*ALPHA) % Q)
    cut = sorted(cut)
    tests = {2*x for x in cut[:-1]} | {x+y for x, y in zip(cut, cut[1:])}
    calendars = {tuple(row(f, t) for t in range(n+1)) for f in tests}
    maximum = 0
    for sched in calendars:
        for tag in (1, 2, 4):
            if sched[-1][1] & tag:
                require(literal_energy(sched[-8:-1], tag) == energy(sched[-8:-1], tag),
                        "literal short modular moment")
                maximum = max(maximum, energy(sched[:-1], tag))
    require(maximum**10 < 3**(9*n), "sixty-four-edge energy below 3^(.90 n)")
    print("phase tests, distinct calendars, greatest modular energy",
          len(tests), len(calendars), maximum)


if __name__ == "__main__":
    check()
