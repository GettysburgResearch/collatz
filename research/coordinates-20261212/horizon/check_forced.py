"""Finite arithmetic checks for ALL.md with both fixed denominations.

Use direct digit maps and separately compute all scaled phases, labels
and discrepancies. Only the last check on digit masks uses floating point.
The countable gap alphabet is restricted here to total pair length at most 5.
"""

from itertools import product
from math import cos, pi


def require(test: bool) -> None:
    if not test:
        raise ArithmeticError("forced gap test failed")


def center(value: int, modulus: int) -> int:
    z = value % modulus
    return z if 2 * z <= modulus else z - modulus


def digits(d: int, t: int) -> tuple[int, ...]:
    if d == 2:
        return ((0,), (1, 2), (5,))[t]
    return tuple(2**j + 3 for j in range(1, t))


def direct_digit_values(d: int, clocks: tuple[int, ...]) -> list[int]:
    """Apply the original bit or gap rule letter by letter."""
    modulus = d ** (2 * len(clocks))
    values = [0]
    for t in clocks:  # already reversed
        new = []
        for x in values:
            if d == 2:
                for first in range(2):
                    second = t - first
                    if second in (0, 1):
                        y = (second + 2 * x) * pow(3, -second, modulus) % modulus
                        z = (first + 2 * y) * pow(3, -first, modulus) % modulus
                        new.append(z)
            else:
                for first in range(1, t):
                    y = (1 + 3 * x) * pow(2, first - t, modulus) % modulus
                    z = (1 + 3 * y) * pow(2, -first, modulus) % modulus
                    new.append(z)
        values = new
    return sorted(values)


def test(d: int, n: int) -> None:
    base, Q, alphabet = (3, 4, range(3)) if d == 2 else (2, 9, range(2, 6))
    N = Q**n
    paths = forced = side = tests = 0
    for clocks in product(alphabet, repeat=n):
        values = [0]
        for t in clocks:
            values = [
                (v + Q * x) * pow(base, -t, N) % N
                for x in values for v in digits(d, t)
            ]
        require(sorted(values) == direct_digit_values(d, clocks))
        for k in range(1, N):
            if k % Q == 0:
                continue
            paths += 1
            scaled = k * pow(base, -sum(clocks), N) % N
            labels = []
            deltas = []
            Y = 0
            for i, t in enumerate(clocks):
                deltas.append((scaled - Y) // (Q**i))
                require(Y + deltas[-1] * Q**i == scaled)
                scaled *= base**t
                y = center(scaled, Q ** (i + 1))
                label = (y - base**t * Y) // (Q**i)
                require(y == base**t * Y + label * Q**i)
                labels.append(label)
                if deltas[i] % Q:
                    forced += 1
                    require(label != 0)
                else:
                    require((label == 0) == (-Q ** (i+1) < 2 * base**t * Y <= Q ** (i+1)))
                    side += int(label != 0)
                if (d, t) in ((2, 1), (3, 3)):
                    m = 3 if d == 2 else 4
                    gap = 1 if d == 2 else 2
                    phase = gap * y * pow(base, -t, Q ** (i+1)) % Q ** (i+1)
                    exact_mask = abs(cos(pi * phase / Q ** (i+1)))
                    bound = cos(pi * abs(y) / (m * Q ** (i+1)))
                    require(exact_mask <= bound + 1e-12)
                Y = y
            require(Y % N == k)
            deltas.append((scaled - Y) // N)
            for j in range(n):
                require(Q * deltas[j+1] == base**clocks[j] * deltas[j] - labels[j])
                if deltas[j] % Q == 0:
                    continue
                for s in range(j, -1, -1):
                    if s < j and labels[s] != 0:
                        break
                    w, rem = divmod(deltas[s], Q ** (j-s))
                    require(rem == 0 and w % Q != 0)
                    require(base ** sum(clocks[s:j]) * w == deltas[j])
                    for P in range(1, n-j+1):
                        rhs = sum(
                            labels[j+l] * Q**l * pow(base, -sum(clocks[j:j+l+1]), Q**P)
                            for l in range(P)
                        )
                        require((deltas[j] - rhs) % (Q**P) == 0)
                        tests += 1
    print(f"d={d}, {paths} paths, {forced} forced jumps, {side} side exits, {tests} gap tests")


if __name__ == "__main__":
    test(2, 4)
    test(3, 3)
