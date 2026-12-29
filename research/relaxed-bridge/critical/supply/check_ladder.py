"""Finite checks for Ladder.md. No external dependencies."""

from collections import Counter
from itertools import accumulate, combinations


def above_root(p, q):
    """Compare p/q with the entropy threshold using only integers."""
    return p**p > 3**q * q**q * (p - q) ** (p - q)


assert not above_root(1641, 1000) and above_root(1642, 1000)
for i in range(1, 14):
    assert 1641 * i // 1000 == 1642 * i // 1000


def top(n):
    return 1641 * n // 1000 + 1


def excess(word):
    return [1000 * u - 1641 * i for i, u in enumerate(accumulate(word), 1)]


def ladder(word):
    values = excess(word)
    return values[-1] > 0 and min(values) == values[-1]


def check_factorization(word):
    """Factor a finite positive path at successive future minima."""
    v = excess(word)
    if min(v) <= 0:
        return
    start = 0
    while start < len(word):
        end = min(range(start, len(word)), key=v.__getitem__) + 1
        block = word[start:end]
        assert ladder(block)
        reverse_v = excess(block[::-1])
        assert reverse_v[-1] > 0 and all(t < 0 for t in reverse_v[:-1])
        start = end


def words(n, total):
    for cuts in combinations(range(1, total), n - 1):
        yield tuple(y - x for x, y in zip((0,) + cuts, cuts + (total,)))


def code(word):
    modulus = 3 ** len(word)
    z = 0
    for g in reversed(word):
        z = (1 + 3 * z) * pow(2, -g, modulus) % modulus
    return z


def check(n):
    balanced = Counter()
    extended = Counter()
    for word in words(n, top(n)):
        if min(excess(word)) < 0:
            continue
        y = code(word)
        balanced[y] += 1
        tail = word + (1, 1)
        new = (3,) + tail
        assert ladder(new)
        assert code(tail) % (3**n) == y
        assert code(new) == (1 + 3 * code(tail)) * pow(8, -1, 3 ** (n + 3)) % (3 ** (n + 3))
        extended[code(new)] += 1
    maximum = max(balanced.values())
    assert 9 * max(extended.values()) >= maximum

    for k in range(5):
        first = Counter()
        for word in words(n, top(n) + k):
            check_factorization(word)
            if not ladder(word):
                continue
            shorter = (word[0] - k,) + word[1:]
            assert shorter[0] > 0 and min(excess(shorter)) > 0
            y = code(word)
            z = 2**k * y % (3**n)
            assert code(shorter) == z
            first[y] += 1
            assert first[y] <= balanced[z]


if __name__ == "__main__":
    for length in range(1, 10):
        check(length)
    print("Ladder checks passed through length 9.")
