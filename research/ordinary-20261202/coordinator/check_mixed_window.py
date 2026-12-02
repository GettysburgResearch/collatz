"""Exact mixed-radix occupancy certificate. Requires NumPy; no floating operations."""
import argparse
from collections import defaultdict
from pathlib import Path
import numpy as np
from check_bounded_interval import ceil_div, log_bracket, require, smallest_denominator


def scaled_residues(values, scale, modulus):
    """Multiply modulo 3^k, for k<=22, without a uint64 overflow."""
    require(modulus <= 3**22, "residue precision")
    low = values & 65535
    high = values >> 16
    require((65535 + modulus // 65536) * modulus < 2**64, "split multiplication")
    return (low * scale + high * ((scale << 16) % modulus)) % modulus


def layer_ranges(k, floor, ceiling, landing_cap, y_low, y_high, backwards):
    """At each clock return allowed grades with the valuation-two guard."""
    power = 1
    cap = 3 * floor
    result = []
    for j in range(k + 1):
        row = {}
        # For these input cells both y and every admitted site are in [floor,7*floor].
        # The product error is <8/7. Hence the ratio 2^grade/3^j is between 1/8 and 8.
        pivot = power.bit_length() - 1
        for grade in range(max(j, pivot - 3), min(2*j, pivot + 4) + 1):
            two = 1 << grade
            if backwards:
                if y_high*two >= floor*power and y_low*two*(cap-k) <= ceiling*power*cap:
                    row[grade] = y_low*two*(cap-k) <= landing_cap*power*cap
            else:
                if y_low*power <= ceiling*two and y_high*power*cap >= floor*two*(cap-k):
                    row[grade] = y_low*power <= landing_cap*two
        result.append(row)
        power *= 3
    return result


def future_counts(rows):
    states = {0: 1}
    for row in rows[1:]:
        result = {}
        for grade, two_ok in row.items():
            result[grade] = states.get(grade-1, 0)
            if two_ok:
                result[grade] += states.get(grade-2, 0)
        states = result
    return states


def past_residues(rows, steps):
    modulus = 3**steps
    states = {0: np.zeros(1, dtype=np.uint64)}
    power = 1
    for j, row in enumerate(rows[:-1]):
        future = defaultdict(list)
        for grade, carries in states.items():
            for edge in (1, 2):
                if (edge == 1 or row[grade]) and grade+edge in rows[j+1]:
                    future[grade+edge].append(((carries << edge) + power) % modulus)
        states = {grade: np.concatenate(block) for grade, block in future.items()}
        power *= 3
    residues = [scaled_residues(carries, pow(2, -grade, modulus), modulus)
                for grade, carries in states.items()]
    return np.concatenate(residues) if residues else np.empty(0, dtype=np.uint64)


def largest_cyclic_window(values, modulus, length):
    if not len(values):
        return 0
    periods, rem = divmod(length, modulus)
    if not rem:
        return periods * len(values)
    ordered = np.sort(values)
    twice = np.concatenate((ordered, ordered + modulus))
    ends = twice.searchsorted(ordered + rem, side="left")
    return periods * len(values) + int((ends - np.arange(len(ordered))).max())


def count_cell(log_floor, divisions, index, k, length, bins):
    base = 1 << log_floor
    low = base + base * index // divisions
    upper = base + base * (index+1) // divisions
    cap = (16 * upper + 7) // 3
    landing = 4 * upper + 2
    require(cap <= 7*low and 8*max(length,k) < 3*low, "grade window and product correction")
    step = low // bins
    modulus = 3**k
    total = 0
    for y_low in range(low, cap+1, step):
        y_high = min(cap, y_low+step-1)
        past = past_residues(layer_ranges(k, low, cap, landing, y_low, y_high, True), k)
        forward = layer_ranges(length, low, cap, landing, y_low, y_high, False)
        for grade, words in future_counts(forward).items():
            if words:
                binary_modulus = 1 << (grade+1)
                population = ceil_div(y_high-y_low+1, binary_modulus)
                scaled = scaled_residues(past, pow(2, -grade-1, modulus), modulus)
                total += words * largest_cyclic_window(scaled, modulus, population)
    return low, upper, total


def replay(begin, end):
    (a,b), (c,d) = log_bracket(2048)
    cells = 0
    worst = (0, 1, None)
    plan = Path(__file__).with_name("mixed_window_parameters.txt").read_text().splitlines()
    require(len(plan) == 128, "complete octave list")
    for power, line in enumerate(plan, 71):
        headers = line.split()
        require(int(headers[0]) == power and len(headers) == 9, "octave partition")
        if not begin <= power <= end:
            continue
        for i, section in enumerate(headers[1:]):
            items = section.split(',')
            require(len(items) in (1, 4), "complete eighth")
            for j, pair in enumerate(items):
                k, length = map(int, pair.split('/'))
                require(1 <= k <= 22 and 1 <= length <= 150, "word parameters")
                divisions = 8 * len(items)
                index = i*len(items)+j
                low, upper, p = count_cell(power, divisions, index, k, length, 3 if divisions == 8 else 4)
                required = smallest_denominator(12*upper*a+b, 12*upper*b, 2*low*c+d, 2*low*d)
                require(p < required, f"clock still possible {power} {divisions} {index}")
                cells += 1
                if p*worst[1] > required*worst[0]:
                    worst = p, required, (power, divisions, index)
    return cells, worst


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--begin', type=int, default=71)
    parser.add_argument('--end', type=int, default=198)
    args = parser.parse_args()
    require(71 <= args.begin <= args.end <= 198, "replay range")
    print("verified cells and closest comparison", replay(args.begin, args.end))
