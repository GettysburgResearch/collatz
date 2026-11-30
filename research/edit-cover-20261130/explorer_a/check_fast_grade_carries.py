"""Replay finite positive rooted layers independently of the component hypothesis."""

from functools import cache
from fractions import Fraction
import json


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def inverse(source, exponent):
    parent, remainder = divmod((source << exponent) - 1, 3)
    if remainder:
        return None
    return parent


def forward(source):
    numerator = 3 * source + 1
    exponent = (numerator & -numerator).bit_length() - 1
    return numerator >> exponent, exponent


@cache
def minimum_clock(depth, residue):
    """Use all odd outer leaves. At depth k the terminal needs k trits."""
    if depth == 0:
        return 0
    if residue % 3 == 0:
        return None
    modulus = 3 ** (depth - 1)
    costs = []
    # A genuine unit-preserving path always has total clock at most 4k.
    for exponent in range(1, 4 * depth + 1):
        parent = inverse(residue, exponent)
        if parent is None:
            continue
        tail = minimum_clock(depth - 1, parent % modulus)
        if tail is not None:
            costs.append(exponent + tail)
    return min(costs)


@cache
def best_word(depth, residue):
    """Use unit outer leaves. At depth k their test needs k+1 trits."""
    if residue % 3 == 0:
        return None
    if depth == 0:
        return Fraction(0), ()
    modulus = 3**depth
    best = None
    # A legal first unit exponent at most four gives score at least 1/16.
    # A first exponent e >= k+6 gives score < 2^(k+1-e) <= 1/32,
    # since a (k-1)-step offset is at most (3/2)^(k-1)-1.
    for exponent in range(1, depth + 6):
        parent = inverse(residue, exponent)
        if parent is None:
            continue
        tail = best_word(depth - 1, parent % modulus)
        if tail is None:
            continue
        score = (1 + 3 * tail[0]) / (1 << exponent)
        if best is not None:
            require(score != best[0], "distinct maximizing prefixes tied")
        if best is None or score > best[0]:
            best = score, (exponent,) + tail[1]
    require(best is not None, "positive terminal lost every unit inverse")
    return best


def layer(root, depth):
    floor = minimum_clock(depth, root % (3**depth))
    score, word = best_word(depth, root % (3 ** (depth + 1)))
    leaf = root
    for exponent in word:
        parent = inverse(leaf, exponent)
        require(parent and parent % 3, "nonphysical maximizing branch")
        require(forward(parent) == (leaf, exponent), "forward inverse mismatch")
        leaf = parent
    clock = sum(word)
    require(score == root - Fraction(leaf * 3**depth, 1 << clock), "offset mismatch")
    return floor, clock - floor, leaf


def sample_unit_paths(root, depth):
    states = [(root, 0)]
    for _ in range(depth):
        following = []
        for state, clock in states:
            for exponent in range(1, 5):
                parent = inverse(state, exponent)
                if parent and parent % 3:
                    break
            else:
                raise ArithmeticError("no short unit parent")
            for gap in (exponent, exponent + 6):
                parent = inverse(state, gap)
                require(parent and parent % 3, "invalid sampled unit parent")
                following.append((parent, clock + gap))
        states = following
    return states


def main():
    roots = (1, 5, 7, 19, 1157)
    carries = switches = slacks = 0
    control = []
    for root in roots:
        layers = [layer(root, depth) for depth in range(12)]
        cap = max(excess for _, excess, _ in layers)
        for depth in range(1, 12):
            floor, excess, unit = layers[depth]
            next_floor, next_excess, next_unit = layers[depth - 1]
            difference = floor - next_floor
            require(1 <= difference <= 4, "least-clock transition outside 1..4")
            source_scale = (1 << (cap - excess)) * unit
            next_scale = (1 << (cap - next_excess)) * next_unit
            carry = (next_scale << difference) - 3 * source_scale
            require(1 <= carry <= 1 << (cap - excess), "invalid integral carry")
            if forward(unit)[0] != next_unit:
                jump = next_excess - excess - difference
                require(jump >= 1, "non-native change lacked excess jump")
                increment = next_unit - ((3 * unit) << jump)
                require(0 < increment < 1 << jump, "invalid positive switch interval")
                switches += 1
            if depth <= 8:
                for state, clock in sample_unit_paths(root, depth):
                    margin = clock - floor
                    successor, exponent = forward(state)
                    successor_margin = clock - exponent - next_floor
                    slack = (state << cap) - (source_scale << margin)
                    next_slack = (successor << cap) - (next_scale << successor_margin)
                    require(min(slack, next_slack) >= 0, "negative unit slack")
                    require(next_slack << exponent ==
                            3 * slack + (1 << cap) - (carry << margin),
                            "slack transition failed")
                    slacks += 1
            carries += 1
        if root == 1157:
            require(cap == 2, "finite small-cap control changed")
            control = [
                {"odd_depth": depth, "least_raw": layers[depth][0],
                 "excess": layers[depth][1], "unit_winner": layers[depth][2]}
                for depth in (11, 10, 9, 8)
            ]
            require([row["unit_winner"] for row in control] ==
                    [6847, 41083, 61625, 46219], "positive switch control changed")
    print(json.dumps({"roots": roots, "maximum_odd_depth": 11, "carries": carries,
                      "non_native_switches": switches, "sampled_slack_checks": slacks,
                      "root_1157": control}, indent=2))


if __name__ == "__main__":
    main()
