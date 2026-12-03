"""Construct disjoint ordinary four-tuples separating at one winding-two seam."""

import argparse
from dataclasses import dataclass
from fractions import Fraction


def nominal(date):
    exponent = date - 1
    power = 3 ** abs(exponent)
    if exponent < 0:
        return Fraction(2 << power.bit_length(), power)
    return Fraction(2 * power, 1 << (power.bit_length() - 1))


def winding(date):
    factor = 3 * nominal(date) / nominal(date + 1)
    assert factor in (2, 4)
    return 1 if factor == 2 else 2


def choices(past, future):
    one = (1,) * 4
    two = (2,) * 4
    tags = {date: (two, two) if nominal(date) > 3 else (one, one)
            for date in range(-past, 0)}
    tags.update({
        0: (two, one),
        1: ((1, 1, 2, 2), (1, 1, 2, 1)),
        2: (two, (1, 1, 2, 2)),
        3: ((2, 2, 1, 2), (2, 1, 1, 1)),
    })
    difference = 4
    date = 4
    while True:
        if nominal(date) > 3:
            assert difference == 4
            tags[date] = (two, two)
            if date >= future:
                return tags, date
        elif difference == 3:
            tags[date] = (one, (2, 1, 1, 1))
        else:
            assert difference == 2 and winding(date) == 1
            tags[date] = ((2, 2, 1, 1), one)
        first, second = tags[date]
        numerator = 3 * difference + sum(first) - sum(second)
        difference, remainder = divmod(numerator, 1 << winding(date))
        assert not remainder
        date += 1


def word(tags, group, book, start, stop):
    bits, carry = 0, 0
    for date in range(start, stop):
        carry = 3 * carry + (tags[date][group][book] << bits)
        bits += winding(date)
    return bits, carry


def start_residue(tags, group, book, past, last):
    forward_bits, carry = word(tags, group, book, 0, last)
    dyadic = 1 << (forward_bits + 2)
    binary = ((2 << forward_bits) - carry) * pow(3, -last, dyadic) % dyadic
    past_bits, carry = word(tags, group, book, -past, 0)
    ternary = 3 ** (past + 1)
    trit = (3**past + carry) * pow(2, -past_bits, ternary) % ternary
    residue = binary + dyadic * ((trit - binary) * pow(dyadic, -1, ternary) % ternary)
    return residue, dyadic * ternary


def nearest(target, residue, modulus):
    return residue + modulus * round(Fraction(target - residue, modulus))


@dataclass
class Arm:
    group: int
    book: int
    copy: int
    positions: dict


def make_arm(tags, group, book, copy, initial, past, last):
    positions = {0: initial}
    for date in range(0, last):
        numerator = 3 * positions[date] + tags[date][group][book]
        positions[date + 1], remainder = divmod(numerator, 1 << winding(date))
        assert not remainder
    for date in range(-1, -past - 1, -1):
        numerator = (positions[date + 1] << winding(date)) - tags[date][group][book]
        positions[date], remainder = divmod(numerator, 3)
        assert not remainder
    return Arm(group, book, copy, positions)


def verify(arms, tags, past, last, copies, reference, margin):
    true_states = set()
    old_order = None
    differences = {}
    for date in range(-past, last + 1):
        sums = {(group, copy): 0 for group in range(2) for copy in range(copies)}
        book_bounds = [[None, None] for _ in range(4)]
        ordering = sorted(range(len(arms)), key=lambda index: arms[index].positions[date])
        if old_order is not None:
            assert old_order == ordering
        old_order = ordering
        for arm in arms:
            label = arm.positions[date]
            assert 2 * reference - margin <= label < 2 * (2 * reference - margin)
            tag = tags[date][arm.group][arm.book]
            state, residue = divmod(label, tag)
            assert not residue and state % 2 and state % 3
            assert reference < state < 3 * reference and state not in true_states
            true_states.add(state)
            if date < last:
                next_state = arm.positions[date + 1] // tags[date + 1][arm.group][arm.book]
                numerator = 3 * state + 1
                assert numerator // (numerator & -numerator) == next_state
            sums[arm.group, arm.copy] += label
            low, high = book_bounds[arm.book]
            book_bounds[arm.book] = [min(low, label), max(high, label)] if low is not None else [label, label]
        assert all(a[1] < b[0] for a, b in zip(book_bounds, book_bounds[1:]))
        group_sums = [{sums[group, copy] for copy in range(copies)} for group in range(2)]
        assert all(len(values) == 1 for values in group_sums)
        difference = group_sums[0].pop() - group_sums[1].pop()
        differences[date] = difference
        assert (difference == 0) if date <= 0 else (1 <= difference <= 4)
    print(f"{copies} disjoint quadruples in each of two groups, {len(true_states)} distinct ordinary states")
    print(f"Exact sums tied from dates {-past} through 0 and separated from 1 through {last}")
    print("Differences at dates zero through the final date:", [differences[i] for i in range(last + 1)])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--copies", type=int, default=16)
    parser.add_argument("--past", type=int, default=19)
    parser.add_argument("--future", type=int, default=20)
    args = parser.parse_args()
    assert min(args.copies, args.past, args.future) >= 1
    tags, last = choices(args.past, args.future)
    data = [[start_residue(tags, group, book, args.past, last)
             for book in range(4)] for group in range(2)]
    modulus = data[0][0][1]
    residues = [[value for value, q in group if q == modulus] for group in data]
    assert all(len(row) == 4 for row in residues)
    assert sum(residues[0]) % modulus == sum(residues[1]) % modulus
    spacing = 32 * args.copies * modulus
    margin = 100 * spacing
    reference = 100 * margin * 3 ** (max(args.past, last) + 2)
    center = nominal(0) * reference
    common_sum = nearest(4 * center, sum(residues[0]) % modulus, modulus)
    arms = []
    for group, row in enumerate(residues):
        for copy in range(args.copies):
            first_three = [nearest(center + (2 * book - 3) * spacing, row[book], modulus)
                           + copy * modulus for book in range(3)]
            starts = first_three + [common_sum - sum(first_three)]
            for book, start in enumerate(starts):
                assert start % modulus == row[book]
                arms.append(make_arm(tags, group, book, copy, start, args.past, last))
    verify(arms, tags, args.past, last, args.copies, reference, margin)


if __name__ == "__main__":
    main()
