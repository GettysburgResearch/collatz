"""Finite checks for SPECTRUM.md. No limiting or asymptotic inference."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def slope_table(limit):
    # The floor of q times log2(3) plus q*1e-10, by certified brackets.
    assert (1 << 1584962) < 3**1000000 < (1 << 1584963)
    out = []
    for q in range(limit + 1):
        lo = q * 15849620001 // 10**10
        hi = q * 15849630001 // 10**10
        assert lo == hi
        out.append(lo)
    return out


def arrivals(floor, moving=False):
    cuts = Counter()
    largest_duration = 0
    for x in range(1, 8192):
        states, counts = [x], [0]
        while states[-1] != 1:
            assert len(states) <= 512
            counts.append(counts[-1] + states[-1] % 2)
            states.append(step(states[-1]))
        assert len(set(states)) == len(states)
        if moving:
            # Include paths with a nonempty ascending remainder.
            end = (13 * x + 1) % len(states)
            states = states[:end + 1]
            counts = counts[:end + 1]
        # Minimize sigma * Q_i - i. Irrationality means no ties in scores.
        d = 0
        for i in range(1, len(states)):
            if floor[counts[i] - counts[d]] < i - d:
                d = i
        assert all(floor[counts[d] - counts[j]] < d - j for j in range(d))
        assert all(floor[counts[i] - counts[d]] >= i - d
                   for i in range(d + 1, len(states)))
        z = states[d]
        cuts[z] += 1
        largest_duration = max(largest_duration, d)
        odd = [j for j in range(d) if states[j] % 2]
        a = odd[0] if odd else d
        out = [d - j for j in reversed(odd)]
        assert all(s > floor[i] for i, s in enumerate(out, 1))
        assert (out[-1] if out else 0) == d - a
        # The cut transport recovers x exactly.
        ell = d - a
        numer = sum(3**i * 2**(ell - s) for i, s in enumerate(out))
        assert 2**ell * z == 3**len(odd) * (x >> a) + numer
    assert not moving or len(cuts) > 100
    print("moving target:" if moving else "to 1:", sum(cuts.values()), "starts,", len(cuts),
          "cut states,", "largest cut duration", largest_duration)


def gap_rows(floor):
    # Enumerate every composition at a given total <= 13. Compare the
    # ternary offset test with direct inverse paths, including initial leaves.
    checks = accepted = 0
    for s in range(1, 14):
        by_clock = Counter()
        for interior in product((0, 1), repeat=s - 1):
            ends = [i for i, bit in enumerate(interior, 1) if bit] + [s]
            q = len(ends)
            by_clock[q] += 1
            if any(v <= floor[i] for i, v in enumerate(ends, 1)):
                continue
            gaps = [b - a for a, b in zip([0] + ends, ends)]
            numer = sum(3**i * 2**(s - v) for i, v in enumerate(ends))
            for z in range(1, 32):
                checks += 1
                u = z
                for gap in gaps:
                    u, rem = divmod(2**gap * u - 1, 3)
                    if rem:
                        break
                legal = (2**s * z - numer) % 3**q == 0
                assert legal == (rem == 0)
                if not legal:
                    continue
                accepted += 1
                assert 2**s * z == numer + 3**q * u
                assert u > 0 and u % 2
                weight = Fraction(3**q, 2**s)
                assert weight * Fraction(2**s, 3**q) == 1
                v = u
                for _ in range(s):
                    v = step(v)
                assert v == z
        assert all(by_clock[q] == comb(s - 1, q - 1) for q in range(1, s + 1))
    print("inverse words and targets:", checks, "tested,", accepted, "legal")


def frequency_blocks():
    # Exact integration on an atomic law on the fourth roots of unity.
    frequencies = [-108, -54, -7, -4, -2, 1, 2, 8, 9, 10, 17, 497, 1053]
    signs = [(-1)**i for i in range(len(frequencies))]
    for width in range(3, 17):
        for address in range(4):
            blocks = Counter()
            for k, a in zip(frequencies, signs):
                blocks[k // width] += a * (1j)**((k * address) % 4)
            total = sum(blocks.values())
            near = sum(v * w.conjugate() for i, v in blocks.items()
                       for j, w in blocks.items() if abs(i - j) <= 1)
            far = sum(a * b * (1j)**(((k - l) * address) % 4)
                      for k, a in zip(frequencies, signs)
                      for l, b in zip(frequencies, signs)
                      if abs(k // width - l // width) > 1)
            assert near + far == total * total.conjugate()
            assert abs(near.real) <= 3 * sum((v * v.conjugate()).real
                                            for v in blocks.values())


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use python3 -B without -O")
    table = slope_table(512)
    arrivals(table)
    arrivals(table, moving=True)
    gap_rows(table)
    frequency_blocks()
