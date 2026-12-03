"""Replay the crossing constants, exact source identities, and imported CF certificate."""
from fractions import Fraction
import importlib.util
from pathlib import Path


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def shortcut(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def forward(value, steps):
    for _ in range(steps):
        value = shortcut(value)
    return value


def valuation(value, prime):
    steps = 0
    while value % prime == 0:
        steps += 1
        value //= prime
    return steps


def main():
    direct = recentered = 0
    for q in range(1, 100_000, 2):
        n = 3 * q
        m = valuation(n + 1, 2)
        residual = 3**m * ((n + 1) >> m)
        if residual % 4 == 3:
            require(forward(n, m + 2) == forward(2 * n + 1, m + 3), "direct merger")
            direct += 1
        if q % 12 == 1:
            require(valuation(2 * (2 * n + 1) + 1, 3) == 1, "recentered last run")
            recentered += 1
    beta = Fraction(479, 1000)
    require(14 + 65536 * beta < 32768, "denominator cap")
    require(2**30 > (32768 + 2) * 2**14, "finite gap coefficient")
    require(1152 * (1 - 2 * beta) > 44, "subtraction margin")
    require(1500 * (Fraction(1, 2) - beta) > 31, "square-root gap")
    require((3 * 71 + 10)**4 < 2**71, "transient allowance")
    require(18**479 < 8**1000, "strip multiplier")
    low, high = Fraction(200, 97), Fraction(25, 12)
    require(low * Fraction(485, 1000) == 1 and high * beta < 1, "unbounded scale")
    require(high - low == Fraction(25, 1164), "number of octaves")
    source = Path(__file__).resolve().parents[1] / "coordinator" / "check_bounded_interval.py"
    spec = importlib.util.spec_from_file_location("bounded_interval", source)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    counts = module.strip_prefix_counts()
    steps, max_quotient = module.verify_partial_quotients(65536)
    print("Direct merger samples:", direct, "recentered valuation samples:", recentered)
    print("Full strip count bits:", counts[-1].bit_length(), "continued-fraction digits:", steps,
          "maximum partial quotient:", max_quotient)


if __name__ == "__main__":
    main()
