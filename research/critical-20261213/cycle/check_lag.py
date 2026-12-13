"""Exercise the prefix chain on small rational cycles after clearing denominators."""

from itertools import product
from math import gcd


def odd_cycle(word):
    period = len(word)
    denominator = 2 ** sum(word) - 3**period
    if denominator <= 0:
        return None
    if any(word == word[i:] + word[:i] for i in range(1, period)):
        return None
    states = []
    for i in range(period):
        power, numerator = 1, 0
        for valuation in word[i:] + word[:i]:
            numerator = 3 * numerator + power
            power <<= valuation
        states.append(numerator)
    factor = gcd(denominator, states[0])
    return [x // factor for x in states], denominator // factor


def check(word):
    data = odd_cycle(word)
    if data is None:
        return 0
    states, addend = data
    p, total = len(word), sum(word)
    assert len(set(states)) == p
    heights = [0]
    for a in word[:-1]:
        heights.append(heights[-1] + total - a * p)
    heights = [h - min(heights) for h in heights]
    origin = heights.index(0)
    low = min(states)
    top = (2 ** (total + 1) - 3**p) * low
    n = ((top - 1) // 3**p).bit_length()
    general = 1 + sum(t - t * p // total for t in range(n))
    narrow = 1 + sum((t * p + max(heights)) // total - t * p // total
                     for t in range(n))

    for r in range(1, p):
        b = min(sum((word + word)[i:i+r]) for i in range(p))
        m = r * total - p * b
        assert m > 0
        length = (p + m - 1) // m
        assert length <= min(general, narrow)
        previous = None
        for j in range(length):
            i = (origin + j * r) % p
            assert heights[i] == j * m
            assert low <= states[i] < low + 2**n
            value, ones = states[i], 0
            counts = []
            for t in range(n):
                ones += value % 2
                value = (3 * value + addend) // 2 if value % 2 else value // 2
                assert 1 + t * p // total <= ones <= 1 + (t * p + max(heights)) // total
                counts.append(ones)
            if previous is not None:
                assert sum(counts) < sum(previous)
                assert all(a <= b for a, b in zip(counts, previous))
            previous = counts
    return 1


if __name__ == "__main__":
    for size in range(2, 10):
        count = sum(check(w) for w in product(range(1, 4), repeat=size))
        print(f"Odd period {size}: {count} rooted words checked.")
