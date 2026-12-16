"""Check two sparse-window coincidences by integer arithmetic."""

from itertools import combinations
from math import isqrt


def odd_step(x):
    assert x > 0 and x % 2 == 1
    y = 3 * x + 1
    a = (y & -y).bit_length() - 1
    return y >> a, a


def path(x, length):
    states = [x]
    gaps = []
    for _ in range(length):
        y, a = odd_step(states[-1])
        states.append(y)
        gaps.append(a)
    return states, gaps


def carry(positions):
    value = 0
    for position in positions:
        value = 3 * value + (1 << position)
    return value


def first_square_collision():
    # Enumerate all pairs with equal word length and total clock, through 11.
    # Exact cross-product test. No residue prefilters.
    for clock in range(1, 12):
        for length in range(1, clock + 1):
            seen = []
            for inner in combinations(range(1, clock), length - 1):
                word = (0,) + inner
                c = carry(word)
                for other, d in seen:
                    if c != d and isqrt(c * d) ** 2 == c * d:
                        return clock, length, other, word, d, c
                seen.append((word, c))
    raise AssertionError("no collision")


def two_paths(repeats):
    u = (0, 3, 4)
    v = (0, 4, 6)
    assert carry(u) == 7**2
    assert carry(v) == 11**2
    accumulated = sum(
        3 ** (3 * (repeats - 1 - j)) * 2 ** (7 * j)
        for j in range(repeats)
    )
    modulus = 1 << (7 * repeats + 1)
    d0 = ((modulus // 2 - accumulated)
          * pow(3, -3 * repeats, modulus)) % modulus
    # Choose a large positive lift prime to three.
    d0 += modulus**2
    if d0 % 3 == 0:
        d0 += modulus
    x, xgaps = path(d0 * 7**2, 3 * repeats)
    y, ygaps = path(d0 * 11**2, 3 * repeats)
    assert len(set(x)) == len(x)
    assert len(set(y)) == len(y)
    assert xgaps == [3, 1, 3] * repeats
    assert ygaps == [4, 2, 1] * repeats
    d = d0
    for i in range(repeats + 1):
        assert x[3 * i] == 7**2 * d
        assert y[3 * i] == 11**2 * d
        if i != repeats:
            d, remainder = divmod(3**3 * d + 1, 2**7)
            assert remainder == 0 and d % 2 == 1
    return d0.bit_length()


if __name__ == "__main__":
    states, gaps = path(245, 4)
    assert states == [245, 23, 35, 53, 5] and gaps == [5, 1, 1, 5]
    assert states[0] * states[4] == states[2] ** 2
    print("One path", states, gaps)
    print("First collision by total clock, length, enumeration",
          first_square_collision())
    for n in (1, 2, 10, 100):
        print("Two paths", n, "blocks with", two_paths(n), "bits in D0")
