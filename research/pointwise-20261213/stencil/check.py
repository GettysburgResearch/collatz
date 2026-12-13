"""Finite checks for the higher difference sign-reversal construction."""
from itertools import product
from math import comb


def extrema(coefficients, modulus, digits):
    """Maximum score at each reachable residue by independent column choices."""
    best = {0: 0}
    for coefficient in coefficients:
        out = {}
        for r, score in best.items():
            for d, weight in digits:
                s = (r + coefficient * d) % modulus
                value = score + coefficient * weight
                out[s] = max(value, out.get(s, value))
        best = out
    return best


def check(coefficients):
    for sign in (1, -1):
        for modulus in (3, 4, 8, 9):
            alphabet = (0, 1) if modulus <= 4 else (0, 2, 5)
            digits = [(d, sign * d) for d in alphabet]
            result = extrema(coefficients, modulus, digits)
            assert len(result) == modulus
            assert min(result.values()) >= int(modulus != 4)
        result = extrema(coefficients, 8, [(0, 0), (2, 0), (5, sign)])
        assert len(result) == 8 and min(result.values()) >= 0


def main():
    for k in range(3, 9):
        check([(-1) ** (k-i) * comb(k, i) for i in range(k+1)])
    for coefficients in [(1, 2, -1, -2), (1, 1, 1, -1, -2),
                         (1, 1, 1, -1, -1, -1), (2, 2, -1, -1, -2),
                         (2, 2, -1, -1, -1, -1)]:
        check(coefficients)
    for modulus, extra in [(3, 0), (4, 1), (8, 2), (9, 2)]:
        alphabet = (0, 1) if modulus <= 4 else (0, 2, 5)
        for sign in (1, -1):
            for tail in product(range(1, modulus), repeat=extra):
                result = extrema((1, sign) + tail, modulus, [(d, d) for d in alphabet])
                assert len(result) == modulus
    print("Passed orders 3 through 8, five partitions and all reserved residues.")


if __name__ == "__main__":
    main()
