"""Finite arithmetic tests for BANDS.md. Standard Python only.

These tests cover identities and mask domination. They do not test an
asymptotic cutoff, the assumed Subspace Theorem or an orbit conjecture.
"""
from cmath import exp
from itertools import product
from math import isclose, pi
from random import Random


def centered(x, modulus):
    x %= modulus
    return x - modulus if 2 * x > modulus else x


def order2(x):
    return (x & -x).bit_length() - 1


def parity(x, n):
    a = []
    for _ in range(n):
        bit = x % 2
        a.append(bit)
        x = (3**bit * x + bit) // 2
    return tuple(a)


def count_pairs(bits, m):
    return tuple(bits[2 * j] + bits[2 * j + 1] for j in range(m))


def path(n, v, counts):
    """Return grades, centered integers Z and integer jumps for (5)."""
    e = order2(v)
    assert v and e < n - 2 * len(counts)
    sums, z, jumps = [0], [centered(v, 1 << n)], []
    for j, r in enumerate(counts):
        q = sums[-1] + r
        modulus = 1 << (n - 2 * j - 2)
        zz = centered(v * pow(3, -q, modulus), modulus)
        jump, rem = divmod(3**r * zz - z[-1], modulus)
        assert not rem and abs(jump) <= 7
        assert zz and order2(zz) == e
        sums.append(q)
        z.append(zz)
        jumps.append(jump)
    return sums, z, jumps


def check_cuts(rng):
    tests = 0
    for n in (5, 10, 16, 65, 103, 517):
        for _ in range(240):
            e = rng.randrange(n)
            v = rng.randrange(1, 1 << (n - e), 2) << e
            m = rng.randrange((n - e - 1) // 2 + 1)
            counts = tuple(rng.randrange(3) for _ in range(m))
            sums, z, jumps = path(n, v, counts)
            a = rng.choice((-22, -6, 1, 2, 9, 17, 63))
            for h in (1, n, e + 1, rng.randint(1, n)):
                if e >= h:
                    assert a * v % (1 << h) == 0
                    continue
                k = next((j for j, d in enumerate(jumps)
                          if d and n - 2 * j - 2 < h), m)
                b = max(n - 2 * m, n - 2 * k - 2)
                c = a * z[k]
                assert (a * v - 3**sums[k] * c) % (1 << h) == 0
                assert order2(c) == e + order2(a)
                assert 0 < abs(c) <= abs(a) * (1 << (b + 1))
                tests += 1
    return tests


def character(x, modulus):
    return exp(2j * pi * (x % modulus) / modulus)


def check_mask():
    tests = 0
    for n in range(3, 10):
        m = (n - 1) // 2
        modulus = 1 << n
        # Grouping by all pair counts and all suffix bits allows an
        # independent unit complex multiplier on every class.
        groups = {}
        for x in range(modulus):
            bits = parity(x, n)
            key = count_pairs(bits, m), bits[2*m:]
            groups.setdefault(key, []).append(x)
        for v in range(1, modulus, 2):
            for (counts, _), xs in groups.items():
                phase = sum(character(v*x, modulus) for x in xs) / len(xs)
                sums, z, _ = path(n, v, counts)
                mask = 1.0
                for j, r in enumerate(counts):
                    if r == 1:
                        mod = 1 << (n - 2*j)
                        root = character(z[j] * pow(3, -1, mod), mod)
                        mask *= abs(1 + root) / 2
                assert isclose(abs(phase), mask, abs_tol=1e-11)
                tests += 1
    return tests


def check_correlation():
    tests = 0
    for n in (3, 4, 5):
        modulus = 1 << n
        z = range(modulus)
        slopes = (1, -3**2, 5*3**4)
        bits = [parity(x, n) for x in z]
        # Nonconstant grade-only factor tests the presence of smaller
        # Fourier orders in the three-variable Parseval identity.
        tests_x = [
            [(-1)**q[-1] for q in bits],
            [(-1)**q[-1] * (sum(q[:-1]) + 1) / n for q in bits],
            [1.0 if sum(q[:-1]) % 2 else -0.5 for q in bits],
        ]
        hat2 = [[abs(sum(f[x] * character(-v*x, modulus)
                         for x in z) / modulus)**2 for v in z] for f in tests_x]
        for i in (0, 1):
            assert max(hat2[i][::2]) < 1e-20
        for r in (2, 3):
            # The first translation can be fixed.
            direct = 0
            for tail in product(z, repeat=r-1):
                total = 0
                for x in z:
                    val = tests_x[0][x]
                    for i in range(1, r):
                        val *= tests_x[i][(slopes[i]*x + tail[i-1]) % modulus]
                    total += val
                direct += abs(total / modulus)**2
            direct /= modulus**(r-1)
            spectral = 0
            for tail in product(z, repeat=r-1):
                v0 = -sum(slopes[i] * tail[i-1] for i in range(1, r)) % modulus
                val = hat2[0][v0]
                for i in range(1, r):
                    val *= hat2[i][tail[i-1]]
                spectral += val
            assert isclose(direct, spectral, abs_tol=1e-11)
            tests += 1
    return tests


if __name__ == "__main__":
    print("integer cutoff identities", check_cuts(Random(672315)))
    print("exact conditional masks (floating comparison)", check_mask())
    print("translation Parseval identities (floating comparison)", check_correlation())
