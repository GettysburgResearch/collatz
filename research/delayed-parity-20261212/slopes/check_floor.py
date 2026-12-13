"""Finite controls for the translated intervals and the record argument."""

from collections import defaultdict
from fractions import Fraction as Q


def require(condition, context):
    if not condition:
        raise ArithmeticError(context)


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def grades(x, n):
    q = [0]
    for _ in range(n):
        q.append(q[-1] + x % 2)
        x = step(x)
    return q


def padding():
    rows = kept = classes = 0
    for k in range(3, 11):
        n = k + 2
        for length in range(1, 5):
            for start in (1, (1 << k) + 11, 100003):
                modulus = 3 ** length
                inverse = pow(1 << n, -1, modulus)
                groups = defaultdict(list)
                for z in range(start, start + (1 << k)):
                    a = (-z - 1) * inverse % modulus
                    w = z + (a << n)
                    x = ((w + 1) // modulus << length) - 1
                    groups[z % modulus].append((x, a))
                    q = grades(z, n)
                    p = grades(x, n + length)
                    require(p[:length + 1] == list(range(length + 1)), z)
                    require(p[length:] == [length + j for j in q], z)
                    rows += 1
                    # Test a buffer worth length minus one odd steps.
                    if all(3 ** (j + length - 1) >= 2 ** (i + length - 1)
                           for i, j in enumerate(q)):
                        kept += 1
                        require(all(3 ** j > 2 ** i for i, j in enumerate(p) if i),
                                ("strict", z, length))
                for group in groups.values():
                    xs, offsets = zip(*group)
                    require(len(set(xs)) == len(xs) and len(set(offsets)) == 1,
                            ("class", group))
                    require((max(xs) - min(xs)) * modulus < 1 << (k + length),
                            ("span", group))
                    classes += 1
    return rows, kept, classes


def record_cells():
    # Enter the entire legal preimage tree at each fixed date.
    cells = cuts = 0
    for beta in (Q(3, 5), Q(5, 8)):
        for y in range(1, 50):
            ancestors = {y}
            last = {}
            for t in range(13):
                by_grade = defaultdict(set)
                for x in ancestors:
                    q = grades(x, t)
                    d = [beta * i - j for i, j in enumerate(q)]
                    cut = d.index(max(d))
                    if cut == t:
                        by_grade[q[-1]].add(x)
                    z = x
                    for _ in range(cut):
                        z = step(z)
                    start = z
                    correction = Q(0)
                    grade = 0
                    for i in range(t - cut):
                        require(grade >= beta * i, ("barrier", x, t))
                        if z % 2:
                            grade += 1
                            correction += Q(1 << i, 3 ** grade)
                        z = step(z)
                    r = t - cut
                    require(z == y and grade >= beta * r, ("terminal", x, t))
                    require(start + correction == Q(2 ** r * y, 3 ** grade),
                            ("correction", x, t))
                    cuts += 1
                if t:
                    for q in range(t + 1):
                        even = last.get(q, set())
                        odd = last.get(q - 1, set())
                        discrepancy = sum(3 * (x % 3 == 2) - 1 for x in odd)
                        require(3 * len(by_grade[q]) <= 3 * len(even) + len(odd) + discrepancy,
                                ("prepend", y, t, q))
                        cells += 1
                last = by_grade
                ancestors = ({2 * x for x in ancestors}
                             | {(2 * x - 1) // 3 for x in ancestors if x % 3 == 2})
    return cells, cuts


def translated_crossings():
    rows = crossed = groups = 0
    for k in range(3, 11):
        width = 1 << k
        barrier = 1 << max(1, k // 4)
        for start in (1, (1 << 200) - width // 2, 3 ** 500, 2 ** 1000 - 1):
            endpoints = defaultdict(list)
            for z in range(start, start + width):
                rows += 1
                x = z
                q = 0
                for j in range(1, 2 * k + 1):
                    q += x % 2
                    x = step(x)
                    if (1 << j) > barrier * 3 ** q:
                        crossed += 1
                        require((1 << j) <= 2 * barrier * 3 ** q, ("overshoot", z))
                        require(0 <= (x << j) - z * 3 ** q <= j << (j - 1),
                                ("translated", z, x))
                        endpoints[j].append((q, x))
                        break
            for j, row in endpoints.items():
                grades_at_j, states = zip(*row)
                require(len(set(grades_at_j)) == 1, ("grade", j))
                require((max(states) - min(states) - j) * barrier <= width,
                        ("width", j))
                groups += 1
    require(0 < crossed < rows, "crossing coverage")
    return rows, crossed, groups


if __name__ == "__main__":
    print("padding rows, retained, residue classes", padding())
    print("record cells, trajectory cuts", record_cells())
    print("translated rows, crossings, groups", translated_crossings())
