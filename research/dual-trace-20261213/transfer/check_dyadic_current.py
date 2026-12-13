"""Finite exact checks for DYADIC_CURRENT and CURRENT_SPECTRUM.

Only the displayed finite-octave examples use a first-hit threshold.
All transform equalities are checked in the dyadic cyclotomic ring.
"""


def check(ok):
    if not ok:
        raise ArithmeticError("binary current check failed")


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def state(n, x):
    q = 0
    for _ in range(n):
        q += x & 1
        x = step(x)
    return x, q


def gap(n, x):
    return 1 + state(n, 3*x+2)[1] - state(n, x)[1]


def read_level(m, q, detail):
    half = len(m)
    check(len(q) == len(m) == len(detail))
    new_m = [m[a] + detail[a] for a in range(half)]
    new_m += [m[a] - detail[a] for a in range(half)]
    new_q = [q[x//2] + (m[x//2] if x & 1 else 0) for x in range(2*half)]
    return new_m, new_q


def check_recovery():
    m, q = [1], [0]
    for n in range(14):
        data = [(state(n, 3*x+2)[0] & 1) - (state(n, x)[0] & 1)
                for x in range(2**n)]
        m, q = read_level(m, q, data)
        check(m == [gap(n+1, x) for x in range(2**(n+1))])
        check(q == [state(n+1, x)[1] for x in range(2**(n+1))])


def hit(x, h):
    q = 0
    while q <= h and x != 1:
        q += x & 1
        x = step(x)
    return q


def sample(k, h, depth=4):
    # Compute signed counts by class both directly and by child summation.
    by = [[0] * (2**i) for i in range(depth+1)]
    for x in range(2**k, 2**(k+1)):
        a, b = hit(x, h), hit(2*x+1, h)
        sign = int(a == h < b) - int(b == h < a)
        for i, row in enumerate(by):
            row[x % (2**i)] += sign
    for i in range(depth):
        for a in range(2**i):
            check(by[i][a] == by[i+1][a]+by[i+1][a+2**i])
    print(f"K={k} h={h} S={by[0][0]} classes at depth {depth}={by[-1]}")


def add_poly(dest, values, freq, shift=0, mult=1):
    # dest represents coefficients at 1,Z,...,Z^{m-1} with Z^m=-1.
    m = len(dest)
    for x, v in enumerate(values):
        a = (freq*x+shift) % (2*m)
        dest[a % m] += mult*v if a < m else -mult*v


def terminal(n, z=1):
    # z is a formal grade weight specialized to an integer.
    return [(-1 if y & 1 else 1)*z**q
            for y, q in (state(n-1, x) for x in range(2**n))]


def check_transform(n):
    N = 2**n
    m = N//2
    row = terminal(n)
    nxt = terminal(n+1)
    data = [gap(n, x) for x in range(N)]
    graded = [(z, terminal(n, z), terminal(n-1, z)) for z in (1, -1, 3)]
    for a in range(1, N, 2):
        c = a*pow(3, -1, N) % N
        for z, full, prev in graded:
            poly = [0]*m
            add_poly(poly, full, a)
            add_poly(poly, prev, 2*a, mult=-1)
            add_poly(poly, prev, 2*c, -c, -z)
            check(not any(poly))
        # Identity (7), raw sums with the 2^n denominators removed.
        poly = [0]*m
        add_poly(poly, data, a, mult=2)
        add_poly(poly, row, c, -2*c)
        add_poly(poly, row, a, mult=-1)
        check(not any(poly))
        # Identity (8), lifted to a primitive root of order 2^(n+1).
        poly = [0]*N
        add_poly(poly, row, 2*c, -4*c, 2)
        add_poly(poly, row, 2*a, mult=-2)
        for r in [a, a+N]:
            add_poly(poly, nxt, r, -r, -1)
            add_poly(poly, nxt, r)
        check(not any(poly))


def check_potential():
    for a in range(42):
        for b in range(42):
            if (a+b) % 2:
                continue
            s = (a+b)//2
            for u in range(s+1):
                v = s-u
                for t in range(15):
                    def p(z):
                        return max(0, z-t)
                    check(p(a)+p(b) >= 2*(p(u)+p(v)+t*(u >= t and v >= t)))


if __name__ == "__main__":
    check_recovery()
    check_potential()
    for n in range(2, 11):
        check_transform(n)
    print("Recovered all tables through 14. Exact spectra checked through 10.")
    sample(12, 29)
    sample(15, 36)
