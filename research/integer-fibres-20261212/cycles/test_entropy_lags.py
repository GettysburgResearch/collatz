"""Finite replay for EntropyLags. Run with Python 3.9 or later."""
from itertools import product
from random import Random

Q = 11232


def require(ok):
    if not ok:
        raise AssertionError("entropy lag check failed")


def step_matrix(a, b, c):
    return ((0, 1, 0), (0, 0, 1), (c, b, a))


def matmul(m, n, base):
    return tuple(tuple(sum(x * y for x, y in zip(r, c)) % base
                       for c in zip(*n)) for r in m)


def matpow(m, n, base):
    v = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
    while n:
        if n & 1:
            v = matmul(v, m, base)
        m = matmul(m, m, base)
        n //= 2
    return v


def step(m, v, base):
    return tuple(sum(x * y for x, y in zip(r, v)) % base for r in m)


def valuation(x, cap):
    for k in range(cap):
        if x % 3:
            return k
        x //= 3
    return cap


def period_checks():
    tested = 0
    for a, b, c in product(range(3), range(3), (1, 2)):
        m = step_matrix(a, b, c)
        for v in product(range(3), repeat=3):
            require(any(step(matpow(m, n, 3), v, 3) == v for n in (24, 26)))
            require(step(matpow(m, Q, 3), v, 3) == v)
            tested += 1
    return tested


def packet_checks():
    # Compare the first and last 3-adic columns after all three
    # possible adjustments to the depth of a winding triangle.
    rng = Random(87112)
    tested = 0
    for _ in range(1500):
        length = rng.randrange(6, 60)
        modulus = 3**(length + 4)
        a, b = rng.randrange(modulus), rng.randrange(modulus)
        c = 3*rng.randrange(modulus // 3) + rng.randrange(1, 3)
        m = step_matrix(a, b, c)
        v = tuple(rng.randrange(modulus) for _ in range(3))
        w = step(matpow(m, Q, modulus), v, modulus)
        k, j = min((valuation(w[i]-v[i], length), i) for i in range(3))
        if k == length:
            continue
        for h in range(3):
            stride = matpow(m, Q*3**h, modulus)
            u = v
            values = []
            for _ in range(8):
                values.append(u[j])
                u = step(stride, u, modulus)
            require(len({x % (3**(k+h)) for x in values}) == 1)
            require(len({x % (3**(k+h+2)) for x in values}) == 8)
            tested += 1
    return tested


def slope_checks():
    tested = 0
    units = (1, 2, 4, 5, 7, 8)
    allowed = {(x-y) % 9 for x in (0, 2, 5) for y in (0, 2, 5)}
    require(allowed == set(range(9)) - {1, 8})
    # At a fixed valuation modulo six, no unit can accommodate
    # all six wrap classes. Include positive and negative powers.
    for a, root, y in product(range(-12, 13), units, units):
        for j in (0, 6, 12, 6*Q):
            z = y * pow(root, j, 9) % 9
            require(z == y)
            residues = {8*z*pow(2, a-k, 9) % 9 for k in range(6)}
            require(residues == set(units) and 1 in residues - allowed)
            tested += 1

    # Direct check of the floor identity for the moving depths
    # in equation (12) before passing to a limiting angle.
    for p, e in ((41, 24), (306, 179), (665, 389)):
        for t in range(p):
            for a, j in product(range(9), range(-8, 9)):
                h = 2*e - p
                m = (t-a*e) % p
                winding = sum(1+(((m+k*e) % p)+e)//p for k in range(a))
                require(winding - (m+j*h)//p == a - (t-a*e+j*h)//p)
                phase = (m+j*h) % p
                w1 = 1 + (((phase-2*e) % p)+e)//p
                w2 = 1 + (((phase-e) % p)+e)//p
                require(((w1, w2) == (1, 2)) == (2*e-p <= phase < e))
                tested += 1
    return tested


if __name__ == "__main__":
    print("recurrence states", period_checks())
    print("eight-column checks", packet_checks())
    print("slope, phase and winding cases", slope_checks())
