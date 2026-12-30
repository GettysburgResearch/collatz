"""Exact finite checks for Zeros.md. Run with Python 3.10+."""

from fractions import Fraction as F


def shortcut(x: int) -> int:
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


def check_valley() -> None:
    t = 9
    row = [F() for _ in range(t + 1)]
    for x in range(1, 2**t + 1):
        y, q = x, 0
        for _ in range(t):
            q += y % 2
            y = shortcut(y)
        row[q] += F(1, x * x)
    assert row[4] < row[5] > row[6] < row[7] > row[8]
    print("t = 9 exact strict valley at k = 6")


def check_trit() -> None:
    bound = 120
    h, b, v = [F()], [F()], [F()]
    for n in range(1, 3 * bound + 1):
        trit = int(n % 3 == 2)
        h.append(h[-1] + F(1, n))
        b.append(b[-1] + F(6 * trit, 2 * n - 1) - F(1, n))
        v.append(v[-1] + F(3 * trit, n) - F(1, n + 1))
    error = F()
    for y in range(1, bound + 1):
        assert 2 * h[2 * y] - h[y] - h[3 * y] == b[3 * y]
        x = 2 * y - 1
        error += F(2, x * (3 * x + 1))
        assert v[3 * y] - b[3 * y] == 1 - F(1, 3 * y + 1) - error
    print(f"two exact trit identities through Y = {bound}")


if __name__ == "__main__":
    check_valley()
    check_trit()
