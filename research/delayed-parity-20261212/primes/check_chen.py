"""Exact upper sums for CHEN.md. Uses the Python standard library."""

from fractions import Fraction as Q

Z = Q(1, 4)
BINS = 2048
SCALE = 10**10


def log_bounds(x):
    """Lower and upper bounds via the atanh series for x >= 1."""
    if x < 1:
        raise ValueError(x)
    t = (x - 1) / (x + 1)
    low = 2 * sum(t**k / k for k in range(1, 16, 2))
    return low, low + 2 * t**17 / (17 * (1 - t * t))


def decreasing_upper(left, right, fn):
    width = (right - left) / BINS
    # Round the rational function bounds outwards before adding.
    return width * sum(
        Q(-((-SCALE * fn(left + i * width)) // 1), SCALE)
        for i in range(BINS)
    )


def u3(x):
    return log_bounds((1 - x - Z) / Z)[1] / (x * (1 - x))


def v3(x):
    return log_bounds((1 - 2 * x) / x)[1] / (x * (1 - x))


def u4_upper(y):
    return Q(80, 9) * (
        Z * Z * log_bounds(Z / y)[1]
        - 2 * Z * (Z - y)
        + (Z * Z - y * y) / 2
    )


def main():
    v = decreasing_upper(Z, Q(1, 3), v3)
    for y, claim in [(Q(1, 8), Q(7, 50)), (Q(4, 25), Q(1, 100))]:
        base = 2 * log_bounds((Q(1, 2) - y) / y)[0]
        u = decreasing_upper(y, Z, u3)
        w = u4_upper(y)
        result = base - 2 * u - 4 * v - 2 * w
        if result <= claim:
            raise ArithmeticError((y, result, claim))
        print(
            f"y={y}  lower={float(result):.10f} (rounded)"
            f"  certified > {claim}"
        )


if __name__ == "__main__":
    main()
