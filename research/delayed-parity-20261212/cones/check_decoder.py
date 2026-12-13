"""Finite arithmetic controls for DECODER.md, independent of mixing."""

from check_ranks import output, representations


def require(condition):
    if not condition:
        raise AssertionError


def signed_shifts(depth, cap, a, b):
    """Test exact dyadic competitors in a finite box, including d < 0."""
    unit = 1 << (depth + cap)
    v = output(depth, cap, (a, b))
    tested = matched = others = 0
    for d in range(-7, 6):
        for x in range(1, 32, 2):
            shift, rem = divmod((v-(x+1)*unit) << (d+7), 128)
            require(rem == 0)
            for u in range(1, 32, 2):
                target = (u+1)*unit + shift
                actual = representations(target, depth, cap)
                for w in actual:
                    require(output(depth, cap, w) == target)
                if d == 0 and x == u:
                    require(actual == [(a, b-1, b-1), (a, b)])
                    matched += 1
                else:
                    others += int(bool(actual))
                tested += 1
    return tested, matched, others


def one_extra():
    """One isolated extra does not by itself force the correct date."""
    # u=1, x=127 and d=-6 give m=0 in (7).
    for a in range(12, 28):
        gains = output(32, 15, (a,))
        wrong = output(32, 15, (a-12,)*6 + (a-11,)*2
                       + (a-10,)*2 + (a-8,)*2 + (a-6,))
        require(gains == 64*wrong)


def clocks():
    """Check the exact ratio and the lower growth factor on raw paths."""
    tested = 0
    for u in range(1, 1000, 2):
        y, grade = u, 0
        for t in range(1, 130):
            prev = y
            bit = y % 2
            y = (3**bit*y+bit)//2
            grade += bit
            require(3*y <= 2*3**bit*prev <= 4*y)
            require(u*3**grade <= y << t)
            tested += 1
    return tested


if __name__ == "__main__":
    one_extra()
    for args, collisions in [((48, 13, 16, 32), 1), ((64, 14, 21, 42), 0)]:
        result = signed_shifts(*args)
        require(result == (3328, 16, collisions))
        print("depth, candidates, matches, other collisions", args[0], *result)
    print("single-extra identities", 16)
    print("raw ratio steps", clocks())
