"""Exact truncated Tschakaloff expansions versus native binary-word inverses."""
from fractions import Fraction as F
from itertools import product
from math import prod


def affine(word):
    slope, offset = F(1), F(0)
    for letter in word:
        multiplier = F(3 if letter == "1" else 1, 2)
        slope, offset = multiplier * slope, multiplier * offset + F(int(letter), 2)
    return slope, offset


def inverse(word, terminal):
    x = terminal
    for letter in reversed(word):
        x = 2 * x if letter == "0" else (2 * x - 1) / 3
    return x


def check(phases, stage_count):
    period_slopes, centers = [], []
    for phase, _, _, _ in phases:
        lam, intercept = affine(phase)
        period_slopes.append(lam)
        centers.append(intercept / (1 - lam))
    stage_factors, ramp_factors, defects = [], [], []
    for i, (_, bridge, growth, initial) in enumerate(phases):
        slope, offset = affine(bridge)
        stage_factors.append(slope * period_slopes[i] ** initial)
        ramp_factors.append(period_slopes[i] ** growth)
        defects.append(slope * centers[i] + offset - centers[(i+1) % len(phases)])
    stage_factor, ramp = prod(stage_factors), prod(ramp_factors)
    address = centers[0]
    for i, defect in enumerate(defects):
        coefficient = defect * prod(stage_factors[i+1:]) / stage_factor
        argument = prod(ramp_factors[i+1:]) / stage_factor
        partial = sum(argument**n / ramp**(n*(n+1)//2) for n in range(stage_count))
        address -= coefficient * partial
    word = "".join(phase*(growth*n+initial)+bridge
                   for n in range(stage_count) for phase, bridge, growth, initial in phases)
    assert address == inverse(word, centers[0])
    assert address.denominator % 2 == 1
    native = address
    for letter in word:
        assert native.numerator % 2 == int(letter)
        native = (native * (3 if letter == "1" else 1) + int(letter)) / 2
    assert native == centers[0]


def main():
    templates = []
    periods = ["0", "1", "10", "11", "001", "1010"]
    bridges = ["", "0", "1", "10", "011"]
    for period, bridge, growth, initial in product(periods, bridges, (1, 2), (0, 1)):
        templates.append([(period, bridge, growth, initial)])
    for p1, p2, b1, b2 in product(periods, periods, bridges, bridges):
        templates.append([(p1, b1, 1, 0), (p2, b2, 2, 1)])
    templates.append([("10", "", 1, 0), ("1", "0", 2, 1), ("001", "11", 3, 0)])
    rows = 0
    for phases in templates:
        for depth in (1, 2, 4):
            check(phases, depth)
            rows += 1
    assert 2**317 > 3**200
    assert 161**2 > 5*72**2
    assert F(73861, 1539) + F(1, 200) < 48
    print(f"templates={len(templates)} exact_truncated_rows={rows} exponent49_certificates=3")


if __name__ == "__main__":
    main()
