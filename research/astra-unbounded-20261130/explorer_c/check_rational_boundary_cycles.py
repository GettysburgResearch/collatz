"""All primitive candidate boundary periods through a specified binary length."""

import argparse
from functools import reduce
from math import gcd
import json


def primitive_necklaces(length):
    # Fredricksen–Kessler–Maiorana generation in the binary PAIR alphabet.
    values = [0] * (length + 1)

    def visit(index, period):
        if index > length:
            if period == length:
                yield tuple(values[1:])
            return
        values[index] = values[index - period]
        yield from visit(index + 1, period)
        if not values[index - period]:
            values[index] = 1
            yield from visit(index + 1, index)

    yield from visit(1, 1)


def period_data(bits):
    numerator = reduce(lambda value, bit: 4 * value + 2 + bit, bits, 0)
    denominator = 4 ** len(bits) - 1
    common = gcd(numerator, denominator)
    return numerator // common, denominator // common


def residues(numerator, denominator):
    value = numerator % denominator
    orbit = [value]
    while (value := (2 * value) % denominator) != orbit[0]:
        orbit.append(value)
    return orbit


def rational_step(numerator, denominator):
    return (3 * numerator + denominator) // 2 if numerator % 2 else numerator // 2


def find_cycle(start, denominator, limit):
    seen = {}
    odd_count = ticks = 0
    numerator = start
    while numerator not in seen and numerator and ticks < limit:
        seen[numerator] = (ticks, odd_count)
        odd_count += numerator % 2
        numerator = rational_step(numerator, denominator)
        ticks += 1
    if not numerator or numerator not in seen:
        return None
    entry, prior_count = seen[numerator]
    return [start, entry, ticks - entry, numerator, odd_count - prior_count]


def witness(candidates, denominator, limit):
    for seed in candidates:
        proof = find_cycle(seed, denominator, limit)
        if proof is not None:
            return proof
    return None


def check_witness(proof, denominator):
    seed, entry, period, saved, expected_count = proof
    assert entry >= 0 and period > 0 and expected_count > 0
    value = seed
    for _ in range(entry):
        value = rational_step(value, denominator)
    assert value == saved and value
    count = 0
    for _ in range(period):
        count += value % 2
        value = rational_step(value, denominator)
    assert value == saved and count == expected_count


def run(max_pairs, limit, full):
    summaries, proofs, unresolved = [], [], []
    for length in range(2, max_pairs + 1):
        verified = count = max_entry = max_period = 0
        for bits in primitive_necklaces(length):
            count += 1
            a, q = period_data(bits)
            orbit = residues(a, q)
            assert len(orbit) == 2 * length
            left = witness([-s for s in orbit], q, limit)
            right = witness([q - s for s in orbit], q, limit)
            word = ''.join(str(bit) for bit in bits)
            if left is None or right is None:
                unresolved.append([word, a, q, left is not None, right is not None])
                continue
            check_witness(left, q)
            check_witness(right, q)
            verified += 1
            max_entry = max(max_entry, left[1], right[1])
            max_period = max(max_period, left[2], right[2])
            if full:
                proofs.append([word, a, q, left, right])
        summaries.append({'binary_period': 2 * length, 'primitive_necklaces': count,
                          'verified': verified, 'maximum_recorded_entry': max_entry,
                          'maximum_recorded_cycle_length': max_period})
    return {'pair_alphabet': ['10', '11'], 'minimum_tested_pair_period': 2,
            'maximum_tested_pair_period': max_pairs,
            'raw_step_limit_per_candidate_control': limit,
            'summaries': summaries, 'unresolved': unresolved,
            'total_verified': sum(row['verified'] for row in summaries),
            'certificate_fields': ['pair_word', 'numerator', 'denominator', 'left', 'right'],
            'control_fields': ['numerator', 'entry', 'period', 'recurrent_numerator', 'cycle_odds'],
            'certificates': proofs}


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-pairs', type=int, default=12)
    parser.add_argument('--limit', type=int, default=10000)
    parser.add_argument('--full', action='store_true')
    options = parser.parse_args()
    print(json.dumps(run(options.max_pairs, options.limit, options.full), separators=(',', ':')))
