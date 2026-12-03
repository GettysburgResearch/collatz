"""Finite calendars, signed pair transitions and word rates for isolated native ones."""

from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import product
from math import log


# Times use the indicated rational rotation in units of 1/Q. Phase tests
# are in units of 1/(2Q), so a half-grid representative tests every open cell.
Q = 10**9
ALPHA = 584962501
TAG_FOUR_START = 93104000
TAG_ONE_END = 508153000
ARC = (30_000_000, 40_000_000)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def log_bounds(value):
    r = (value-1)/(value+1)
    terms = 48
    lower = 2*sum(r**(2*i+1)/(2*i+1) for i in range(terms))
    upper = lower + 2*r**(2*terms+1)/((2*terms+1)*(1-r*r))
    return lower, upper


def constants():
    two = log_bounds(Fraction(2))
    half_three = log_bounds(Fraction(3,2))
    ratio = log_bounds(Fraction(16,15))
    alpha_low, alpha_high = half_three[0]/two[1], half_three[1]/two[0]
    four_low, four_high = ratio[0]/two[1], ratio[1]/two[0]
    require(ALPHA-1 < Q*alpha_low < Q*(alpha_high+Fraction(1,2**100)) < ALPHA+1,
            "surrogate rotation error")
    require(min(min(i*ALPHA % Q, (-i*ALPHA) % Q) for i in range(1,769)) > 768,
            "preserved order of the winding cuts")
    require(TAG_FOUR_START + 800 < Q*four_low < Q*four_high,
            "tag four lower margin")
    require(Q*(four_high + 1-alpha_low) + 800 < TAG_ONE_END,
            "tag one upper margin")
    z = 2**20
    # The tangent majorant log2(x)<=20+(x-z)/2**19 holds for x>=z.
    require(Fraction(z-1,5055)*1000 > Fraction(192*z,1000)+776+6*20,
            "physical and clock periods disjoint at the join")
    require(Fraction(1000,5055) > Fraction(192,1000)+Fraction(6,2**19),
            "period slope gap")
    z = 2**26
    require(z < 70_050_979, "binary finite interval reaches the cubic clock join")
    cubic_period = Fraction(100*(z-26005), 517)
    require(cubic_period > Fraction(192*z,1000)+776+6*26+89_000,
            "physical and cubic clock periods disjoint at the join")
    require(Fraction(100,517) > Fraction(192,1000)+Fraction(6,2**25),
            "cubic clock slope gap")
    require(6*cubic_period > z+3 and cubic_period > 12_000,
            "height and period of the sparse rank recurrence")


def phase_tests(first, last, lower=0, upper=Q, double_one_floor=None):
    cuts = {lower, upper}
    thresholds = [0, TAG_FOUR_START, TAG_ONE_END]
    if double_one_floor is not None:
        thresholds.append(double_one_floor)
    for t in range(first, last + 1):
        for threshold in thresholds:
            cut = (threshold - t * ALPHA) % Q
            if lower <= cut <= upper:
                cuts.add(cut)
    cuts = sorted(cuts)
    return sorted({2*x for x in cuts if x < Q} |
                  {x+y for x, y in zip(cuts, cuts[1:])})


def calendar(phase, first, last, double_one_floor=None):
    rows = []
    for t in range(first, last + 1):
        f = (phase + 2*t*ALPHA) % (2*Q)
        winding = 1 + int(f + 2*ALPHA >= 2*Q)
        tags = (2,)
        if f <= 2*TAG_ONE_END:
            tags = (1,) + tags
        if f >= 2*TAG_FOUR_START:
            tags += (4,)
        if double_one_floor is None:
            rows.append((winding, tags))
        else:
            rows.append((winding, tags, f >= 2*double_one_floor))
    return tuple(rows)


@cache
def one_arm(state, winding, next_tags, allow_double_one=False):
    tag, previous_one = divmod(state, 2)
    answers = []
    for valuation in (1, 2):
        if valuation == 1 and (tag == 1 or
                               (previous_one and not (allow_double_one and tag == 2))):
            continue
        next_tag, rem = divmod(tag << valuation, 1 << winding)
        if rem or next_tag not in next_tags:
            continue
        digit = tag//2 if valuation == 1 else 0
        modulus = tag if valuation == 1 else 2*tag
        answers.append((2*next_tag + int(valuation == 1), digit, modulus))
    return tuple(answers)


