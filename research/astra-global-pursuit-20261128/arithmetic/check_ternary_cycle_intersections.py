"""Exact native-cycle, endpoint contact and high-cut controls."""
from fractions import Fraction
from itertools import permutations


def check(test, detail):
    if not test:
        raise RuntimeError(detail)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def cycle(n):
    entries = [n]
    current = step(n)
    while current != n:
        check(current not in entries, (n, current))
        entries.append(current)
        current = step(current)
    return entries


def centered(n):
    return abs(2 * n + 1)


def sign(n):
    return 1 if 2 * n + 1 > 0 else -1


def endpoints(n):
    rotation = 2 * centered(n)
    return rotation, rotation - sign(n)


def normalize_three(x):
    x = Fraction(x)
    level = 0
    while x < 1:
        x *= 3
        level -= 1
    while x >= 3:
        x /= 3
        level += 1
    return level, x


def point_weight2(cell, x):
    lo, hi = sorted(endpoints(cell))
    _, normalized = normalize_three(Fraction(x, lo))
    y = lo * normalized
    return int(lo < y <= hi) + int(lo <= y < hi)


def contact_weight2(c, d):
    lo, hi = sorted(endpoints(c))
    lower, upper = sorted(endpoints(d))
    scale = Fraction(1)
    while upper * scale >= lo:
        scale /= 3
    scale *= 3
    while upper * scale < lo:
        scale *= 3
    weight = 0
    while lower * scale <= hi:
        left, right = max(lo, lower * scale), min(hi, upper * scale)
        weight += 2 if left < right else int(left == right)
        scale *= 3
    return weight


def containment_weight2(c, d):
    lo, hi = sorted(endpoints(c))
    lower, upper = sorted(endpoints(d))
    _, normalized = normalize_three(Fraction(lo, lower))
    scaled_lo = lower * normalized
    scaled_hi = scaled_lo * Fraction(hi, lo)
    if scaled_hi > upper:
        return 0
    inside = int(lower < scaled_lo) + int(scaled_hi < upper)
    return inside  # Identical cells have zero weight in a proper containment.


def symmetric_floor2(x):
    level, normalized = normalize_three(x)
    return 2 * level - int(normalized == 1)


def potential2(reference, v):
    return sum(symmetric_floor2(Fraction(v, centered(n))) for n in reference)


def ceiling_ratio(v, b):
    level, normalized = normalize_three(Fraction(v, b))
    return level + int(normalized > 1)


def carry(v, b):
    return ceiling_ratio(2 * v, b) - ceiling_ratio(v, b)


def main():
    cycles = [cycle(n) for n in (0, 1, -1, -5, -17)]
    pairs = 0
    for C, D in permutations(cycles, 2):
        qC, qD = sum(c % 2 for c in C), sum(d % 2 for d in D)
        delta = qC * len(D) - qD * len(C)
        signed2 = sum(
            sign(d) * point_weight2(d, endpoints(c)[1])
            - sign(c) * point_weight2(c, endpoints(d)[0])
            for c in C for d in D
        )
        check(signed2 == 2 * delta, (C, D, signed2, delta))
        if sign(C[0]) == sign(D[0]):
            count2 = sum(containment_weight2(c, d) - containment_weight2(d, c)
                         for c in C for d in D)
            check(sign(C[0]) * count2 == 2 * delta, (C, D, count2))
        else:
            count2 = sum(contact_weight2(c, d) for c in C for d in D)
            check(count2 == 2 * abs(delta), (C, D, count2))
        pairs += 1
    carry_segments = block_checks = segment_checks = 0
    swap_controls = swap_hits = 0
    for source in range(1, 129):
        path = [source]
        for _ in range(21):
            path.append(step(path[-1]))
        for t in (1, 3, 7, 21):
            q = sum(x % 2 for x in path[:t])
            arrivals = path[1:t+1]
            for D in cycles[2:]:
                count2 = sum(contact_weight2(x, d) for x in arrivals for d in D)
                rhs2 = (2 * (t * sum(d % 2 for d in D) - len(D) * q)
                        + potential2(D, centered(arrivals[-1]))
                        - potential2(D, centered(source)))
                check(count2 == rhs2, (source, t, D, count2, rhs2))
                segment_checks += 1
            floor = min(2 * centered(x) - 1 for x in arrivals)
            for b in (2, 4, 6, 10, 14, 18, 24, 50):
                if b > floor:
                    continue
                result = (ceiling_ratio(centered(arrivals[-1]), b)
                          - ceiling_ratio(centered(source), b)
                          + sum(carry(centered(x), b) for x in arrivals))
                check(result == q, (source, t, b, result, q))
                carry_segments += 1
                if (2 ** t) * b <= floor:
                    for i in range(t + 1):
                        check(carry(centered(path[i]), b) == carry(centered(source), 2 ** i * b),
                              (source, t, b, i))
                    block_checks += 1
                # A freely supplied positive terminal amplitude checks the finite
                # algebra of the swap law; no escaping source is being asserted.
                amplitude = Fraction(6, 5) * centered(arrivals[-1])
                initial = amplitude * 2 ** t / 3 ** q
                if initial * 2 >= 3 * centered(source):
                    continue
                previous = None
                for i, x in enumerate(path[:t+1]):
                    ideal = initial * 3 ** sum(y % 2 for y in path[:i]) / 2 ** i
                    digit = ceiling_ratio(ideal, b) - ceiling_ratio(centered(x), b)
                    check(digit in (0, 1), (source, t, b, i, digit))
                    if i:
                        mechanical = (ceiling_ratio(initial, 2 ** (i-1) * b)
                                      - ceiling_ratio(initial, 2 ** i * b))
                        check(carry(centered(x), b) == mechanical + digit - previous,
                              (source, t, b, i, mechanical, digit, previous))
                        check(not (digit and previous), (source, t, b, i))
                    previous = digit
                    swap_hits += digit
                swap_controls += 1
    print(f'{pairs} ordered cycle pairs, {segment_checks} signed-segment identities, '
          f'{carry_segments} cut sums, {block_checks} complete carry words, and '
          f'{swap_controls} finite swap controls with {swap_hits} hits passed')


if __name__ == '__main__':
    main()
