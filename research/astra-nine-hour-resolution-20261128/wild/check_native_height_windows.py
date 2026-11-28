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


if __name__ == "__main__":
    print(f"{check_rounding()} finite native windows, "
          f"{check_transports()} compatible prefix transports")
