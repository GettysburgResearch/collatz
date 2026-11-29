"""Finite controls for the shell-dilation identities in NILSEQUENCE_UNIFORMITY."""

from fractions import Fraction
from itertools import combinations
import json
from math import floor, lcm


def require(condition):
    if not condition:
        raise ArithmeticError("dilation control failed")


def wrapped_scale(x, shell, exponent):
    scale = Fraction(3 ** exponent)
    while scale * x >= 2 * shell:
        scale /= 2
    require(shell <= scale * x < 2 * shell)
    return scale


def test_floor_alignment():
    comparisons = 0
    masks = 0
    for shell in (17, 64, 127):
        for index in range(128):
            # Include wrap endpoints, integers and interior fractional cells.
            x = shell + Fraction(index * shell, 128)
            scales = [wrapped_scale(x, shell, i) for i in range(7)]
            for low, high in combinations(scales, 2):
                first, second = sorted((low, high), reverse=True)
                common = lcm(first.denominator, second.denominator)
                p, q = int(common * first), int(common * second)
                m, u = divmod(x, common)
                b, c = floor(first * u), floor(second * u)
                y, z = floor(first * x), floor(second * x)
                require((y, z) == (p * m + b, q * m + c))
                k, shift = p - q, p * c - q * b
                aligned = k * m + b - c
                require(k > 0)
                require(p * aligned + shift == k * y)
                require(q * aligned + shift == k * z)
                for step in (1, 2, 5, 6, 9, 15):
                    residue = (m + 2) % step
                    direct = y % step == residue and z % step == residue
                    lifted = ((p * m + b - residue) % step == 0
                              and (q * m + c - residue) % step == 0)
                    require(direct == lifted)
                    masks += 1
                comparisons += 1
    return comparisons, masks


def test_mask_shape():
    tested = 0
    for p, q in combinations(range(1, 10), 2):
        for step in range(1, 15):
            for b in range(4):
                for c in range(4):
                    residue = (b + c + 1) % step
                    values = [m for m in range(100)
                              if (p * m + b - residue) % step == 0
                              and (q * m + c - residue) % step == 0]
                    gaps = {right - left for left, right in zip(values, values[1:])}
                    require(len(gaps) <= 1)
                    tested += 1
    return tested


def main():
    comparisons, masks = test_floor_alignment()
    print(json.dumps({
        "source": "finite affine and floor arithmetic only",
        "floor_and_pair_alignment_comparisons": comparisons,
        "arithmetic_progression_memberships": masks,
        "progression_shape_checks": test_mask_shape(),
    }, indent=2))


if __name__ == "__main__":
    main()
