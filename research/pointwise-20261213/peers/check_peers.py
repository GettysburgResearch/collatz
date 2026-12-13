"""Exact local controls for peers/README.md. Uses only the standard library."""

from fractions import Fraction as F
from functools import lru_cache


def odd_steps(n, count):
    cost = 0
    for _ in range(count):
        t = 3 * n + 1
        cost += (t & -t).bit_length() - 1
        n = t // (t & -t)
    return n, cost


@lru_cache(None)
def cost(k, z):
    # Squared inverse gains at a specified depth, including all exponents.
    if k == 0:
        return F(1)
    if z % 3 == 0:
        return F(0)
    modulus = 3 ** (k - 1)
    period = 2 * modulus
    acc = F(0)
    for a in range(1, period + 1):
        t = (z << a) - 1
        if t % 3 == 0:
            acc += F(9, 4**a) * cost(k - 1, (t // 3) % modulus)
    return acc / (1 - F(1, 4**period))


def check_early(k, z, h):
    # Any strict crossing by depth k uses fewer than log_2(3^k)-h divisions.
    states = [(z, h)]
    for depth in range(1, k + 1):
        new = []
        for v, paid in states:
            a = 1
            while 2 ** (paid + a) < 3**k:
                t = (v << a) - 1
                if t % 3 == 0:
                    assert 2 ** (paid + a) >= 3**depth
                    new.append((t // 3, paid + a))
                a += 1
        states = new


def bound(k, root, H=8):
    modulus = 3**k
    assert sum(cost(k, z) for z in range(modulus)) == modulus
    assert 2 ** (H + 1) > F(3, 2) ** k
    total = F(0)
    for h in range(H + 1):
        for c in (range(1, 5 * (2**h - 1) + 1, 2) if h else (0,)):
            z = ((root << h) + c) % modulus
            check_early(k, z, h)
            total += cost(k, z) / 4**h
    return total + F(5, 2 * 2**H) + F(modulus, 3 * 4**H)


def check():
    for r, upper in [(1, 81), (3, 60), (127, 72)]:
        b = bound(4, r)
        assert b < F(upper, 100)
        print(f"mod 81, root {r}, failure bound {float(b):.8f} < {upper}/100")
    assert all(odd_steps(j, 120)[0] == 1 for j in range(1, 50000, 2))
    # For anchors 1 and 3, use (R+5)^2 <= 64.
    remainder = F(256, 3) * F(1, 2 * 50000)
    assert remainder + F(8, 3) * F(3, 4) ** (2 * (256 - 120)) < F(1, 1000)
    print("All odd seeds below 50000 reach one by 120 odd steps.")
    assert odd_steps(27, 8) == (91, 11)
    assert 2**12 < 3**8
    for length in range(1, 13):
        word = [1] * length + [2, 1]
        x = (1 << (sum(word) + 1)) - 1
        x = next(i for i in range(1, x + 1, 2)
                 if odd_steps(i, length)[1] == length
                 and odd_steps(i, length + 1)[1] == length + 2
                 and odd_steps(i, length + 2)[1] == length + 3)
        q, cost_x = odd_steps(x, len(word))
        assert odd_steps(2*x + 1, len(word)) == (q, cost_x + 1)
    print("Positive witness and first twelve initial run lengths pass.")


if __name__ == "__main__":
    check()
