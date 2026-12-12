"""Rational enclosures for CYCLE_LENGTHS. Run with ordinary Python 3."""

from fractions import Fraction as Q


def log_bounds(n, terms=60):
    """Use the positive atanh series and a geometric upper bound on its tail."""
    z = Q(n - 1, n + 1)
    partial = sum(2 * z ** (2*i+1) / (2*i+1) for i in range(terms))
    error = 2 * z ** (2*terms+1) / ((2*terms+1) * (1-z*z))
    return partial, partial + error


def verify():
    l2, u2 = log_bounds(2)
    l3, u3 = log_bounds(3)
    lower, upper = l2/u3, u2/l3
    width = Q(82, 10**24)
    budget = Q(12, 1000)
    conditions = {
        "log three": l3 > Q(109, 100),
        "slope": upper < Q(631, 1000),
        "width": upper / (3 * (2**71) * l3) < width,
        "budget": Q(12724, 10**6) / l3 < budget,
        "lower neighbour": Q(6586818670, 10439860591) < lower - width,
        "upper neighbour": upper < Q(65470613321, 103768467013),
        "determinant": 65470613321 * 10439860591 - 6586818670 * 103768467013 == 1,
    }
    for name, ok in conditions.items():
        if not ok:
            raise ArithmeticError(name)
    print("PASS rational enclosures and determinant")


if __name__ == "__main__":
    verify()
