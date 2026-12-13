"""Finite checks for LATTICE.md. Standard library only, unrestricted integers."""

from fractions import Fraction
from math import ceil, fsum, isqrt, pi, sin


def require(condition, *evidence):
    if not condition:
        raise ValueError(evidence)


def step(x):
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


def physical(n, x):
    bits = 0
    charge = 0
    entered = False
    track = []
    for i in range(n):
        if x == 1:
            entered = True
        if x & 1:
            bits += 1 << i
        track.append(x & 1)
        x = step(x)
    for k, b in enumerate(reversed(track), 1):
        charge = (1 << k) + charge if b else 4 * charge
    return bits, charge, entered


def table(n):
    modulus = 1 << n
    inverse = pow(3, -1, modulus)
    seen = set()
    displacements = {}
    for w in range(modulus):
        q = numerator = scaled = 0
        for i in range(n):
            if w >> i & 1:
                q += 1
                numerator += (1 << i) * pow(inverse, q, modulus)
                scaled += 1 << (n + i - 2 * (q - 1))
        r = -numerator % modulus
        require(r not in seen, n, w, r)
        seen.add(r)
        for x in (r, r - modulus, r + modulus, r - 2 * modulus):
            bits, charge, entered = physical(n, x)
            require((w, scaled) == (bits, charge), n, w, x, scaled, charge)
            if x < 0 or not entered:
                require(scaled <= 2 * abs(x) * modulus, n, x, scaled)
        require(0 <= scaled <= 2 * (modulus - r) * modulus, n, r)
        if r:
            displacements[r] = scaled
    require(len(seen) == modulus, n)
    return displacements


def check_moment(n, data):
    modulus = 1 << n
    inv_u = 4 * (1 + isqrt(n - 1))
    y = {r: r + Fraction(a, modulus * inv_u) for r, a in data.items()}
    require(all(r <= yr < modulus for r, yr in y.items()), n)
    for s in (2, 4, 8):
        terms = []
        for r, yr in y.items():
            chord = min(yr, modulus - yr)
            term = chord ** (-s) - Fraction(1, (modulus - r) ** s)
            require(term >= 0, n, s, r, yr)
            terms.append(term)
        finite = sum(terms)
        require(finite > 0, n, s)
    # Independent numerical check for s=2. The centered sine coefficient
    # sums every period translate. Bound both omitted tails by an integral.
    periodic = (pi / modulus) ** 2 * (
        1 / 3 + fsum(1 / sin(pi * float(yr) / modulus) ** 2 for yr in y.values())
    )
    shifts = 80
    partial = fsum(
        float(yr + k * modulus) ** (-2)
        for yr in [0, *y.values()]
        for k in range(-shifts, shifts + 1)
        if k != 0 or yr != 0
    )
    require(-1e-10 < periodic - partial < 2 / ((shifts - 1) * modulus) + 1e-10,
            n, periodic, partial)


def check_extremes():
    for n in range(1, 201):
        require(physical(n, -1)[1] == 2 * ((1 << n) - 1), n, -1)
        require(physical(n, 1)[1] == ceil(n / 2) * (1 << n), n, 1)
    for x in range(1, 201):
        y = x
        t = 0
        while y != 1 and t < 1000:
            y = step(y)
            t += 1
        require(y == 1, x)
        n = t + 13
        require(physical(n, x)[1] >= (1 << 13) * 6, x, n)


def main():
    total = 0
    for n in range(1, 15):
        data = table(n)
        total += 1 << n
        if n <= 8:
            check_moment(n, data)
    check_extremes()
    print(f"PASS {total} words, {4*total} signed lifts, "
          "24 rational moments, 8 numerical sine checks, 600 special checks")


if __name__ == "__main__":
    main()
