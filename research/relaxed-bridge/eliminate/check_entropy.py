"""Deterministic finite checks of the short-word lattice in Entropy.md."""

from math import gcd, log2
from random import Random

from check_postfix import history, require, trailing


def nearest(j, m):
    mod = 1 << (2 * m)
    best = None
    for q in range(1, (1 << m) + 1):
        p = (q * pow(3, j, mod) + mod // 2) % mod - mod // 2
        row = max(abs(p), q), p, q
        if best is None or row < best:
            best = row
    return best


def start(b, j, rng):
    # Build the unique start in the octave with a shuffled parity word.
    bits = [1] * j + [0] * (b - j)
    rng.shuffle(bits)
    shift = 0
    for i, bit in enumerate(bits):
        if bit:
            shift = 3 * shift + (1 << i)
    return (1 << b) + (-shift * pow(3, -j, 1 << b)) % (1 << b)


def recut(x, b, length, y, j):
    width = b - length
    w, low = divmod(x, 1 << width)
    z = history(low, width)[1]
    suffix = history(x, width)[1]
    _, _, q, shift = history(suffix, length)
    fixed = 3**q * z
    require((y << length) == fixed + 3**j * w + shift, "suffix")
    return fixed, w, shift


def check():
    rng = Random(901)
    cases = overlap = reduced = 0
    for m in range(1, 11):
        seen = set()
        for b in range(12 * m + 1, 12 * m + 101):
            for j in range((9 * b + 19) // 20, 11 * b // 20 + 1):
                if j in seen:
                    continue
                seen.add(j)
                height, p, q = nearest(j, m)
                require(0 < height <= 1 << m and p and q, "shortest")
                g = gcd(p, q)
                t = trailing(g)
                num, den = p // g, q // g
                delta = den * 3**j - num
                precision = trailing(delta)
                h = min(m, precision - m)
                require(2 * m - t <= precision < b, "precision")
                require(h + t >= m, "norm cancellation")
                x = start(b, j, rng)
                bits, y, odds, _ = history(x, b)
                require(odds == j, "word count")
                mod = 1 << m
                c = y % mod
                fixed, w, d = recut(x, b, m, y, j)
                require((p * w + q * d - q * ((c << m) - fixed))
                        % (mod * mod) == 0, "last list")
                fixed, w, d = recut(x, b, precision, y, j)
                value, rem = divmod(den * fixed + num * w + den * d, 1 << precision)
                require(not rem and
                        ((delta >> precision) * w + value - den * c) % mod == 0,
                        "first list")
                require(b - precision + h <= b - m, "disjoint")
                # A residue w mod 2^h fixes exactly the required earlier bits.
                u = x % (1 << (b - precision))
                test = u + ((w % (1 << h)) << (b - precision))
                stop = b - precision + h
                require(history(test, stop)[0] == bits[:stop], "coding")
                cases += 1
                overlap += h < m
                reduced += g > 1
    require(overlap > 0 and reduced > 0, "nontrivial tests")
    print(f"lattice cases {cases}, shortened earlier group {overlap}, gcd>1 {reduced}")
    for b in (10, 12, 14, 16):
        m = b // 2
        counts = [0] * (1 << m)
        for x in range(1 << b, 2 << b):
            _, y, j, _ = history(x, b)
            if j == b // 2:
                counts[y % (1 << m)] += 1
        total = sum(counts)
        entropy = sum(n / total * log2(total / n) for n in counts if n)
        print(f"b={b}, j=m={m}, entropy={entropy:.5f} bits")


if __name__ == "__main__":
    check()
