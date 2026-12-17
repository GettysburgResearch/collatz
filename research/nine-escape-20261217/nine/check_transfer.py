"""Exact finite controls for TRANSFER.md and CENTER.md.

Run with python3 -B check_transfer.py. No asymptotic claim is tested.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb


def require(statement, *details):
    if not statement:
        raise ArithmeticError(details)


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def words(n, s):
    """Positions of the n ones, starting at the target, through the nth one."""
    if not n:
        if not s:
            yield ()
    elif s >= n:
        for interior in combinations(range(1, s), n - 1):
            yield interior + (s,)


def numerator(positions, s):
    return sum((3**j) << (s - u) for j, u in enumerate(positions))


def strict(positions):
    return all(4 * u >= 7 * j for j, u in enumerate(positions, 1))


def residue_table(n, s, depth):
    if s < 0:
        return Counter()
    modulus = 3**depth
    inv = pow(2, -s, modulus)
    return Counter(
        (numerator(pos, s) * inv) % modulus for pos in words(n, s)
    )


def check_deconvolution():
    nonzero = 0
    for n in range(1, 7):
        modulus = 3 ** (n + 1)
        for s in range(n, 16):
            def shifted(t):
                p = residue_table(n + 1, t, n + 1)
                shift = 3**n * pow(2, -t, modulus)
                return Counter({(z - shift) % modulus: m for z, m in p.items()})

            # Multiply (3) by 2^s. The two factors of 2 cancel.
            r0, r1 = shifted(s), shifted(s + 1)
            direct = residue_table(n, s, n + 1)
            r1.subtract(r0)
            require(dict((z, m) for z, m in r1.items() if m) == direct, n, s)
            nonzero += len(direct)
    return nonzero


def check_defect():
    """Compare the retained-prefix defect with the sum of last-trit errors.

    Work with counts at a fixed total s. Multiply probabilities by 2^s
    and the last-trit error by 3, so no fractions are needed.
    """
    entries = 0
    for n in range(3, 7):
        modulus = 3**n
        for d in range(1, n - 1):
            r = n - d
            for s in range(n, 14):
                # Prefix selection also tests membership in [1/16, 1/2).
                def prefixes(steps, total):
                    out = Counter()
                    m = 3**steps
                    inv = pow(2, -total, m)
                    for pos in words(steps, total):
                        a = numerator(pos[:d], total)
                        if strict(pos[:d]) and (1 << total) <= 16*a < (8 << total):
                            out[numerator(pos, total) * inv % m] += 1
                    return out

                direct = prefixes(n, s)
                lower = Counter()
                for t in range(n - 1, s):
                    lower.update(prefixes(n - 1, t))
                result = Counter()
                for u in range(d, s - r + 1):
                    tail = residue_table(r, s - u, r)
                    coarse = Counter()
                    for z, mass in tail.items():
                        coarse[z % (3 ** (r - 1))] += mass
                    for pos in words(d, u):
                        a = numerator(pos, u)
                        if not (strict(pos) and (1 << u) <= 16*a < (8 << u)):
                            continue
                        for z in range(3**r):
                            y = ((a + 3**d*z) * pow(2, -u, modulus)) % modulus
                            result[y] += 3*tail[z] - coarse[z % (3 ** (r-1))]
                for y in range(modulus):
                    expected = 3*direct[y] - lower[y % (modulus // 3)]
                    require(expected == result[y], n, d, s, y, expected, result[y])
                    entries += 1
    return entries


def check_inverse():
    checked = capped = 0
    for n in range(1, 8):
        modulus = 3**n
        for s in range(n, 17):
            by_residue = defaultdict(list)
            distinct = set()
            for pos in words(n, s):
                a = numerator(pos, s)
                require(a not in distinct, n, s, a)
                distinct.add(a)
                y = (a * pow(2, -s, modulus)) % modulus
                require(y % 3, n, s, y)
                by_residue[y].append(a)
                x = ((y << s) - a) // modulus
                require(x > 0 and x % 2, n, s, a, x)
                u = x
                bits = []
                for _ in range(s):
                    if 4 * a < (1 << s):
                        require(u > y, n, s, a, u, y)
                    bits.append(u % 2)
                    u = shortcut(u)
                observed = tuple(i for i, bit in enumerate(reversed(bits), 1) if bit)
                require(u == y and observed == pos, n, s, a, observed)
                if 4*a < (1 << s):
                    capped += 1
                checked += 1
            for values in by_residue.values():
                seq = sorted(values)
                require(all(b-a >= modulus for a, b in zip(seq, seq[1:])), n, s, seq)
    return checked, capped


def check_multipliers():
    # [v^k] (1-v)^(u-j) (1+v)^j is exact since u>=j.
    total = 0
    for j in range(8):
        for u in range(j, 22):
            for z in (-3, -1, 0, 1, 2, 3):
                value = sum(
                    (1-z)**k * sum(
                        (-1)**a * comb(u-j, a) * comb(j, k-a)
                        for a in range(k+1)
                    ) for k in range(u+1)
                )
                require(value == z**(u-j) * (2-z)**j, j, u, z)
                total += 1
    return total


if __name__ == "__main__":
    print("Deconvolution occupied cells", check_deconvolution())
    print("Defect coordinates", check_defect())
    print("Inverse words and capped cases", *check_inverse())
    print("Multiplier evaluations", check_multipliers())
