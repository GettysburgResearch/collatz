"""Audit the rational-center recurrence and prefix-based possible-tie band."""

import json
from collections import Counter
from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ValueError(message)


def step(value):
    bit = value % 2
    return (3**bit * value + bit) // 2, bit


def run():
    counts = Counter()
    h, early, grade_extent, bound = 9, 2, 3, 12
    for rho in range(0, 3**grade_extent, 3):
        for residue in range(0, 2**h, 5):
            u = 6 * 2**h + residue
            x = 3**grade_extent * u + rho
            center = Fraction(x, 3**grade_extent)
            arms = {}
            for g in range(-grade_extent, grade_extent + 1):
                denominator = 3 ** max(-g, 0)
                for d in range(-bound, bound + 1):
                    numerator = 3 ** max(g, 0) * x + d
                    z, remainder = divmod(numerator, denominator)
                    if not remainder:
                        arms[z, g] = Fraction(d, denominator)
                        require(z == 3 ** (grade_extent + g) * center + arms[z, g],
                                "initial rational center")
                        counts["initial_integral_replacements"] += 1
            native = (x, 0)
            for date in range(early):
                advanced = {}
                for (z, g), R in arms.items():
                    zz, bit = step(z)
                    RR = (3**bit * R + bit) / 2
                    require(zz == 3 ** (grade_extent + g + bit) * center / 2 ** (date+1) + RR,
                            "rational-center offset at prefix")
                    if (zz, g+bit) in advanced:
                        require(advanced[zz, g+bit] == RR, "merged offsets disagree")
                    advanced[zz, g+bit] = RR
                    counts["rational_offset_updates"] += 1
                arms = advanced
                zz, bit = step(native[0])
                native = (zz, native[1] + bit)
            grade = native[1]
            labels = {arm: arm for arm in arms}
            max_native = 0
            deviations = {arm: 0 for arm in arms}
            ties = set()
            for j in range(h - early + 1):
                max_native = max(max_native, abs(2 * (native[1] - grade) - j))
                for start, (zz, g) in labels.items():
                    deviations[start] = max(deviations[start], abs(2*(g-start[1])-j))
                    if g == native[1]:
                        ties.add(start)
                if j == h - early:
                    break
                zz, bit = step(native[0])
                native = (zz, native[1] + bit)
                labels = {start: (zz, g+bit) for start, (z, g) in labels.items()
                          for zz, bit in [step(z)]}
            for start in ties:
                require(2 * abs(start[1] - grade) <= deviations[start] + max_native,
                        "trimmed a future tie below its exact excursion budget")
            counts["distinct_delegates_at_pruning"] += len(arms)
            counts["delegates_with_future_tie"] += len(ties)
            counts["prefix_experiments"] += 1
    return dict(sorted(counts.items()))


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
