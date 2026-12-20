"""Arithmetic consequences of Banthia's 17 December ratio, assuming it holds.

Python 3.10+, no dependencies. Inputs and CSV checksum from anotb/collatz-density
at 7c2ce7463fe6704c93c3d4f45f4f603062c4c1d4. Does not run any trajectories.
"""
from fractions import Fraction
from hashlib import sha256


P, Q = 6_815_479_227_973_696, 4_300_088_629_776_831
p, q = 766_512_153_894_657, 483_615_324_366_283
N, S = P + Q, p + q
LIMIT = 200_000_000_000_000_000
# SHA-256 of the published CSV data lines joined by LF, no header or final LF.
DIGEST = "5ff397c760b12921d77408a5589b598a5febc16e21d9869fcf0c1a3ee967e30e"


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def natural_log(n, terms=90):
    """Rational enclosure of log(n) from the atanh series at (n-1)/(n+1)."""
    t = Fraction(n - 1, n + 1)
    lo = sum(2*t**j / j for j in range(1, 2*terms, 2))
    first = 2*t**(2*terms+1) / (2*terms+1)
    return lo, lo + first / (1-t*t)


def enumerate_lengths():
    lo2, hi2 = natural_log(2)
    lo3, hi3 = natural_log(3)
    low, high = lo3/hi2, hi3/lo2
    require(P*q-p*Q == 1, "determinant")
    require(Fraction(p, q) < low < high < Fraction(P, Q), "endpoints")
    require((P-8*p)*Q-(Q-8*q)*P == 8, "restart increment")
    # The cutoff on v/u decreases with log_2(3) because P*q-p*Q = 1.
    a, b = ((P-z*Q)/(z*q-p) for z in (high, low))
    require(3 < a < b < 4, "slope")
    rows = []
    for u in range(1, LIMIT//N+1):
        last = (LIMIT - N*u)//S
        floor = int(a*u)
        require(floor == int(b*u) and floor < a*u, "need tighter logs")
        for v in range(1 + min(floor, last)):
            k, h = Q*u+q*v, P*u+p*v
            require(h > high*k and Q*h <= P*k and h+k <= LIMIT, "row")
            rows.append((k+h, k, h, u, v))
    return sorted(rows)


if __name__ == "__main__":
    rows = enumerate_lengths()
    payload = "\n".join(",".join(map(str, r)) for r in rows)
    require(sha256(payload.encode("ascii")).hexdigest() == DIGEST, "CSV mismatch")
    print("minimum ordinary, odd, halving counts", rows[0][:3])
    print("ordinary lengths < 2N", [r[0] for r in rows if r[0] < 2*N])
    print("rows through", LIMIT, len(rows), "CSV checksum matches")
