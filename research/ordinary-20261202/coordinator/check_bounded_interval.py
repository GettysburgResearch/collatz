"""Exact exclusion for the bounded PR205 alternative. Python 3, standard library."""
from fractions import Fraction


BLOCK = 4096
MAX_HEIGHT_EXPONENT = 65536


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def ceil_div(numerator, denominator):
    return -(-numerator // denominator)


def log_bracket(bits):
    """Enclose log_2(3) by ratios of outward-rounded atanh series."""

    def atanh_reciprocal(base):
        term = (1 << bits) // base
        total = index = 0
        while term:
            total += term // (2 * index + 1)
            term //= base * base
            index += 1
        return total, total + index + 2

    numerator_low, numerator_high = atanh_reciprocal(2)
    denominator_low, denominator_high = atanh_reciprocal(3)
    return ((numerator_low, denominator_high), (numerator_high, denominator_low))


def verify_partial_quotients(limit):
    (a, b), (c, d) = log_bracket(limit + 160)
    previous, current = 1, 0
    largest = steps = 0
    while current <= (1 << (limit // 2)):
        left, r = divmod(a, b)
        right, s = divmod(c, d)
        require(left == right, "continued fraction enclosure exhausted")
        a, b = b, r
        c, d = d, s
        largest = max(largest, left)
        previous, current = current, left * current + previous
        steps += 1
    require(largest < 32768, "partial quotient threshold")
    return steps, largest


def smallest_denominator(a, b, c, d):
    """Simplest positive rational in the closed interval [a/b,c/d]."""
    quotients = []
    while True:
        integer, remainder = divmod(a, b)
        if not remainder:
            p, q = integer, 1
            break
        if c >= (integer + 1) * d:
            p, q = integer + 1, 1
            break
        quotients.append(integer)
        a, b, c, d = d, c - integer * d, b, remainder
    for integer in reversed(quotients):
        p, q = integer * p + q, p
    return q


def strip_prefix_counts():
    """PR200 forward strip recurrence, retaining all prefix lengths."""
    bins = 128
    last = bins * 16003 // 3000
    counts = [1]
    rows = [{0: 1} for _ in range(bins, last + 1)]
    power = 1
    for j in range(1, BLOCK + 1):
        power *= 3
        index = power.bit_length() - 1
        ranges = {}
        for grade in range(max(j, index - 4), min(2 * j, index + 4) + 1):
            den = 1 << grade
            left = ceil_div(bins * 100000 * den, 100001 * power) - 1
            right = 16003 * bins * den // (3000 * power)
            ranges[grade] = (left, right)
        for pos, row in enumerate(rows):
            bin_id = bins + pos
            out = {}
            for grade, count in row.items():
                for next_grade in (grade + 1, grade + 2):
                    allowed = ranges.get(next_grade)
                    if allowed and allowed[0] <= bin_id <= allowed[1]:
                        out[next_grade] = out.get(next_grade, 0) + count
            rows[pos] = out
        counts.append(sum(sum(row.values()) for row in rows))
    require(counts[-1].bit_length() <= 3106, "full strip block")
    for j in range(1, BLOCK):
        bit_bound = min(j, counts[j].bit_length())
        require(BLOCK * bit_bound <= 10 * BLOCK + 3106 * j, "residual strip block")
    require(2 ** (3106 * 1000) < 3 ** (479 * BLOCK), "strip exponent")
    return counts


def reverse_count(upper, steps):
    """Count terminal odd integers with admissible pasts in thin height bins."""
    width = 2 * 3 ** steps
    # A final extra bin safely covers the +7 in the upper strip endpoint.
    bins = ceil_div(13 * upper, 3 * width) + 1
    power = 1
    tables = []
    for j in range(steps + 1):
        allowed = []
        pivot = power.bit_length()
        for grade in range(max(j, pivot - 4), min(2 * j, pivot + 3) + 1):
            den = 1 << grade
            left = ceil_div(upper * power - (upper + width) * den, width * den)
            right = (533335 * upper * power - 100000 * upper * den) // (100000 * width * den)
            right_two = (400001 * upper * power - 100000 * upper * den) // (100000 * width * den)
            allowed.append((grade, left, right, right_two))
        tables.append(allowed)
        power *= 3
    require(steps < 4096 and upper <= (1 << 1201), "small-interval proof assumptions")
    answer = 0
    for i in range(bins):
        states = {0: 1}
        for row in tables[:-1]:
            next_states = {}
            for grade, left, right, right_two in row:
                if left <= i <= right and grade in states:
                    count = states[grade]
                    next_states[grade + 1] = next_states.get(grade + 1, 0) + count
                    if i <= right_two:
                        next_states[grade + 2] = next_states.get(grade + 2, 0) + count
            states = next_states
        answer += sum(states.get(grade, 0) for grade, left, right, _ in tables[-1] if left <= i <= right)
    return answer


def log3_ceiling(value):
    steps, power = 0, 1
    while power < value:
        steps += 1
        power *= 3
    return steps


def small_intervals(prefixes):
    (a, b), (c, d) = log_bracket(4096)
    stats = [0, 0, 0]

    def needed_period(low, high):
        return smallest_denominator(12 * high * a + b, 12 * high * b,
                                    2 * low * c + d, 2 * low * d)

    def reverse_excludes(low, high):
        required = needed_period(low, high)
        top = log3_ceiling(high)
        return any(reverse_count(high, top + delta) < required for delta in (-2, -1, -3, 0, -4, -5, 1))

    for exponent in range(199, 1152):
        low = 1 << exponent
        high = 2 * low
        steps = log3_ceiling(6 * high)
        require(steps < BLOCK, "prefix count range")
        if min(1 << steps, prefixes[steps]) < needed_period(low, high):
            stats[0] += 1
        elif reverse_excludes(low, high):
            stats[1] += 1
        else:
            width = low // 8
            for i in range(8):
                require(reverse_excludes(low + i * width, low + (i + 1) * width),
                        f"clock still possible at octave {exponent}, eighth {i}")
            stats[2] += 1
    return stats


if __name__ == "__main__":
    # Basic endpoint and inversion checks for the finite rational algorithm.
    for denominator in range(1, 12):
        for numerator in range(denominator, 2 * denominator):
            lo = Fraction(numerator, denominator)
            hi = lo + Fraction(1, 37)
            computed = smallest_denominator(lo.numerator, lo.denominator, hi.numerator, hi.denominator)
            brute = next(q for q in range(1, denominator + 1) if ceil_div(lo.numerator*q, lo.denominator)*hi.denominator <= hi.numerator*q)
            require(computed == brute, "smallest-denominator replay")
    prefix_counts = strip_prefix_counts()
    print("Full block bit length", prefix_counts[-1].bit_length(), flush=True)
    print("Octaves excluded by coarse, reverse, subdivided bounds", small_intervals(prefix_counts), flush=True)
    print("Continued fraction length and largest partial quotient", verify_partial_quotients(MAX_HEIGHT_EXPONENT), flush=True)
