"""Exact residue elimination and small marker checks for TwentySeven.md."""

from bisect import bisect_right
from fractions import Fraction

from check_five import M as CUTOFF, small_orbits
from check_ghost import D, M, P, check_single
from signed_potential import require


def mode(a):
    return 3**a - 2**(a + 1), 3**a - 2**a


def scale(x, e):
    """Floor of x times 2**e for nonnegative integer x and integral e."""
    return x >> -e if e < 0 else x << e


def grade_ok(Q, w):
    s = P.signature(Q)
    return s is not None and s[1] == w


def residue_check():
    # See Section 3. No sampling of forward dates or comparison clocks.
    require((27 * D + M) % 3 == 0 and (27 * D + M) % 9 != 0)
    require(3**(19 * 5000) > (6 * D)**19 << (30 * 5000))
    require(3**40 > 12 * M * D and 3**39 > 6 * D)
    powers = [3**i for i in range(150)]
    candidates = set()
    hits = []
    checks = 0
    for a in range(40):
        g, c = mode(a)
        G = abs(g)
        # For i <= d+1 we need 26 G alpha < 9 D. For the
        # complementary test use 26 G^2 alpha^2 < 3^120.
        require(26 * (G * 6 * D)**2 < 3**120)
        cap = 5000 if 26 * G < 9 * D else 120
        inv = [pow(D, -1, p) for p in powers]
        target = [c * D * pow(g, -1, p) % p for p in powers]
        three = 1
        for d in range(cap):
            E = -(30 * d // 19)
            if scale(three, E) >= 6 * D:
                three *= 3
                continue
            limit = M * three
            threshold = 26 * (G * three)**2
            base = M * pow(2, E, D) * (three % D) % D
            while scale(three, E) < 6 * D:
                i = bisect_right(powers, scale(threshold, 2 * E))
                mod = powers[i]
                if i <= d + 1 and scale(26 * G * three, E) >= 9 * D:
                    if d >= 120:
                        break
                    E += 1
                    base = 2 * base % D
                    continue
                if i > d + 1 and E < 0 and 2**(-E) > 3 * D * G:
                    E += 1
                    base = 2 * base % D
                    continue
                checks += 1
                # Q is alpha M modulo D, and alpha(27D+M)+cD/g modulo 3^i.
                residue = target[i]
                if i > d + 1:
                    residue += pow(2, E, mod) * three * (27 * D + M)
                Q = base + D * (((residue - base) * inv[i]) % mod)
                maximum = scale(limit, E)
                while Q <= maximum:
                    if Q > D:
                        w = 19 * E + 30 * d
                        if Q**19 <= (M**19 << w):
                            candidates.add((Q, w))
                            if grade_ok(Q, w):
                                hits.append((a, d, E, Q))
                    Q += D * mod
                E += 1
                base = 2 * base % D
            three *= 3
    require(hits and all((d, E, Q) == (0, 0, M) for a, d, E, Q in hits))
    print('Parameter triples, distinct signed candidates, identity occurrences',
          checks, len(candidates), len(hits))


def positive_check():
    # Every surviving positive marker is odd. The remaining path
    # may start at an even number. Follow it literally up to 1.
    candidates = set()
    for x in range(2, 42):
        q, J, z = 0, 0, x
        while z != 1:
            require(J < 1000)
            if z % 2 and q:
                for E in range(z.bit_length()):
                    H = z - 27 * 2**E
                    Q = 2**E * M - D * H
                    if H < 0 or Q <= D or not Q % 2:
                        continue
                    alpha = Fraction(2**(J + E), 3**q)
                    possible = alpha < Fraction(101, 100)
                    for a in range(6):
                        g, c = mode(a)
                        u = abs(g * x + c)
                        require(u > 0)
                        power = 1
                        while u % (3 * power) == 0:
                            power *= 3
                        if power > 26 * g**2 * alpha**2:
                            possible = True
                    if possible:
                        candidates.add((Q, 19 * E))
                        require(not grade_ok(Q, 19 * E))
            q += z % 2
            J += 1
            z = (3 * z + 1) // 2 if z % 2 else z // 2
    print('Positive marker candidates excluded', len(candidates))


def constants():
    require(CUTOFF == 2**22 and 2 * CUTOFF + 1 < 3**15)
    require(3**14 * (CUTOFF + 5) < 3**78)
    require(26 * 42**2 >= 31**2 * 47 and abs(mode(6)[0]) > 222)
    # Last two probability estimates plus the signed tail.
    require(Fraction(22000 * 18 + 3700, CUTOFF) + Fraction(1, 10000)
            < Fraction(1, 10))


if __name__ == '__main__':
    constants()
    check_single()
    residue_check()
    positive_check()
    small_orbits()
