"""Exact earliest normalized-offset improvement for a supplied positive odd source."""

import argparse
import json


def require(condition, message):
    if not condition:
        raise ValueError(message)


def shortcut(state):
    return (3 * state + 1) // 2 if state % 2 else state // 2


def counted_endpoint(source, steps):
    state, grade = source, 0
    for _ in range(steps):
        grade += state % 2
        state = shortcut(state)
    return state, grade


def native_odd_dates(source, maximum_depth):
    """Map native raw clocks to (odd depth, true odd state), including zero."""
    dates = {0: (0, source)}
    state, clock = source, 0
    for depth in range(1, maximum_depth + 1):
        numerator = 3 * state + 1
        exponent = (numerator & -numerator).bit_length() - 1
        state = numerator >> exponent
        clock += exponent
        dates[clock] = depth, state
    require(clock <= 2 * maximum_depth + source.bit_length() - 1,
            "positive native clock bound failed")
    return dates


def complete_witness(source, depth, clock, terminal, debt, shift, odd_source):
    """Add the remaining true unit inverse edges and replay both padded starts."""
    outer = odd_source
    total = clock - shift
    added = []
    for _ in range(debt):
        for exponent in range(1, 5):
            numerator = (outer << exponent) - 1
            if numerator % 3 == 0 and (numerator // 3) % 3:
                outer = numerator // 3
                total += exponent
                added.append(exponent)
                break
        else:
            raise ValueError("no bounded unit inverse at an extendible crossing")

    aligned = max(clock, total)
    upper = source << (aligned - clock)
    lower = outer << (aligned - total)
    require(0 < lower < upper, "strict dyadic descent failed")
    require(counted_endpoint(upper, aligned) == (terminal, depth),
            "native replay failed")
    require(counted_endpoint(lower, aligned) == (terminal, depth),
            "completed comparison replay failed")
    scalar_source = odd_source << shift
    gap = 3**debt * source - scalar_source
    require(0 < 3 * gap < 1 << shift, "invalid first-crossing interval")
    require(counted_endpoint(scalar_source, clock) == (terminal, depth - debt),
            "affine comparison replay failed")
    return {
        "odd_depth": depth,
        "native_raw_clock": clock,
        "terminal": terminal,
        "grade_difference": debt,
        "initial_even_steps": shift,
        "affine_comparison_source": scalar_source,
        "affine_gap": gap,
        "added_unit_exponents": added,
        "aligned_raw_clock": aligned,
        "upper": upper,
        "lower": lower,
    }


def earliest_witness(source, maximum_depth):
    """Return the least strict depth through maximum_depth, or a bounded negative."""
    require(isinstance(source, int) and source > 0 and source % 2,
            "a positive odd integer source is required")
    require(isinstance(maximum_depth, int) and maximum_depth >= 0,
            "a nonnegative odd depth is required")
    dates = native_odd_dates(source, maximum_depth)
    clocks = list(dates)
    best_depth = maximum_depth + 1
    best = None
    power_source = source
    candidates = 0
    steps = 0

    for debt in range(maximum_depth):
        if debt + 1 >= best_depth:
            break
        for shift in range(2, power_source.bit_length()):
            clock_limit = clocks[best_depth - 1]
            if shift >= clock_limit:
                break
            odd_source = power_source >> shift
            if odd_source % 2 == 0 or (debt and odd_source % 3 == 0):
                continue
            gap = power_source - (odd_source << shift)
            if 3 * gap >= 1 << shift:
                continue
            candidates += 1
            state, grade = odd_source, 0
            for clock in range(shift + 1, clock_limit + 1):
                grade += state % 2
                state = shortcut(state)
                steps += 1
                native = dates.get(clock)
                if native == (grade + debt, state) and grade > 0:
                    best_depth = grade + debt
                    best = complete_witness(source, best_depth, clock, state,
                                            debt, shift, odd_source)
                    break
        power_source *= 3

    return {
        "source": source,
        "searched_through_odd_depth": maximum_depth,
        "maximum_native_clock": clocks[-1],
        "actual_scalar_candidates_tested": candidates,
        "comparison_shortcut_steps": steps,
        "earliest_witness": best,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=int, required=True)
    parser.add_argument("--odd-depth", type=int, required=True)
    arguments = parser.parse_args()
    print(json.dumps(earliest_witness(arguments.source, arguments.odd_depth),
                     indent=2))
