"""Finite checks for Expansion (1), (2) and the scalar identity behind (4)."""

from fractions import Fraction as F
from functools import lru_cache
from math import comb


def odd_return(x):
    assert x > 0 and x % 2
    y = 3 * x + 1
    gap = (y & -y).bit_length() - 1
    return y >> gap, gap


def probabilities(s, n):
    # Compute the trit law by prepending a new letter, summing tails exactly.
    probabilities = [F(1)]
    for i in range(1, n + 1):
        modulus = 3**i
        period = 2 * modulus // 3
        result = [F(0)] * modulus
        for g in range(1, period + 1):
            multiplier = pow(2, -g, modulus)
            mass = F(2**s - 1, 2 ** (s * g)) / (1 - F(1, 2 ** (s * period)))
            for r, value in enumerate(probabilities):
                result[multiplier * (1 + 3 * r) % modulus] += mass * value
        assert sum(result) == 1
        probabilities = result
    return probabilities


@lru_cache(None)
def inverse(s, n, depth, residue, slack):
    # Read gaps from a given residue in the inverse direction.
    # Nonnegative slack tracks 4*S_i - 7*i for the restricted law.
    # A slack of 3*remaining means that every suffix can be used.
    remaining = n - depth
    if remaining == 0:
        return F(1)
    modulus = 3**remaining
    period = 2 * modulus // 3
    tail = max(1, (3 * (remaining - 1) - slack + 10) // 4)
    result = F(0)
    for g in range(1, tail + period):
        u = 2**g * residue - 1
        new_slack = min(slack + 4 * g - 7, 3 * (remaining - 1))
        if u % 3 or new_slack < 0:
            continue
        mass = F(3, 2**g) ** s
        if g >= tail:
            mass /= 1 - F(1, 2 ** (s * period))
        result += mass * inverse(
            s, n, depth + 1, (u // 3) % (modulus // 3), new_slack
        )
    return result


def record_sum(s, y, n):
    value = F(0)
    for d in range(n + 1):
        # Enumerate all inverse paths whose total allows a record.
        stack = [(y, (), 0)]
        while stack:
            x, gaps, total = stack.pop()
            if len(gaps) < d:
                for g in range(1, (7 * d - 1) // 4 - total + 1):
                    u = 2**g * x - 1
                    if u % 3 == 0:
                        stack.append((u // 3, (g,) + gaps, total + g))
                continue
            if any(4 * sum(gaps[:i]) >= 7 * i for i in range(1, d + 1)):
                continue
            z, w = x, F(1)
            for g in gaps:
                w *= F(3 * z, 3 * z + 1)
                z, check = odd_return(z)
                assert check == g
            assert z == y and w / x == F(3**d, y * 2**total)
            m = n - d
            value += (w / x) ** s * inverse(s, m, 0, x % 3**m, 0)
    return value


def coefficients(m, u, x):
    # Return U_m(u,x) directly by compositions of a prescribed total.
    count = 0
    stack = [(0, 0, x)]
    while stack:
        i, total, y = stack.pop()
        if i == m:
            count += int(total == u)
            continue
        for g in range(1, u - total + 1):
            v = (y << g) - 1
            if v % 3 == 0 and 4 * (total + g) >= 7 * (i + 1):
                stack.append((i + 1, total + g, v // 3))
    return F(count * 3**m, 2**u)


def clock_check(m, x, cutoff=12):
    # Check each coefficient of the convolution, with free last gaps.
    rows = [
        [coefficients(i, u, x) for u in range(cutoff + 1)]
        for i in range(m + 1)
    ]
    for u in range(cutoff + 1):
        value = F(0)
        for i in range(m + 1):
            for v in range(u + 1):
                j = rows[i][v]
                if i:
                    j -= sum(rows[i - 1][v - g] / 2**g for g in range(1, v + 1))
                r, a = m - i, u - v
                kernel = F(int(a == 0)) if not r else F(
                    comb(a - 1, r - 1) if a >= r else 0, 2**a
                )
                value += j * kernel
        assert value == rows[m][u]


def main():
    count = 0
    for n in range(5):
        for s in (1, 2, 3):
            r = F(3 * (2**s - 1), 3**s)
            law = probabilities(s, n)
            for y in range(1, 2 * 3**n, 2):
                expected = 3**n * law[y % 3**n] / r**n
                assert expected == inverse(s, n, 0, y % 3**n, 3 * n)
                assert expected / y**s == record_sum(s, y, n)
                count += 1
        for x in (1, 5, 11, 13, 27, 41):
            clock_check(n, x)
    print(f"Exact trit law and record tests passed at {count} output cells.")
    print("Clock convolution passed for 30 targets/depths, totals 0 through 12.")


if __name__ == "__main__":
    main()
