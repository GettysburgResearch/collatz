"""Check all actual inverse sources in sample neighborhoods of 9u."""

def vfree(value, prime):
    while value % prime == 0:
        value //= prime
    return value


def launch(depth):
    two, three = 2 ** (depth + 1), 3 ** (4 * depth + 10)
    a = -pow(9, -1, two) % two
    b = pow(8, -1, three)
    return a + two * ((b - a) * pow(two, -1, three) % three) + two * three


def examine(depth):
    u = launch(depth)
    x = 9 * u
    visited = set()
    for _ in range(depth + 1):
        assert x % 2
        level = {x}
        for steps in range(depth + 1):
            visited.update(level)
            if steps < depth:
                level = {2 * v for v in level} | {
                    (2 * v - 1) // 3 for v in level if v % 3 == 2
                }
        x = (3 * x + 1) // 2
    for y in visited:
        odd = vfree(y, 2)
        core = vfree(odd, 3)
        if 17 * y < 144 * u - 1 or (y % 3 == 0 and y < 9 * u):
            raise ValueError((depth, y, "numerical bound"))
        if core < u or (core == u and odd != 9 * u):
            raise ValueError((depth, y, "core bound"))
    return len(visited)


if __name__ == "__main__":
    for depth in (1, 3, 8, 16, 24):
        print(depth, examine(depth), "distinct positive sources")
