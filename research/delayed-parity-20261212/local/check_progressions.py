"""Mixed odd-modulus checks for PROGRESSIONS.md."""

from collections import Counter
from itertools import product
from math import gcd


def check(condition):
    if not condition:
        raise AssertionError("progression control failed")


def all_gaps(k, budget):
    if k == 0:
        yield ()
    else:
        for g in range(1, budget - k + 2):
            for word in all_gaps(k - 1, budget - g):
                yield (g,) + word


def mixed_atoms(n, modulus):
    base = 3 ** n
    full = base * modulus
    table = Counter()
    direct = Counter()
    # Enumerate gap words with their additive marks through the clock cutoff.
    for word in all_gaps(n, 4 * n):
        s = 0
        z = 0
        for i, g in enumerate(word):
            s += g
            z += 3 ** i * pow(2, -s, full)
        mark = (word.count(1), word.count(2))
        table[s, mark, z % full] += 1
        # One complete odd period in the target.
        for y in range(1, 2 * full, 2):
            x = y
            for g in word:
                numerator = (x << g) - 1
                if numerator % 3:
                    break
                x = numerator // 3
            else:
                check(x > 0 and x % 2 == 1)
                direct[s, mark, y, x % modulus] += 1
    expected = Counter()
    for (s, mark, z), count in table.items():
        for r in range(modulus):
            y = (z + base * pow(2, -s, full) * r) % full
            if y % 2 == 0:
                y += full
            expected[s, mark, y, r] += count
    check(direct == expected)
    return len(direct)


def anchors(t, power, d):
    modulus = (3 ** power) * d
    check(d > 1 or power > t)
    points = 0
    for xi in (1, 7, 1 << (t + 1), (1 << (t // 2)) * 11):
        if gcd(xi, modulus) != 1:
            continue
        raw = {}
        for j in range(1, t // 2 + 1):
            for ell in range(0, 3 * t):
                residue = xi * 9 ** (j - 1) * pow(2, 1 - ell, modulus) % modulus
                r = residue if 2 * residue < modulus else residue - modulus
                if abs(r) * 4096 > modulus:
                    continue
                check(r != 0)
                raw[j, ell] = r
        triangles = set()
        for (j, ell), r in raw.items():
            scale = r & -r
            top = ell + scale.bit_length() - 1
            left = j
            w = r // scale
            while left > 1 and w % 9 == 0:
                previous = xi * 9 ** (left - 2) * pow(2, 1 - top, modulus)
                if (previous - w // 9) % modulus:
                    break
                left -= 1
                w //= 9
            triangles.add((left, top, w))
        rebuilt = {}
        for left, top, w in triangles:
            for j, ell in product(range(left, t // 2 + 1), range(min(top + 1, 3 * t))):
                numerator = w * 9 ** (j - left) * 2 ** (top - ell)
                if abs(numerator) * 4096 <= modulus:
                    check((j, ell) not in rebuilt)
                    rebuilt[j, ell] = numerator
        check(rebuilt == raw)
        points += len(raw)
    return points


if __name__ == "__main__":
    sizes = [mixed_atoms(n, m) for n in (1, 2, 3) for m in (3, 5, 9, 15, 35)]
    print("Clock, gap-mark, target and residue atoms", sum(sizes))
    total = sum(anchors(t, h, d)
                for t, h, d in ((22, 23, 1), (22, 12, 385), (35, 0, 1000003),
                                (37, 41, 35), (62, 12, 11 ** 6)))
    check(total > 0)
    print("Reconstructed mixed-conductor points", total)
