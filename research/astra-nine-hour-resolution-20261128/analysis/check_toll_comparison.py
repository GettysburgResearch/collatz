#!/usr/bin/env python3
"""Exact directed integer bound rejecting I_k >= log(4/3)/2 for every k.

This tests a proposed closing inequality, not Collatz convergence.  NumPy is
used only for bounded unsigned integer operations; the final comparison uses
Fraction.  The finite cylinder law is the W_k of Weaver, Paper 176, section 2.
"""
import json
from fractions import Fraction

import numpy as np


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def main():
    depth, precision, quotient_precision, iterations = 13, 32, 16, 64
    scale = 1 << precision
    limit = (1 << 64) - 1
    upper = np.array([scale], dtype=np.uint64)
    for k in range(1, depth + 1):
        modulus = 3**k
        y = np.arange(modulus, dtype=np.int64)
        selected = y % 3 == 2
        old_max = int(upper.max())
        require(3 * old_max + 1 <= limit, "forcing overflow")
        forcing = np.zeros(modulus, dtype=np.uint64)
        forcing[selected] = (3 * upper[((2 * y[selected] - 1) // 3) % (modulus // 3)] + 1) // 2
        current = np.zeros(modulus, dtype=np.uint64)
        doubled = 2 * y % modulus
        for _ in range(iterations):
            require(int(current.max()) + 1 <= limit, "half-step overflow")
            half = (current[doubled] + 1) // 2
            require(int(half.max()) + int(forcing.max()) <= limit, "sum overflow")
            current = half + forcing
        # True rho_k <= 3 max(rho_{k-1}). The omitted geometric tail after
        # iterations is at most 3 old_max / 2^iterations in fixed-point units.
        residual = (3 * old_max + (1 << iterations) - 1) // (1 << iterations)
        require(int(current.max()) + residual <= limit, "residual overflow")
        upper = current + residual

    modulus = 3**depth
    last = 2 * modulus - 1
    r = np.arange(1, 2 * modulus, 2, dtype=np.uint64)
    values = upper[(r % modulus).astype(np.int64)]
    require(last * (3 * last + 1) <= limit, "denominator overflow")
    denominator = r * (3 * r + 1)
    require((int(upper.max()) << quotient_precision) + int(denominator.max()) <= limit,
            "rounded quotient overflow")
    numerator = values << quotient_precision
    terms = (numerator + denominator - 1) // denominator
    # Reduce in bounded chunks, adding their exact sums as Python integers.
    chunk_size = 1024
    require(chunk_size * int(terms.max()) <= limit, "chunk reduction overflow")
    total = sum(int(terms[start:start + chunk_size].sum(dtype=np.uint64))
                for start in range(0, modulus, chunk_size))
    partial = Fraction(total, 1 << (precision + quotient_precision))
    # For subsequent odd n, 1/[n(3n+1)] < 1/(3n^2), and
    # sum_{j>=1}(last+2j)^(-2) <= integral_last^infty dx/(2x^2).
    tail = Fraction(int(upper.max()), scale * 6 * last)
    toll_upper = partial + tail
    # log(4/3)/2 = atanh(1/7); its positive three-term series is a lower bound.
    delta_lower = sum((Fraction(1, (2 * j + 1) * 7**(2 * j + 1)) for j in range(3)), Fraction())
    require(toll_upper < delta_lower, "the proposed strict counterexample was not certified")
    print(json.dumps({
        "depth": depth,
        "modulus": modulus,
        "fixed_point_bits": precision,
        "quotient_bits": quotient_precision,
        "iterations_per_depth": iterations,
        "toll_upper_exact": str(toll_upper),
        "delta_lower_exact": str(delta_lower),
        "strict_gap_exact": str(delta_lower - toll_upper),
        "toll_upper_decimal_for_display": float(toll_upper),
        "delta_lower_decimal_for_display": float(delta_lower),
        "conclusion": "I_13 < log(4/3)/2; the all-depth lower bound is false",
    }, indent=2))


if __name__ == "__main__":
    main()
