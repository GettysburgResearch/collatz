"""Replay the signed simple product and the repeating-companion shadow."""

from math import comb


def affine_data(bits):
    power = 1
    offset = 0
    for date, bit in enumerate(bits):
        if bit:
            power *= 3
            offset = 3 * offset + 2**date
    return power, offset


def iterate(n, b):
    return (3 * n + b) // 2 if n % 2 else n // 2


def check(n, a, b, length):
    x, u = n, a
    seen_x = set()
    seen_u = {}
    xs, us = [], []
    repeat = None
    for date in range(length + 1):
        if x in seen_x:
            return False, False
        seen_x.add(x)
        if repeat is None and u in seen_u:
            repeat = seen_u[u], date
        seen_u[u] = date
        xs.append(x)
        us.append(u)
        if date < length:
            assert (x - u) % 2 == 1
            x, u = iterate(x, 1), iterate(u, b)

    cutoff = length
    if repeat is not None:
        start, cutoff = repeat
        period = cutoff - start
        bits = [value % 2 for value in xs[start:cutoff]]
        power, offset = affine_data(bits)
        numerator = (2**period - power) * xs[start] - offset
        assert numerator and numerator % 2 ** (length - start) == 0
        assert 2**length <= (n + 1) * 3**cutoff
    if a:
        d = max(0, cutoff - 2)
        assert all(us[:d+1]) and len(set(us[:d+1])) == d + 1
        assert (xs[d] * abs(us[d]) * 6**d * 5
                <= 6 * n * abs(a) * 5**d * comb(4 * b, b)**2)
    else:
        assert (n + 1) % 2**length == 0
    return True, repeat is not None


def main():
    tested = repeats = 0
    for b in range(1, 30, 2):
        for a in range(-20, 21):
            bits = []
            u = a
            for length in range(1, 19):
                bits.append(1 - u % 2)
                u = iterate(u, b)
                power, offset = affine_data(bits)
                modulus = 2**length
                residue = -offset * pow(power, -1, modulus) % modulus
                # The extra full period keeps the positive source ordinary
                # and distinct from most very small periodic shadows.
                ok, repeated = check(residue + modulus, a, b, length)
                tested += ok
                repeats += repeated
    print(f"{tested} simple positive prefixes, {repeats} with companion repeats")


if __name__ == "__main__":
    main()
