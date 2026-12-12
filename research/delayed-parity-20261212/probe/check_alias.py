"""Counted mergers on four arms compared with a folded triple."""


def first(left, right, grade, stop):
    for t in range(stop + 1):
        if grade == 0 and left == right:
            return t
        a, b = left % 2, right % 2
        grade += b - a
        left = ((1 + 2 * a) * left + a) // 2
        right = ((1 + 2 * b) * right + b) // 2
    return None


def main():
    cases = mergers = 0
    for m in range(1, 12):
        shift = 3 ** (2**m)
        assert shift % (2**m) == 1
        for r in range(1, 4):
            a = 3**r
            for x in range(2**m):
                y = a * x
                z = a * y
                folded = first(y, z, r, m)
                actual = first(shift * y, shift * z, r, m)
                assert folded == actual
                cases += 1
                mergers += folded is not None

    x = 209
    assert first(x, 9*x, 2, 17) == 17
    assert first(x, 3*x, 1, 17) is None
    assert first(3*x, 9*x, 1, 17) is None
    print("alias checks", cases, "with mergers", mergers, "outer-only example", x)


if __name__ == "__main__":
    main()
