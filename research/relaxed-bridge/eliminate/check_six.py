"""Finite offset checks for Six.md. Run with standard Python 3."""

from fractions import Fraction
from itertools import product


def trace(x, steps, edit=0):
    count = 0
    for t in range(1, steps + 1):
        if t == edit:
            x = 9 * x + 4
            count += 2
        if x % 2:
            x = 3 * x + 1
            count += 1
        x //= 2
    return count, x


def offsets():
    for bits in product((0, 1), repeat=5):
        d = 0
        for i, bit in enumerate(bits):
            if bit:
                d = 3 * d + 2**i
        yield sum(bits), d


def weight(x):
    return {2: Fraction(9, 2), 4: 18, 7: 50}.get(x, x * x)


def check(c, late, residues):
    maximum = Fraction(0)
    fixed = set()
    nonnegative = []
    cases = 0
    for z in residues:
        q, y = trace(z - c, 5, late)
        constant = 32 * y - 3**q * z
        assert constant >= -2219
        for j, d in offsets():
            h, remainder = divmod(constant - d, 3**j)
            if remainder:
                continue
            cases += 1
            r = q - j
            if h <= -2:
                maximum = max(maximum, Fraction(weight(-h), 1) / Fraction(8)**r)
            elif h == -1:
                fixed.add(r)
            else:
                nonnegative.append(h)
    bound = {1: 9, 5: 81, 7: 288, 10: 151}[c]
    assert maximum <= bound
    assert all(c == 1 and r >= 0 for r in fixed)
    assert all(c == 1 and h <= 343 for h in nonnegative)
    print(c, late, cases, maximum, sorted(fixed), max(nonnegative, default=None))


def main():
    # Verify both synchronization identities on a cylinder, including slopes.
    assert trace(16, 5) == trace(20, 5) == (1, 2)
    assert trace(52, 6) == (2, 8)
    assert trace(170, 6) == (1, 8)
    for modulus in (32, 64):
        assert {pow(3, j, modulus) for j in range(modulus // 4)} == {
            j for j in range(modulus) if j % 8 in (1, 3)
        }
    print("c late cases max_W_over_8^r r_at_minus_1 max_nonnegative")
    for late in range(6):
        check(1, late, range(3, 32, 8))
    for c in (5, 7, 10):
        check(c, 0, [z for z in range(32) if z % 8 in (1, 3)])
    assert 343 * 3**5 * 2**180 * 10000 < 3**180


if __name__ == "__main__":
    main()
