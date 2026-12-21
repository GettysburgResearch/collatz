"""Independent finite checks for TRIT.md using integers and rational numbers."""
from fractions import Fraction as F


def digit(y):
    return int(2 * y < 3 * (1 << (y.bit_length() - 1)))


def lift(r, m):
    return r if r & 1 else r + m


def trit_row(prev):
    """Exact 3^n times the probability of each residue, including zero."""
    m = 3 * len(prev)
    h = [None] * m
    for start in range(m):
        if h[start] is not None:
            continue
        orbit = [start]
        while (r := 2 * orbit[-1] % m) != start:
            orbit.append(r)

        def add(r):
            return 9 * prev[((2 * r - 1) // 3) % len(prev)] if r % 3 == 2 else F(0)

        v = F(0)
        for r in reversed(orbit):
            v = (v + add(r)) / 4
        h[start] = v / (1 - F(1, 4 ** len(orbit)))
        for r in orbit[:-1]:
            h[2 * r % m] = 4 * h[r] - add(r)
        assert all(4 * h[r] == h[2 * r % m] + add(r) for r in orbit)
    assert sum(h) == m and min(h) >= 0
    assert all(h[r] + h[r + m//3] + h[r + 2*m//3] == 3 * v
               for r, v in enumerate(prev))
    return h


def direct_odd_rows(depth, nstarts):
    """Rounded down at each summand. Returns exact lower bounds and error."""
    scale = 10 ** 20
    rows = [[0, 0, 0] for _ in range(depth+1)]
    for x in range(1, 2*nstarts, 2):
        y, mult, shift, mod = x, 1, 0, 1
        for row in rows:
            if y < 2 * mod:
                t = (scale * mult) // ((y*y) << (2*shift))
                row[0] += t
                if digit(y):
                    row[1] += t
                    if 3 * y < 2 * mod:
                        row[2] += t
            v = 3*y + 1
            g = (v & -v).bit_length() - 1
            y = v >> g
            shift += g
            mult *= 9
            mod *= 3
    # The omitted positive odd starts are bounded by all integers > 2*nstarts.
    return [[F(t, scale) for t in row] for row in rows], (
        F(nstarts, scale) + F(1, 2*nstarts))


def run(depth=6, nstarts=25000):
    rows, err = direct_odd_rows(depth, nstarts)
    h = [F(1)]
    prev = F(0)
    print(" n      U_n           B_n          A_(n-1)")
    for n in range(depth+1):
        if n:
            h = trit_row(h)
        m = len(h)
        u = b = same = a = F(0)
        for r, mass in enumerate(h):
            y = lift(r, m)
            t = mass / y**2
            u += t
            b += digit(y)*t
            if 3*y < 2*m:
                same += digit(y)*t
            if n:
                z = lift(r % (m//3), m//3)
                a += mass * digit(z) * (3*(y == z) - 1) / (3*z*z)
        if n:
            assert a == same - prev
            assert 0 <= b - prev - a <= F(3, 4 * (m//3))
        assert all(0 <= exact - lo <= err
                   for exact, lo in zip((u, b, same), rows[n]))
        prev = b
        print(f"{n:2d}  {float(u):.10f}  {float(b):.10f}",
              f"{float(a):+.10f}" if n else "")
    print(f"Exact comparisons passed for {depth+1} rows with {nstarts} starts.")


def increments():
    """Disprove monotonicity at moderate dates without sampling."""
    rows, err = direct_odd_rows(45, 25000)
    for n in (14, 15, 16, 17, 21, 22):
        a = rows[n+1][2] - rows[n][1]
        assert abs(a) > err
        assert (n in (15, 17, 22)) == (a > 0)
        print(f"A_{n} lies in ({float(a-err):+.8f}, {float(a+err):+.8f}) before display rounding")


if __name__ == "__main__":
    run()
    increments()
