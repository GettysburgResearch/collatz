"""Check finite comparisons in JOINT.md with exact counts and carries."""
from collections import Counter
from fractions import Fraction
from itertools import product


def numerator(w):
    d = 0
    for i, b in enumerate(w):
        d = (3**b)*d + (2**i)*b
    return d


def signed_energy(weights, modulus=None):
    sums = Counter()
    for x, a in weights.items():
        for y, b in weights.items():
            s = x + y
            sums[s if modulus is None else s % modulus] += a*b
    return sum(u*u for u in sums.values())


def check_energy(n):
    # p=1/3, comparison (9) with d=4 before the asymptotic input.
    table = [Counter() for _ in range(n+1)]
    dyadic = Counter()
    for w in product([0, 1], repeat=n):
        k = sum(w)
        d = numerator(w)
        x = (-pow(3**k, -1, 2**n)*d) % (2**n)
        dyadic[x] += 2**(n-k)
        table[k][d] += 2**(n-k)
    assert len(dyadic) == 2**n
    assert sum(signed_energy(t) for t in table) <= signed_energy(dyadic, 2**n)


def centered(x):
    return x - ((x - Fraction(1, 2)).__ceil__())


def check_trajectories(n):
    d = n + 1
    seen = set()
    for w in product([0, 1], repeat=n):
        for u in range(1, 6):
            theta = Fraction(u, 3**d*11) + u
            z = centered(theta)
            y = centered(theta*3**d)
            q = 0
            assert 3**d*z == y
            a0 = b0 = None
            t = None
            for j, bit in enumerate(w):
                theta *= Fraction(2, 3**bit)
                zz = centered(theta)
                yy = centered(theta*3**d)
                a, b = 3**bit*zz - 2*z, 3**bit*yy - 2*y
                assert a.denominator == b.denominator == 1
                if t is None and (a or b):
                    t, a0, b0 = j, a, b
                    assert 3**d*z == y
                    start_z, start_y = z, y
                    if a0:
                        assert bit == 1 and abs(a0) == 1
                    else:
                        assert bit == 0 and abs(y) >= Fraction(1, 4)
                    seen.add(bool(a0))
                if t is not None:
                    q += bit
                    h = j - t + 1
                    A = 3**q*zz - 2**h*start_z
                    L = Fraction(2**h, 3**q)*start_y - yy
                    assert A.denominator == L.denominator == 1
                    if a0:
                        assert A % 3 and abs(A) <= 3**q
                    assert abs(L) <= 2**h
                z, y = zz, yy
    assert seen == {False, True}


if __name__ == "__main__":
    check_trajectories(7)
    for n in range(1, 9):
        check_energy(n)
    print("Both scaled carry cases and exact signed-energy comparisons passed.")

