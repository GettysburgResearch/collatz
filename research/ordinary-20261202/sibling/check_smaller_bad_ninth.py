"""Exact affine thresholds and native merger controls."""
from fractions import Fraction as F


def require(test, explanation):
    if not test:
        raise ValueError(explanation)


def linear_lt(left, right):
    a, b = left
    c, d = right
    require(a <= c and 11 * a + b < 11 * c + d, "strict affine bound")


def times(k, h, point):
    a, b = point
    return k * a, k * b + h


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def run(n):
    m = ((n + 1) & -(n + 1)).bit_length() - 1
    y = n
    for _ in range(m):
        require(y % 2 == 1, "native word lost an odd input")
        y = step(y)
    require(y % 2 == 0, "native odd run continued")
    return m, step(y)


def main():
    b = (F(81, 64), F(5, 64))
    w = times(F(81, 16), F(1, 16), b)
    linear_lt(w, (8, -1))
    fractions = ((27, 7, 32, 2187, 583), (243, 83, 256, 19683, 6527))
    for k, h, d, an, cn in fractions:
        a = times(F(k, d), F(h, d), b)
        require(a == (F(an, 64*d), F(cn, 64*d)), "published coefficients")
        linear_lt(a, b)
        linear_lt(times(3, 0, a), (4, -1))
        y = times(4, -1, a)
        linear_lt(y, (8, -1))
        linear_lt(times(3, 1, y), (16, -4))
        linear_lt(times(F(9, 2), F(-1, 2), a), (8, -1))

    for b in range(11, 32768, 16):
        m, y = run((9 * b - 1) // 2)
        require(m == 1 and y == (27 * b - 1) // 8 and y % 2, "first arm")
        m, nxt = run(y)
        require((m == 2 and nxt % 2 == 1) == (b % 128 == 27), "first continuation")
    for b in range(31, 32768, 32):
        m, w = run((9 * b - 1) // 2)
        require(m == 2 and w == (81 * b + 1) // 16 and w % 2, "second arm")
        m, y = run(w)
        if m == 1 and y % 2:
            require(y == (243 * b + 19) // 64, "second length-one launch")
    print("Two strict cofactor descents and all displayed native identities verified.")


if __name__ == "__main__":
    main()
