"""Check the finite ordinary affine and packing identities for the family proof."""

from collections import Counter
import json


def ensure(condition):
    if not condition:
        raise ArithmeticError("family certificate failed")


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def trace(n, ticks):
    count = 0
    for _ in range(ticks):
        count += n % 2
        n = step(n)
    return n, count


def audit(family, depth, stats):
    lo = min(g for g, _ in family)
    hi = max(g for g, _ in family)
    for t in range(depth + 1):
        modulus = 1 << t
        for r in range(modulus):
            x = r + 173 * modulus
            rows = set()
            for g, c in family:
                y, a = trace(3**g * x + c, t)
                grade = g + a
                num = modulus * y - 3**grade * x
                rows.add((grade, num))
                y2, a2 = trace(3**g * (x + modulus) + c, t)
                ensure(y2 == y + 3**grade and a == a2)
                ensure(y % 2 != y2 % 2)
                stats["two_lift_odd_slope_checks"] += 1

                for lift, next_y in ((x, y), (x + modulus, y2)):
                    b = next_y % 2
                    new = modulus * 2 * step(next_y) - 3 ** (grade + b) * lift
                    ensure(new == 3**b * num + modulus * b)
                    stats["offset_updates"] += 1

            grouped = {}
            for grade, num in sorted(rows):
                grouped.setdefault(grade, []).append(num)
            for nums in grouped.values():
                ensure(all((x - nums[0]) % modulus == 0 for x in nums))
                ensure(sum(abs(x) <= 3 * modulus for x in nums) <= 7)
                stats["translated_integer_lattice_bins"] += 1
            ensure(len(rows) <= (hi - lo + t + 1) * 7 + sum(
                abs(num) > 3 * modulus for _, num in rows
            ))
            ordered = sorted(rows)
            gap_total = 0
            for (g, a), (h, b) in zip(ordered, ordered[1:]):
                gap = h - g
                gap_total += gap
                d_num = b - 3**gap * a
                ensure(d_num % modulus == 0)
                ensure(abs(d_num) <= 3**gap * (abs(a) + abs(b)))
                stats["adjacent_pair_offsets"] += 1
            ensure(gap_total <= hi - lo + t)
            stats["joint_source_cylinders"] += 1


def main():
    stats = Counter()
    for family in (
        [(0, i) for i in range(24)],
        [(g, d) for g in range(4) for d in range(-4, 6)],
        [(2, -9), (0, 71), (4, -18), (2, -9), (5, 0), (0, -100)],
    ):
        audit(family, 9, stats)

    for size in range(2, 100):
        a = size.bit_length() - 1
        for r in range(1 << a):
            grades = [trace(r + (3 << a) + i, a)[1] for i in range(size)]
            ensure(min(grades) == 0 and max(grades) == a)
            stats["deterministic_extreme_grade_blocks"] += 1
    print(json.dumps(dict(sorted(stats.items())), indent=2))


if __name__ == "__main__":
    main()
