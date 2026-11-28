"""Finite ordinary controls for extremal intercepts and dyadic transport."""

from fractions import Fraction
from functools import cache


def require(condition, message):
    if not condition:
        raise ValueError(message)


def odd_step(x):
    value = 3 * x + 1
    exponent = (value & -value).bit_length() - 1
    return value >> exponent, exponent


def unit_children(y, cap):
    for exponent in range(1, cap + 1):
        numerator = (y << exponent) - 1
        if numerator % 3 == 0 and numerator % 9:
            yield exponent, numerator // 3


def cap_at_depth(depth):
    # 2^e <= 16 * (3 * (3/2)^(depth - 1) - 2)
    bound = 16 * (3 * Fraction(3, 2) ** (depth - 1) - 2)
    return (bound.numerator // bound.denominator).bit_length() - 1


@cache
def optimal_word(residue, depth):
    if not depth:
        return Fraction(), ()
    # The positive odd lift supplies exactly the same eligible exponent words.
    modulus = 3 ** (depth + 1)
    y = residue if residue % 2 else residue + modulus
    next_modulus = 3 ** depth
    best_value = Fraction(-1)
    best_word = None
    for exponent, child in unit_children(y, cap_at_depth(depth)):
        extra, suffix = optimal_word(child % next_modulus, depth - 1)
        value = (1 + 3 * extra) / (1 << exponent)
        if value > best_value:
            best_value = value
            best_word = (exponent,) + suffix
        elif value == best_value:
            raise ValueError("two minimizing unit words")
    require(best_word is not None, "missing unit path")
    return best_value, best_word


def root_minimum(root, depth):
    value, word = optimal_word(root % 3 ** (depth + 1), depth)
    source = root
    for exponent in word:
        numerator = (source << exponent) - 1
        require(numerator % 3 == 0 and numerator % 9, "nonunit inverse route")
        source = numerator // 3
    clock = sum(word)
    representative = Fraction(source, 1 << clock)
    require((root - value) / 3 ** depth == representative, "inverse intercept")
    return representative, clock, source, value


def direct_values(root, depth, cap):
    paths = [(root, 0)]
    for _ in range(depth):
        paths = [
            (child, clock + exponent)
            for target, clock in paths
            for exponent, child in unit_children(target, cap)
        ]
    return [root - Fraction(source * 3 ** depth, 1 << clock) for source, clock in paths]


def check_rooted_minima():
    direct_checks = 0
    native = 0
    switches = 0
    for root in range(1, 240, 2):
        if root % 3 == 0:
            continue
        prior, next_clock, next_source, _ = root_minimum(root, 0)
        for depth in range(1, 8):
            current, clock, source, value = root_minimum(root, depth)
            step = prior - 3 * current
            require(0 < step <= Fraction(1, 1 << clock), "successor inequality")
            first_lift = next(unit_children(next_source, 4))[0]
            require(step >= Fraction(1, 1 << (next_clock + first_lift)), "parent floor")
            if next_clock <= clock:
                image, e = odd_step(source)
                require(image == next_source and next_clock == clock - e, "native transition")
                native += 1
            else:
                delta = next_clock - clock
                digit = next_source - (3 * source << delta)
                require(0 < digit < 1 << delta and digit % 2 and digit % 3, "switched digit")
                switches += 1
            if depth <= 4 and root <= 37:
                require(max(direct_values(root, depth, cap_at_depth(depth))) == value, "direct maximum")
                direct_checks += 1
            if root == 1:
                require(value == 1 - Fraction(3, 4) ** depth, "self-loop extremum")
            prior, next_clock, next_source = current, clock, source
    return direct_checks, native, switches


def check_total_representatives():
    checked = 0
    for n in range(1, 501, 2):
        y, exponent = odd_step(n)
        for k in range(1, 6):
            lift = 4 ** k
            sibling = lift * n + (lift - 1) // 3
            image, sibling_exponent = odd_step(sibling)
            require(image == y and sibling_exponent == exponent + 2 * k, "sibling")
            if sibling % 3:
                displacement = Fraction(sibling, lift) - n
                target_displacement = Fraction(3 * sibling + 1, lift) - 3 * n
                require(0 < displacement < Fraction(1, 3), "sibling displacement")
                require(3 * displacement < target_displacement <= 4 * displacement, "grade lift")
                checked += 1
        # Finite endpoint marks only. No positive escape is used.
    return checked



def dyadic_scale(exponent):
    if exponent >= 0:
        return Fraction(1 << exponent)
    return Fraction(1, 1 << -exponent)


def ranked_path(x, depth):
    values = [x]
    clocks = [0]
    for _ in range(depth):
        x, e = odd_step(x)
        values.append(x)
        clocks.append(clocks[-1] + e)
    return values, clocks


def check_repayments():
    improved = 0
    deferred = 0
    for n in range(1, 501, 2):
        if n % 3 == 0:
            continue
        native, native_clocks = ranked_path(n, 7)
        for d in range(1, 8):
            _, _, v, _ = root_minimum(native[d], d)
            if v == n:
                continue
            rival, rival_clocks = ranked_path(v, d)
            require(rival[d] == native[d], "rival endpoint")
            excess = [
                rival_clocks[d] - rival_clocks[i] - native_clocks[d] + native_clocks[i]
                for i in range(d + 1)
            ]
            difference = [dyadic_scale(-a) * y - x for a, y, x in zip(excess, rival, native)]
            require(difference[0] < 0 and difference[d] == 0, "strict improvement")
            for i in range(d):
                step = native_clocks[i + 1] - native_clocks[i]
                lifted = (3 * difference[i] + dyadic_scale(-excess[i]) - 1) / (1 << step)
                require(lifted == difference[i + 1], "repayment recurrence")
            idx = 0 if excess[0] <= 0 else next(i for i, a in enumerate(excess) if a < 0)
            member = (1 << -excess[idx]) * rival[idx]
            require(member < native[idx], "physical repayment")
            require(-excess[idx] + rival_clocks[d] - rival_clocks[idx]
                    == native_clocks[d] - native_clocks[idx], "balanced repayment")
            improved += 1
            deferred += idx > 0
    return improved, deferred


if __name__ == "__main__":
    direct, native, switched = check_rooted_minima()
    lifts = check_total_representatives()
    print(f"direct rooted maxima {direct}, native transitions {native}, switches {switched}, unit lifts {lifts}")
    improved, deferred = check_repayments()
    print(f"strict improvements {improved}, deferred ordinary repayments {deferred}")
