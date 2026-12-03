"""Replay the signed inverse cycles, ordinary paths, size tests, and exponent lifts."""

from fractions import Fraction


def require(test, reason):
    if not test:
        raise ValueError(reason)


def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def inverse_word(n, exponents):
    for e in exponents:
        numerator = (1 << e) * n - 1
        require(numerator % 3 == 0, "illegal inverse branch")
        n = numerator // 3
    return n


def order_lift(target, bits):
    """Solve 3^x = target mod 2^bits for its representative mod 2^(bits-2)."""
    require(bits >= 3 and target % 8 in (1, 3), "outside the powers of 3")
    x = 0 if target % 8 == 1 else 1
    for b in range(3, bits):
        modulus = 1 << (b + 1)
        if pow(3, x, modulus) != target % modulus:
            x += 1 << (b - 2)
        require(pow(3, x, modulus) == target % modulus, "bad group lift")
    return x


def run():
    controls = {
        -5: (2, 1),
        -7: (1, 2),
        -17: (4, 1, 1, 2, 1, 1, 1),
    }
    physical = 0
    for center, block in controls.items():
        require(inverse_word(center, block) == center, "signed cycle mismatch")
        numerator, denominator = 2 ** sum(block), 3 ** len(block)
        require(numerator < denominator, "missing contraction")
        for d in range(1, 31):
            for high in (2, 12, 32):
                root = center + denominator**d * high
                lower = center + numerator**d * high
                if lower <= 0:
                    continue
                require(inverse_word(root, block * d) == lower, "affine map mismatch")
                state = lower
                for _ in range(d * sum(block)):
                    state = shortcut(state)
                require(state == root, "ordinary positive path mismatch")
                physical += 1

    require(4 * 8**12 < 9**12, "minus-seven threshold")
    require(3 * 2048**7 < 2 * 2187**7, "least-multiple threshold")
    for j in range(1, 8):
        for r, c, center in ((0, 1, -7), (2, 1, -5), (4, 7, -17)):
            k = r + c * 3**j
            x = 2**k - 1
            root = 4 * x + 1 if center == -7 else x
            block = controls[center]
            require((root - center) % 3**(j + 1) == 0, "missing ternary digits")
            require((root - center) % 3**(j + 2) != 0, "extra ternary digit")
            d = (j + 1) // len(block)
            lower = inverse_word(root, block * d)
            ratio = Fraction(2**sum(block), 3**len(block))
            require(lower == center + ratio**d * (root - center), "tower mismatch")
            if center == -7:
                require(shortcut(shortcut(shortcut(root))) == shortcut(x), "sibling mismatch")
    delayed = 0
    for bits in range(5, 101):
        k0 = order_lift(-5, bits)
        period = 1 << (bits - 2)
        for r, c in ((0, 1), (2, 1), (4, 7)):
            j0 = order_lift((k0 - r) * pow(c, -1, period), bits - 2)
            k_residue = (r + c * pow(3, j0, period)) % period
            require(pow(3, k_residue, 1 << bits) == (-5) % (1 << bits),
                    "missing prescribed signed delay")
            delayed += 1
    print(f"{physical} ordinary paths; 21 literal Mersenne lifts; "
          f"{delayed} prescribed binary obstructions on the three towers.")


if __name__ == "__main__":
    run()
