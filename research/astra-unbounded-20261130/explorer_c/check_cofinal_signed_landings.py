"""Verify prescribed signed prefixes and exact first odd ordinary product landings."""

import argparse
import random

from check_signed_zero_landing import predecessor, rational_step, require


def odd_part(n):
    exponent = (n & -n).bit_length() - 1
    return n >> exponent, exponent


def positive_numerator(dates):
    number = 0
    for date in dates:
        number = 3 * number + (1 << date)
    return number


def clear(number, depth):
    odd_dates = []
    raw = 0
    while depth > 0:
        if number & 1:
            odd_dates.append(raw)
        number, depth = rational_step(number, depth)
        raw += 1
    return number, raw, odd_dates


def steer(number, delta, joint=False):
    level = abs(delta)
    duration = 0
    extra_dates = []
    while level:
        start = duration
        common_odds = 0
        if joint:
            while not number % 2 and common_odds < 4:
                extra_dates.append(duration)
                number = (3 * number + 3 ** level + 1) // 2
                duration += 1
                common_odds += 1
        valuation = odd_part(3 ** level + 1)[1]
        if number % 2 == 0 and odd_part(number)[1] > valuation:
            extra_dates.append(duration)
            number = (3 * number + 3 ** level + 1) // 2
            duration += 1
            common_odds += 1
        while number % 2 == 0:
            number //= 2
            duration += 1
        if delta > 0:
            extra_dates.append(duration)
        number = (number + 3 ** (level - 1)) // 2
        duration += 1
        if joint:
            require(duration - start <= 7, 'joint level duration')
            require(3 * 2 ** (duration - start) <= 2 * 3 ** (common_odds + 1),
                    'joint inverse-scale contraction')
        level -= 1
    bound = 7 * abs(delta) if joint else 2 * abs(delta) + (abs(delta) + 1) // 2
    require(duration <= bound, 'grade steering time')
    return number, duration, extra_dates


def complete(mask, length, target, final_date=None, method='clear'):
    dates = [i for i in range(length) if (mask >> i) & 1]
    horizon = length
    if not dates:
        dates.append(horizon)
        horizon += 1
    numerator = positive_numerator(dates)
    total_signed = len(dates)
    current, depth, grade = numerator, total_signed + 1, 0
    for _ in range(horizon):
        grade += current & 1
        current, depth = rational_step(current, depth)
    delta = grade - total_signed - 1
    if method in ('steer', 'joint'):
        integer, duration, extra_dates = steer(current, delta, joint=(method == 'joint'))
        dates.extend(horizon + j for j in extra_dates)
    elif delta >= 0:
        require(depth == 0 and (delta == 0 or current % 3), 'surplus denominator')
        integer, duration, extra_dates = clear(current, delta)
        dates.extend(horizon + j for j in extra_dates)
    else:
        require(depth == -delta, 'deficit denominator')
        integer, duration, _ = clear(current, depth)
    state, even = odd_part(integer)
    raw = horizon + duration + even
    require(dates[-1] < raw, 'signed clock failed to clear')

    def insert(bit):
        nonlocal raw, state
        next_odd, exp = odd_part(3 * state + 1)
        signed_date = raw + exp + bit
        require(signed_date > dates[-1], 'nonchronological insertion')
        dates.append(signed_date)
        state, trailing = odd_part(next_odd + (1 << bit))
        raw += exp + trailing

    while state > 3:
        insert(0)
    if state == 3:
        insert(4)
        require(state == 21, 'three-to-one detour')
        insert(0)
    require(state == 1, 'reset failed')
    insert(0)
    require(state == 1 and dates[-1] == raw - 1, 'regeneration state')
    suffix = []
    current = target
    while current > 1:
        current, exp, bit = predecessor(current)
        suffix.append((exp, bit))
    target_duration = sum(exp for exp, _ in suffix)
    if final_date is not None:
        padding = final_date - raw - target_duration
        require(padding >= 12, 'padding shorter than conductor')
        sevens = padding % 3
        threes = (padding - 7 * sevens) // 3
        require(threes >= 0, 'negative loop multiplicity')
        for _ in range(threes):
            insert(0)
        for _ in range(sevens):
            insert(2)
            insert(0)
        require(state == 1, 'loop failed')
    for _, bit in reversed(suffix):
        insert(bit)
    require(state == target, 'target construction')
    return dates, raw


def check(mask, length, target, final_date=None, method='clear'):
    dates, raw = complete(mask, length, target, final_date, method)
    require(final_date is None or raw == final_date, 'common clock')
    encoded = sum(1 << j for j in dates if j < length)
    require(encoded == mask, 'changed signed prefix')
    numerator = positive_numerator(dates)
    signed, depth = -numerator, len(dates)
    observed = []
    for i in range(dates[-1] + 1):
        if signed & 1:
            observed.append(i)
        signed, depth = rational_step(signed, depth)
    require(signed == 0 and observed == dates, 'signed itinerary')
    positive, depth = numerator, len(dates) + 1
    for i in range(raw + 1):
        if not depth and positive & 1:
            break
        positive, depth = rational_step(positive, depth)
    require((i, positive, depth) == (raw, target, 0), 'first odd integral state')
    return raw - length


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-prefix', type=int, default=10)
    parser.add_argument('--method', choices=('clear', 'steer', 'joint'), default='clear')
    args = parser.parse_args()
    total = padded = 0
    for length in range(args.max_prefix + 1):
        late = 0
        for mask in range(1 << length):
            for target in (1, 3, 5, 27, 101):
                late = max(late, check(mask, length, target, method=args.method))
                total += 1
        for mask in range(1 << length):
            check(mask, length, 27, length + late + 12, args.method)
            padded += 1
    print(f'{total} exhaustive prefix/target completions through {args.max_prefix} bits.')
    print(f'{padded} further completions to target 27 at one common raw date per horizon.')
    gen = random.Random(280211)
    for length in (32, 64, 128, 256, 512):
        costs = sorted(check(gen.getrandbits(length), length, 27, method=args.method) for _ in range(200))
        print(f'horizon {length:3}: target 27 on 200 sampled prefixes, '
              f'extra raw ticks p50={costs[99]}, p90={costs[179]}, max={costs[-1]}')


if __name__ == '__main__':
    main()
