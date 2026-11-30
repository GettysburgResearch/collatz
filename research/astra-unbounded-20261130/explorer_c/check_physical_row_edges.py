"""Compare all-time counted classes and exact rows on finite positive intervals."""

from fractions import Fraction
import json


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def advance(value, length):
    count = 0
    for _ in range(length):
        count += value % 2
        value = step(value)
    return value, count


# All arms examined below must first be verified to hit 1. No cutoff is
# converted into a negative membership decision.
first = {1: (0, 0)}


def first_one(value):
    path = []
    while value not in first:
        path.append(value)
        if len(path) > 10000:
            raise RuntimeError('First arrival at 1 unverified')
        value = step(value)
    clock, count = first[value]
    for member in reversed(path):
        clock += 1
        count += member % 2
        first[member] = clock, count
    return clock, count


def signature(value):
    clock, count = first_one(value)
    return clock - 2 * count


def first_join(source, offset, target, grade):
    left, left_count = advance(source, offset)
    right, right_count = target, grade
    delay = 0
    while left != right:
        left_count += left % 2
        right_count += right % 2
        left = step(left)
        right = step(right)
        delay += 1
        if delay > 10000:
            raise RuntimeError('Aligned visit unverified')
    assert left_count == right_count
    return delay


def inverse_unit(target, min_exponent):
    exponent = min_exponent
    while True:
        numerator = (1 << exponent) * target - 1
        if numerator % 3 == 0 and numerator % 9:
            return numerator // 3, exponent
        exponent += 1


def ceil_four_thirds(value):
    exponent = 0
    trial = Fraction(1)
    while trial < value:
        trial *= Fraction(4, 3)
        exponent += 1
    while trial * Fraction(3, 4) >= value:
        trial *= Fraction(3, 4)
        exponent -= 1
    return exponent


def main():
    rows = []
    constructed = []
    for target in (1, 5, 7, 31):
        target_signature = signature(target)
        for grade in range(4):
            nearest = None
            candidates = exact = eventual = 0
            matched_one_odd = 0
            for offset in range(4, 14):
                power = 1 << offset
                center = Fraction(target * power, 3**grade)
                radius = max(8, power // 2)
                start = max(1, int(center) - radius)
                end = int(center) + radius
                for source in range(start, end + 1):
                    candidates += 1
                    # At the standard two-clock, one-odd lap, equality of
                    # this signature gives both the raw phase and odd count.
                    extended = signature(source) == offset + target_signature - 2 * grade
                    endpoint = advance(source, offset) == (target, grade)
                    if target == 1:
                        coordinate = Fraction(3**grade * source, power)
                        decoded = ceil_four_thirds(coordinate)
                        clock, count = offset + 2 * decoded, grade + decoded
                        accepted = min(clock, count) >= 0 and advance(source, clock) == (1, count)
                        assert accepted == extended
                        assert endpoint == (extended and coordinate <= 1)
                        if extended and not endpoint:
                            assert coordinate > Fraction(1000, 999)
                    if endpoint:
                        assert extended
                        exact += 1
                    if not extended:
                        continue
                    eventual += 1
                    delay = first_join(source, offset, target, grade)
                    assert (delay == 0) == endpoint
                    if target == 1 and delay:
                        assert delay == 2 * decoded - 1
                    if grade == 1 and endpoint:
                        initial_halvings = (source & -source).bit_length() - 1
                        assert initial_halvings < offset
                        assert 3 * source == power * target - (1 << initial_halvings)
                        matched_one_odd += 1
                    if not endpoint:
                        distance = abs(Fraction(source, power) - Fraction(target, 3**grade))
                        if nearest is None or distance < nearest[0]:
                            nearest = distance, offset, source, delay
            rows.append({
                'target': target, 'odd_offset': grade, 'tested_source_dates': candidates,
                'exact_row_members': exact, 'all_time_members': eventual,
                'one_odd_formula_checks': matched_one_odd,
                'nearest_delayed_in_scanned_intervals': None if nearest is None else {
                    'normalized_distance': str(nearest[0]), 'raw_offset': nearest[1],
                    'source': nearest[2], 'first_delay': nearest[3],
                },
            })
            native = target
            native_count = 0
            for delay in range(1, 33):
                odd = native % 2
                native_count += odd
                native = step(native)
                if not odd:
                    continue
                ancestor, length = inverse_unit(native, 2 + delay)
                for _ in range(grade + native_count - 1):
                    ancestor, extra = inverse_unit(ancestor, 1)
                    length += extra
                offset = length - delay
                assert ancestor % 2 and ancestor % 3
                assert offset >= 0
                assert first_join(ancestor, offset, target, grade) == delay
                constructed.append((target, grade, delay, offset, ancestor.bit_length()))
    return {
        'checked_targets': [1, 5, 7, 31], 'scanned_raw_offsets': [4, 13],
        'scan_radius': 'max(8,2^(N-1)) around floor(2^N y/3^q), positive sources',
        'finite_membership_method': 'observed first visits to 1 and the complete (2,1) lap lattice',
        'searched_standard_trajectories': len(first),
        'tested_source_dates': sum(row['tested_source_dates'] for row in rows),
        'standard_root_single_clock_decisions': sum(row['tested_source_dates'] for row in rows if row['target'] == 1),
        'rows': rows,
        'rigidly_delayed_inverse_constructions': len(constructed),
        'largest_verified_first_delay': max(row[2] for row in constructed),
        'largest_constructed_source_bits': max(row[4] for row in constructed),
        'explicit_strip_constant_claimed_from_finite_data': False,
    }


if __name__ == '__main__':
    print(json.dumps(main(), indent=2))
