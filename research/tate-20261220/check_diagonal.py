"""Small finite checks for DIAGONAL. Use Python 3 with assertions enabled."""
from collections import Counter
from fractions import Fraction
from itertools import product

from check_rank import miss


def rank(rows):
    pivots = {}
    for r in rows:
        while r:
            p = r.bit_length()
            if p in pivots:
                r ^= pivots[p]
            else:
                pivots[p] = r
                break
    return len(pivots)


def rounding(n):
    for v in product(range(1 << n), repeat=n):
        def toggle(t):
            return [x ^ (t & (1 << i)) for i, x in enumerate(v)]
        t = next(t for t in range(1 << n) if rank(toggle(t)) == n)
        p = ((1 << n) - 1) ^ t
        for d in range(1 << n):
            assert (p ^ d).bit_count() <= rank(toggle(d))
    print("rounding", n, 1 << (n*n), "binary matrices")


def test(n):
    m, N = 3**n, 3**(n-1)
    U = [u for u in range(m) if u % 3]
    F = {u: miss(u, n) for u in U}
    # Deterministic non-nested disclosure (two outputs).
    bins = [[x for x in range(N) if x % 2 == i] for i in range(2)]
    shifts = [[pow(4, r*x, m) for x in range(N)] for r in range(N)]
    for h in range(1, n+1):
        q, l = 3**h, 3**(h-1)
        C = Counter(u % q for u in U if F[u])
        P = {u: Fraction(C[u % q], m//q) for u in U}
        R = {u: F[u]-P[u] for u in U}
        J = sum(min(v, 1-v) for v in P.values()) / len(U)
        risk = posterior_energy = collision = 0
        for xs in bins:
            mass = Fraction(len(xs), N)
            collision += mass * sum(Fraction(c, len(xs))**2
                                    for c in Counter(x % l for x in xs).values())
            error = energy = 0
            for u, row in product(U, shifts):
                addr = [u * row[x] % m for x in xs]
                energy += (sum(R[w] for w in addr) / len(xs))**2
                ones = sum(F[w] for w in addr)
                error += min(ones, len(xs)-ones)
            risk += mass * Fraction(error, len(U)*N*len(xs))
            posterior_energy += mass * energy / (len(U)*N)
        assert posterior_energy <= collision <= Fraction(2, l)
        assert max(0, J-risk)**2 <= posterior_energy
        for z in range(N):
            errors = sum(F[u*row[z] % m] != (P[u*row[z % l] % m] >= Fraction(1, 2))
                         for u, row in product(U, shifts))
            assert Fraction(errors, len(U)*N) == J
    print("depth", n, "posterior and all trit cutoffs OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    rounding(3)
    for n in (2, 3, 4):
        test(n)
