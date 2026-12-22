"""Exact three-switch example of the common reference construction.

Run python3 -B overlay.py beside replay.py and xor_rows.py.
"""
from fractions import Fraction
from itertools import product

from replay import normalize, run, wrappers
from xor_rows import exact_run

V = 481836375334
K = 14
M = 5
# Left slot index, exponent of that reference at gate entry, coefficient.
GATES = ((0, 0, 1), (1, 8, 24), (0, 12, 2))


def residue(x, m):
    return (x.numerator * pow(x.denominator, -1, 1 << m)) % (1 << m)


def reference(i, t, base=V):
    y, q = run(base*3**i, t)
    return y, i+q


def switched(i, left, active):
    return 2*left+1-i if active and i in (left, left+1) else i


def check_local():
    for j, (left, a, c) in enumerate(GATES):
        t = j*K
        assert c < (1 << M)
        assert reference(left, t)[1] == a
        records = [reference(i, t) for i in range(3)]
        for active in (0, 1):
            for i, (y, s) in enumerate(records):
                adjusted = y + Fraction(3)**(s-a)*c*active
                target = switched(i, left, active)
                v, q = exact_run(adjusted, K)
                assert (v, s+q) == reference(target, t+K)
        print("Gate", j+1, "reference exponents", [s for _, s in records],
              "all six local matches")


def check_global():
    for switches in product((0, 1), repeat=3):
        assignment = list(range(3))
        x = Fraction(V)
        for j, ((left, a, c), active) in enumerate(zip(GATES, switches)):
            t = j*K
            x += Fraction((c*active) << t, 3**a)
            for i in range(3):
                assignment[i] = switched(assignment[i], left, active)
                y, q = exact_run(x*(3**i), t+K)
                assert (y, i+q) == reference(assignment[i], t+K)
    print("All eight switch settings, three input slots, three boundaries")


def check_and():
    total = K*len(GATES)
    records = [reference(i, total) for i in (0, 2)]
    k, q, base, anchor = normalize(total, V, records)
    assert (k, q, base, anchor) == (47, 20, 114831045664038, 2844949868)
    A = 1+Fraction(2 << 28, 3**12)
    B = Fraction(24 << 14, 3**8)
    for x, y in product((0, 1), repeat=2):
        z = base+A*x+B*y
        assert exact_run(z, k) == (anchor-x*y, q)
        # Preserve k steps and all extra bits required by the longer wrapper.
        ordinary = residue(z, k+8*(k+2))
        wrappers([(k, q, ordinary, anchor)], x*y)
        print("AND inputs", x, y, "exact ring launch", z,
              "both ordinary deadline tests passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that all checks are active.")
    check_local()
    check_global()
    check_and()
