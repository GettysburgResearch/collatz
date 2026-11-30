"""Check the actual signed and positive rational orbits in the landing construction."""

import argparse
from fractions import Fraction


def require(condition, detail):
    if not condition:
        raise AssertionError(detail)


def predecessor(target):
    height = target.bit_length() - 1
    for bit in (height, height - 1):
        if bit < 1:
            continue
        residual = target - (1 << bit)
        if residual % 3:
            exponent = 1 if residual % 3 == 2 else 2
            source = ((residual << exponent) - 1) // 3
            require(0 < source < target and source % 2,
                    (target, bit, exponent, source))
            return source, exponent, bit
    raise AssertionError(('missing predecessor', target))


def build(target):
    steps = []
    current = target
    while current > 1:
        source, exponent, bit = predecessor(current)
        steps.append((exponent, bit))
        current = source
    dates = [0]
    raw_odd_landing = 3
    for exponent, bit in reversed(steps):
        raw_odd_landing += exponent
        new_date = raw_odd_landing + bit
        require(dates[-1] < new_date, (target, new_date, dates[-1]))
        dates.append(new_date)
    return dates, raw_odd_landing


def rational_step(numerator, depth):
    """Apply one literal shortcut step to numerator / 3**depth, in lowest terms."""
    if numerator & 1:
        if depth:
            return (numerator + 3 ** (depth - 1)) // 2, depth - 1
        return (3 * numerator + 1) // 2, depth
    return numerator // 2, depth


def check_one(target):
    dates, landing = build(target)
    numerator = 0
    for date in dates:
        numerator = 3 * numerator + (1 << date)
    grade = len(dates)
    signed, depth = -numerator, grade
    observed = []
    for raw in range(dates[-1] + 1):
        if signed & 1:
            observed.append(raw)
        signed, depth = rational_step(signed, depth)
    require(signed == 0 and observed == dates, ('signed orbit', target))
    pos, depth = numerator, grade + 1
    first_int = None
    positive_odds = []
    for raw in range(landing + 1):
        if not depth and first_int is None:
            first_int = (raw, pos)
        if pos & 1:
            if not depth:
                break
            positive_odds.append(raw)
        pos, depth = rational_step(pos, depth)
    require((raw, pos, depth) == (landing, target, 0), ('positive orbit', target))
    require(first_int is not None and first_int[1] in (target, 2 * target),
            ('integral entrance', target))
    require(len(positive_odds) == grade + 1, ('positive grade', target))
    if target > 1:
        height = target.bit_length() - 1
        require(dates[-1] - landing in (height, height - 1), ('terminal gap', target))
    return grade, landing, dates[-1], Fraction(numerator, 3 ** (grade + 1))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-odd', type=int, default=16383)
    args = parser.parse_args()
    require(args.max_odd >= 1, 'max-odd must be positive')
    maxima = [(0, 0)] * 3
    count = 0
    for target in range(1, args.max_odd + 1, 2):
        values = check_one(target)
        for i in range(3):
            if maxima[i][0] < values[i]:
                maxima[i] = values[i], target
        count += 1
    print(f'Checked {count} odd targets through {args.max_odd} by both exact rational orbits.')
    for name, (value, target) in zip(('signed grade', 'positive landing date',
                                     'last signed odd date'), maxima):
        print(f'Maximum {name}: {value} (first target attaining it: {target}).')
    for target in (1, 3, 5, 7, 15, 27, 63):
        grade, raw, last, value = check_one(target)
        print(f'n={target}: v={value}, signed grade={grade}, '
              f'first odd ordinary date={raw}, last signed odd date={last}')


if __name__ == '__main__':
    main()