def canonical(states):
    return tuple(sorted(states[:2])) + tuple(sorted(states[2:]))


def signed(items):
    return items[0] + items[1] - items[2] - items[3]


@cache
def initial(tags, value):
    states = [2*c + b for c in tags for b in (0, 1)]
    return frozenset((canonical(s), value) for s in product(states, repeat=4)
                     if (value-signed([(x//2)*(x%2) for x in s])) % 3 == 0)


@cache
def transitions(states, value, winding, next_tags, allow_double_one=False):
    results = set()
    for arms in product(*(one_arm(x, winding, next_tags, allow_double_one) for x in states)):
        sq, digits, moduli = zip(*arms)
        delta = signed(digits)
        if (value-delta) % min(moduli):
            continue
        next_value, rem = divmod(3*value+delta, 1 << winding)
        if not rem:
            results.add((canonical(sq), next_value))
    return tuple(results)


def step(layer, row, next_row):
    return {result for states, value in layer
            for result in transitions(states, value, row[0], next_row[1], *row[2:])}


def excursions(length, double_one_floor=None):
    # Opposite strict signs cannot be adjacent because |signed digits|<=4.
    count = 0
    max_value = 0
    max_age = 0
    for phase in phase_tests(0, length, double_one_floor=double_one_floor):
        rows = calendar(phase, 0, length, double_one_floor)
        layer = initial(rows[0][1], 0)
        for age, (row, after) in enumerate(zip(rows, rows[1:]), 1):
            layer = {s for s in step(layer, row, after) if s[1] > 0}
            if not layer:
                break
            max_value = max(max_value, max(h for _, h in layer))
            max_age = max(max_age, age)
        require(not layer, "a positive excursion survived the full test")
        count += 1
    return count, max_age, max_value


def forced_arc(radius, bound, arc=ARC, double_one_floor=None):
    count = 0
    residues = set()
    for phase in phase_tests(-radius, radius, *arc, double_one_floor):
        rows = calendar(phase, -radius, radius, double_one_floor)
        layer = set.union(*(set(initial(rows[0][1], value))
                            for value in range(-bound, bound+1)))
        for i in range(radius):
            layer = {s for s in step(layer, rows[i], rows[i+1]) if abs(s[1]) <= bound}
        paths = {s: {s[1]} for s in layer}
        for i in range(radius, 2*radius):
            nxt = {}
            for (s, h), origins in paths.items():
                for entry in transitions(s, h, rows[i][0], rows[i+1][1], *rows[i][2:]):
                    if abs(entry[1]) <= bound:
                        nxt.setdefault(entry, set()).update(origins)
            paths = nxt
        residues.update(h for origins in paths.values() for h in origins)
        count += 1
    require(residues == {0}, f"nonzero center values {residues}")
    return count


def word_bound(length):
    max_words = 0
    phases = phase_tests(0, length)
    for phase in phases:
        rows = calendar(phase, 0, length)
        # Arbitrarily take previous_one=0: it admits every true first edge.
        layer = {2*c: 1 for c in rows[0][1]}
        for row, after in zip(rows, rows[1:]):
            nxt = Counter()
            for state, count in layer.items():
                for dest, _, _ in one_arm(state, row[0], after[1]):
                    nxt[dest] += count
            layer = nxt
        max_words = max(max_words, sum(layer.values()))
    return len(phases), max_words


if __name__ == "__main__":
    constants()
    e = excursions(70)
    print("excursion calendars, last surviving age, greatest value", *e, flush=True)
    print("two-sided arc calendars", forced_arc(90, e[-1]), flush=True)
    count, words = word_bound(384)
    print("word calendars, maximum, log-base-three rate", count, words, log(words, 3)/384)
    require(words**1000 < 3**(288*384), "strip rate exceeds 0.288")
