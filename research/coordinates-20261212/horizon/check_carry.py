"""Integer checks for the positive conditional drift in CARRY.md."""

from fractions import Fraction
from itertools import combinations_with_replacement


def counts(b: int, x: int) -> int:
    q = 0
    for _ in range(b):
        odd = x % 2
        q += odd
        x = (3 * x + 1) // 2 if odd else x // 2
    return q


def convolve(A: list[int], B: list[int]) -> list[int]:
    n = len(A)
    return [sum(a * B[(t - j) % n] for j, a in enumerate(A)) for t in range(n)]


def certify(b: int, num: int, den: int, p: Fraction) -> None:
    """Check every choice up to scaling by a unit and permuting the others."""
    n = 2**b
    units = range(1, n, 2)
    Q = [counts(b, x) for x in range(n)]
    w = [num**q * den**(b - q) for q in Q]
    U = {a: [w[(pow(a, -1, n) * j) % n] for j in range(n)] for a in units}
    # V(w) is minus the input residue. Normalize the coefficient of
    # the tested word to 1, absorbing the common sign into the target.
    Z = [(q * p.denominator - b * p.numerator) * y for q, y in zip(Q, w)]
    P = {a: convolve(Z, U[a]) for a in units}
    R = {
        (a, c): convolve(U[a], U[c])
        for a, c in combinations_with_replacement(units, 2)
    }
    rows = 0
    for a, c, d in combinations_with_replacement(units, 3):
        scores = convolve(P[a], R[c, d])
        if min(scores) <= 0:
            raise ArithmeticError((b, a, c, d, scores))
        rows += n
    # p > log_3 2
    if 3**p.numerator <= 2**p.denominator:
        raise ArithmeticError("drift")
    print(f"b={b}, s={num}/{den}, ones fraction > {p}, {rows} normalized rows")


if __name__ == "__main__":
    certify(1, 192947, 100000, Fraction(64, 100))
    certify(5, 192947, 100000, Fraction(65, 100))
