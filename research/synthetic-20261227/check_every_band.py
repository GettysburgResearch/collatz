"""Finite integer checks for EveryBand.md. No asymptotic bound is tested."""

from math import log2


def changes(value):
    """Signed expansion with each change contributing a single power of 2."""
    return {
        k: ((value >> (k - 1)) & 1 if k else 0) - ((value >> k) & 1)
        for k in range(value.bit_length() + 1)
        if ((value >> (k - 1)) & 1 if k else 0) != ((value >> k) & 1)
    }


def check_changes():
    checks = 0
    for x in range(1, 1 << 14):
        expansion = changes(x)
        assert x == sum(sign << k for k, sign in expansion.items())
        for k in expansion:
            if k:
                modulus = 1 << (k + 1)
                # The circle test uses exactly the top two bits at this cut.
                assert modulus <= 4 * (x % modulus) <= 3 * modulus
                checks += 1
    return checks


def check_nearby_copies():
    checks = 0
    for x in range(2, 2048):
        y = x
        odd = 0
        constant = 0
        for gap in range(1, 24):
            e = y % 2
            y = (3**e * y + e) // 2
            constant = 3**e * constant + (e << (gap - 1))
            odd += e
            assert (y << gap) == 3**odd * x + constant
            for length in (1, 2, 3, 4, 5, 6):
                if (x - y) % (1 << length):
                    continue
                z = ((1 << gap) - 3**odd) * x - constant
                assert z % (1 << (length + gap)) == 0
                checks += 1
    return checks


if __name__ == "__main__":
    print("binary change checks", check_changes())
    print("nearby parity checks", check_nearby_copies())
    print("r old_percent new_percent")
    d = 1 - 1 / log2(3)
    for k in (2, 3, 4, 5, 6, 10):
        earlier = max(0, 1 - d * (k - 1) / 2)
        new = 1 - d * (1 - 1 / k)
        print(f"1/{k} {100*earlier:.2f} {100*new:.2f}")
