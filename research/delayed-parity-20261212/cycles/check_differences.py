"""Finite positive examples for DIFFERENCES §4. No irrationality input."""

from itertools import combinations


def require(condition):
    if not condition:
        raise AssertionError("invalid finite witness")


def build(q, p, k):
    # The exact inequalities defining k in the construction.
    for n, should_fit in ((k, True), (k + 1, False)):
        r = pow(3, 10 * n * q)
        require(((1 << (10 * n * p - 1)) <= r <= (1 << (10 * n * p + 1)))
                == should_fit)

    t = k * q
    s = 1 << (4 * t)
    clock = [i * p // q for i in range(t + 1)]
    word = [v - u for u, v in zip(clock, clock[1:])]
    require(min(word) >= 1 and word == word[:q] * k)
    # 3^t y_0 + c = 2^A times an odd integer.
    c = 0
    for a in clock[:-1]:
        c = 3 * c + (1 << a)
    modulus = 1 << (clock[-1] + 1)
    residue = ((modulus // 2 - c) * pow(3, -t, modulus)) % modulus
    lower = (13 * s + 9) // 10
    start = lower + (residue - lower) % modulus
    require(13 * s <= 10 * start <= 14 * s)
    states = [start]
    for a in word:
        value, remainder = divmod(3 * states[-1] + 1, 1 << a)
        require(remainder == 0 and value % 2 == 1)
        states.append(value)
    require(all(s <= v < 4 * s and v % 2 for v in states))
    require(len(set(states)) == len(states))

    # It suffices to remove the repeated twos. No factorization is used.
    divisibility = 1 << (t // 2)
    require((8 * s // divisibility) ** 10 <= s ** 9)
    row = pairs = fixed = 0
    for offset in range(q):
        for i, j in combinations(range(offset, t // 2 + 1, q), 2):
            require((states[j] - states[i]) % divisibility == 0)
            row += int(i == 0)
            pairs += 1
            fixed += int(j - i == q)
    require(row == k // 2 and fixed == t // 2 - q + 1)
    return 4 * t, row, pairs, fixed


if __name__ == "__main__":
    for example in ((12, 19, 5), (41, 65, 6), (53, 84, 33)):
        print("q, H, row, unordered pairs, at shift q", example[0], *build(*example))
