"""Finite checks for UNRESTRICTED.md, with d = 3/20 and a fixed sample seed."""

import cmath
import math
import random


def advance(x, length):
    q = 0
    for _ in range(length):
        if x & 1:
            q += 1
            x = (3 * x + 1) >> 1
        else:
            x >>= 1
    return q, x


def parameters(n):
    # n a multiple of 80. Use integer logs to compute every floor exactly.
    assert n % 80 == 0
    h = n // 2
    g = h // 2
    dn = 3 * n // 20
    p = 3 ** g
    k = (dn - h + p.bit_length() - 1) // 2
    a = (p << dn) >> (h + k)
    assert a > 0 and k > 0
    numerator = a << (h + k)
    # M=2j+1 nearest to numerator/p. Choose smaller M on a tie.
    modulus = 2 * ((numerator - 1) // (2 * p)) + 1
    assert abs(p * modulus - numerator) <= p
    assert modulus % 2
    return h, g, k, p, modulus, a


def check_deconvolution(m, n):
    # The inverse factor for each Fourier component of the score in §4.
    for s in (0.0, 1.0, 4.0, 6.0):
        divisor = math.cos(s / (2 * math.sqrt(n))) ** m
        for diff in (0, 1, 13, -35):
            exact_target = math.cos(s * diff / math.sqrt(n))
            result = math.fsum(
                (math.comb(m, i) / (1 << m))
                * math.cos(s * (diff + i - m / 2) / math.sqrt(n))
                for i in range(m + 1)
            ) / divisor
            assert abs(result - exact_target) < 1e-11


def check(n=1280, samples=2048):
    h, g, k, p, modulus, a = parameters(n)
    residual = p * modulus - (a << (h + k))
    check_deconvolution(n - h - k, n)
    rng = random.Random(381977)
    b = modulus // 3 + 1
    print(f"n={n} h={h} k={k} M_bits={modulus.bit_length()}")
    for prescribed in (True, False):
        replaced = 0
        ties = 0
        for _ in range(samples):
            actual_b = b if prescribed else rng.randint(1, modulus)
            z = rng.getrandbits(n)
            v = actual_b + modulus * z
            r, yh = advance(v, h)
            c, yhk = advance(yh, k)
            w, yn = advance(yhk, n - h - k)
            q = r + c + w
            z_prime = (yn << n) // (modulus * 3 ** q)
            assert z_prime >= z
            x = p * (b + modulus * z) >> h
            x_prime = p * (b + modulus * z_prime) >> h
            assert x == p * (v + b - actual_b) >> h
            if prescribed:
                # The integer displacement bound of §2.
                high, low = (yh, x) if r >= g else (x, yh)
                ratio = 3 ** abs(r - g)
                offset = (yh << h) - (3 ** r) * v
                assert offset >= 0
                assert (abs(high - ratio * low) << h) <= ratio * ((1 << h) + offset)
            forecast = g + advance(x, k)[0]
            observed = g + advance(x_prime, k)[0]
            fraction = p * (b + modulus * z) % (1 << h)
            carry = (fraction + residual * (z_prime - z)) >> h
            assert x_prime - x == ((a * (z_prime - z)) << k) + carry
            if carry == 0:
                assert forecast == observed
            replaced += observed != forecast
            ties += forecast == r + c
        law = "fixed" if prescribed else "mixed"
        print(f"{law}: sample={samples} P'!=P={replaced} D=0={ties}")


def check_path(periods=10, subdivision=2500, width=2):
    length = subdivision * width
    assert length % 2 == 0
    t = periods * length
    c = 3 ** (length // 2)
    modulus = 2 ** length - c
    target = sum(
        c ** i << (t - i * length) for i in range(1, periods + 1)
    )
    assert target % 2
    assert modulus * target == (c << t) - c ** (periods + 1)
    assert c ** (periods + 1) < modulus * 3 ** (t // 2)
    bits = "0000" + "01" * (length // 2 - 4) + "1111"
    current = 0
    bad = 0
    for u in range(0, t, length):
        start = current
        for v, bit in enumerate(bits, 1):
            branch = current * (3 if bit == "1" else 1)
            current = branch
            if v == 1:
                current = start - (1 << u) if u else 1
            if v == 2:
                current = start + (1 << u)
            bound = 1 << (u + v - 1)
            assert -bound < current <= bound
            assert (current - branch) % bound == 0
            if v % width == 0:
                bad_here = abs(current) << (10 * width) > 2 * bound
                bad_here |= (current % 3 ** width) != 0
                if v >= 51 * width:
                    assert not bad_here
                bad += bad_here
        assert current == c * (start + (1 << u))
    assert current == target and bad <= 50 * periods
    print(f"geometric path: time={t} bad={bad}/{periods * subdivision}")


def check_odd_shell(t=8):
    size = 1 << t
    z = cmath.exp(1j / math.sqrt(t))
    q = [advance(x, t)[0] for x in range(size)]
    for values in ([z ** j for j in q], [2 <= j <= 5 for j in q]):
        energy = math.fsum(
            abs(sum(value * cmath.exp(-2j * math.pi * k * x / size)
                    for x, value in enumerate(values)) / size) ** 2
            for k in range(1, size, 2)
        )
        shifted = math.fsum(
            abs(values[x ^ (size // 2)] - value) ** 2
            for x, value in enumerate(values)
        ) / (4 * size)
        assert abs(energy - shifted) < 1e-12
        if values[0] == 1:
            assert abs(energy - abs(1 - z) ** 2 / 4) < 1e-12


if __name__ == "__main__":
    check()
    check_path()
    check_odd_shell()
