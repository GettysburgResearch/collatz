"""Replay genuine rational histories and the two-place swap-cell congruences."""

from fractions import Fraction
from math import gcd
import json


def require(test, message):
    if not test:
        raise ArithmeticError(message)


def trace(value, steps):
    bits = []
    for _ in range(steps):
        bit = value.numerator % 2
        bits.append(bit)
        value = (3 * value + 1) / 2 if bit else value / 2
    return value, bits


def ordinary_trace(value, steps):
    for _ in range(steps):
        value = (3 * value + 1) // 2 if value % 2 else value // 2
    return value


def check_references():
    cases = 0
    for numerator in range(1, 23):
        for denominator in [1, 11]:
            past_start = Fraction(numerator, denominator)
            for length in range(1, 8):
                target, past = trace(past_start, length)
                other_start = past_start + Fraction(2**length, 5)
                past_anchor, past_copy = trace(other_start, length)
                require(past == past_copy, "past raw word")
                for future_length in range(1, 9):
                    future_anchor = target + Fraction(2**future_length, 7)
                    require(trace(future_anchor, future_length)[1]
                            == trace(target, future_length)[1], "future raw word")
                    p, q = target.as_integer_ratio()
                    a, b = future_anchor.as_integer_ratio()
                    c, d = past_anchor.as_integer_ratio()
                    x = d * (b * p - a * q)
                    y = b * (d * p - c * q)
                    require(x and y and x != y, "distinct phases")
                    require(x % 2**future_length == y % 3**sum(past) == 0,
                            "two true place divisibilities")
                    require(x - y == q * (b * c - a * d), "determinant")
                    cases += 1
    return cases


def check_crt():
    cases = ticks = largest_bits = 0
    for i in range(1, 29):
        for e in range(1, 24):
            binary = 4096**e
            ternary = 3**i
            period = binary * ternary
            pilot = -5153 * pow(2465 * ternary, -1, binary) % binary
            seam = period + ternary * pilot
            require(period <= seam < 2 * period, "sharp physical height")
            t = 4**i * seam // ternary
            pair = [1 + 3 * t, 2 + 3 * t]
            for name in "I" * i + "E" * e:
                if name == "I":
                    require(t % 4 == 0, "ordinary I")
                    t, length = 3 * t // 4, 2
                else:
                    require((6561 * t + 5153) % 4096 == 0, "ordinary E")
                    t, length = (6561 * t + 5153) // 4096, 12
                pair = [ordinary_trace(v, length) for v in pair]
                require(sorted(pair) == [1 + 3 * t, 2 + 3 * t], "two native arms")
                ticks += 2 * length
            largest_bits = max(largest_bits, seam.bit_length())
            cases += 1
    return {"pairs": cases, "raw_arm_ticks": ticks, "largest_seam_bits": largest_bits}


def check_fixed_source_limit():
    for r in range(1, 129):
        length = 2 * r
        lift = 1 if r % 2 else 3
        source = 1 + (lift << length)
        endpoints = []
        for root, start in ((1, source), (2, source + 1)):
            native, native_word = trace(Fraction(root), length)
            reached, lifted_word = trace(Fraction(start), length)
            require(native == root and native_word == lifted_word, "ordinary native prefix")
            require(sum(lifted_word) == r and reached == root + 3**r * lift, "prefix endpoint")
            terminal, suffix = trace(reached, 3)
            require(sum(suffix) == 1, "absorbed physical count")
            endpoints.append(terminal)
        require(endpoints[0] == endpoints[1], "three-tick lifted merger")
    require(ordinary_trace(1, 1) == 2 and ordinary_trace(2, 1) == 1, "fixed pair swaps")
    return {"lifted_pairs": 128, "longest_native_prefix": 256, "extra_steps": 3}


def log_guard(s, base):
    exponent = 0
    while base**(2 * (exponent + 1)) <= s**3:
        exponent += 1
    return exponent


def check_ensemble():
    a, b = 2242, 1369
    s = 2 * a + 12 * b
    e, i = log_guard(s, 4096), log_guard(s, 3)
    n = a + b - e - i
    m = b - e
    base = ["E" if (j + 1) * m // n > j * m // n else "I" for j in range(n)]
    swappable = [j for j in range(n - 1) if base[j:j+2] == ["E", "I"]]
    output = []
    for mode in range(3):
        middle = base.copy()
        for ordinal, j in enumerate(swappable):
            if mode == 1 or (mode == 2 and ordinal % 3 == 0):
                middle[j:j+2] = ["I", "E"]
        count = 0
        for j, symbol in enumerate(middle, 1):
            count += symbol == "E"
            require(abs(count * n - j * m) <= 2 * n, "middle discrepancy")
        cells = "E" * e + "".join(middle) + "I" * i
        raw = odd = carry = 0
        for symbol in cells:
            if symbol == "I":
                carry *= 3
                raw += 2
                odd += 1
            else:
                carry = 6561 * carry + (5153 << raw)
                raw += 12
                odd += 8
        gap = 2**raw - 3**odd
        require(raw == s and gap > 0, "row clocks and sign")
        common = gcd(carry, gap)
        p, q = carry // common, gap // common
        require(gcd(q, 6) == 1 and gcd(3 * p + q, q) == 1, "native denominator")
        current = smallest = largest = p
        for symbol in cells:
            if symbol == "I":
                top, bottom = 3 * current, 4
            else:
                top, bottom = 6561 * current + 5153 * q, 4096
            current, rem = divmod(top, bottom)
            require(rem == 0 and current > 0, "common denominator at boundary")
            smallest, largest = min(smallest, current), max(largest, current)
        require(current == p and p % (3**i) == 0, "true closed lap and past precision")
        require((2465 * p + 5153 * q) % (4096**e) == 0, "future precision")
        output.append({"order": mode, "denominator_bits": q.bit_length(),
                       "seam_floor": p // q, "least_boundary_floor": smallest // q,
                       "largest_boundary_floor": largest // q})
    return {"half_ticks": s, "outer_e": e, "outer_i": i,
            "independent_middle_pairs": len(swappable), "rows": output}


if __name__ == "__main__":
    print(json.dumps({"reference_cases": check_references(), "positive_crt": check_crt(),
                      "finite_row": check_ensemble(), "fixed_source_limit": check_fixed_source_limit()}, indent=2))
