"""Replay the ordinary rounding and finite source transports with exact arithmetic."""

from fractions import Fraction


def odd_core(n):
    return n // (n & -n)


def odd_step(n):
    return odd_core(3 * n + 1)


def inflate_three(n):
    return 3 * n + (n & -n)


def word_intercept(source, bits):
    offset = 0
    odds = 0
    value = source
    for i in range(bits):
        if value % 2:
            offset = 3 * offset + (1 << i)
            odds += 1
            value = (3 * value + 1) // 2
        else:
            value //= 2
    return offset, odds


def check_transports():
    count = 0
    for value in range(1, 65):
        assert inflate_three(2 * value) == 2 * inflate_three(value)
        assert odd_core(inflate_three(value)) == odd_step(odd_core(value))
        odd = odd_core(value)
        exponent = (value & -value).bit_length() - 1
        for bits in range(1, 6):
            for residue in range(1, 1 << bits, 2):
                offset, odds = word_intercept(residue, bits)
                modulus = 3 ** (odds + 1)
                endpoint = odd
                for _ in range((exponent + 1) // 2):
                    endpoint = 4 * endpoint + 1
                seen = set()
                for _ in range(modulus):
                    seen.add(endpoint % modulus)
                    numerator = (1 << bits) * endpoint - offset
                    if numerator % 3**odds == 0:
                        source = numerator // 3**odds
                        assert source > 0 and source % (1 << bits) == residue
                        node = source
                        for _ in range(odds):
                            node = odd_step(node)
                        assert node == endpoint and odd_step(node) == odd_step(odd)
                        count += 1
                    endpoint = 4 * endpoint + 1
                assert len(seen) == modulus
    return count


def check_rounding():
    count = 0
    for start in range(1, 128):
        for denominator in (1, 3, 11, 19):
            height = Fraction(3 * start + 21, denominator)
            if height < 1:
                continue
            bound = 1
            while (1 << bound) < 1 + height:
                bound += 1
            node = start
            for _ in range(2 * bound + 1):
                if abs(height - round(height)) >= Fraction(1, 4):
                    break
                if node % 2:
                    node = 3 * node + 1
                    height *= 3
                else:
                    node //= 2
                    height /= 2
            else:
                raise AssertionError((start, denominator))
            count += 1
    return count


def binary_exponent(rational):
    exponent = rational.numerator.bit_length() - rational.denominator.bit_length()
    if rational < Fraction(2) ** exponent:
        exponent -= 1
    return exponent


def check_defect_clocks():
    count = 0
    for start in range(1, 256, 2):
        source = start
        path = []
        for _ in range(12):
            target = odd_step(source)
            gap = ((3 * source + 1) // target).bit_length() - 1
            path.append((source, target, gap))
            source = target
        for terminal in (Fraction(17, 16), Fraction(19, 3), Fraction(1 << 30)):
            defect = terminal
            for source, target, gap in reversed(path):
                previous = ((1 << gap) * defect + 1) / 3
                before, after = binary_exponent(previous), binary_exponent(defect)
                clock = gap + after - before
                assert previous > 1 and clock in (1, 2)
                for offset in (0, 7):
                    x = Fraction(source, 1 << (before + offset))
                    y = Fraction(target, 1 << (after + offset))
                    assert (1 << clock) * y == 3 * x + Fraction(1, 1 << (before + offset))
                count += 1
                defect = previous
    return count


def check_signed_shadows():
    count = 0
    for start in range(1, 130, 2):
        odds = [start]
        gains = []
        for _ in range(10):
            source = odds[-1]
            target = odd_step(source)
            gains.append(Fraction(3 * target, 3 * source + 1))
            odds.append(target)
        for end, target in enumerate(odds[1:], 1):
            multiplier = Fraction(1)
            intercept = Fraction(0)
            for k in range(1, end + 1):
                multiplier *= gains[end - k]
                intercept += multiplier / 3
                residue = (target - 1) % (3 ** k) + 1
                source = (residue - intercept) / multiplier
                assert source.denominator == 1 and source >= 1
                assert target == multiplier * odds[end - k] + intercept
                count += 1
        for bits in range(1, 13):
            endpoint = start
            signed = start - ((start + (1 << bits) - 1) >> bits << bits)
            signed_start = signed
            odds_seen = 0
            for _ in range(bits):
                assert (endpoint - signed) % 2 == 0
                letter = endpoint % 2
                endpoint = (3 ** letter * endpoint + letter) // 2
                signed = (3 ** letter * signed + letter) // 2
                odds_seen += letter
            assert signed <= 0
            assert endpoint - signed == Fraction(3 ** odds_seen, 1 << bits) * (start - signed_start)
            count += 1
    return count


if __name__ == "__main__":
    print(f"{check_rounding()} finite native windows, "
          f"{check_transports()} compatible prefix transports, "
          f"{check_defect_clocks()} exact defect clocks, "
          f"{check_signed_shadows()} signed and positive shadows")
