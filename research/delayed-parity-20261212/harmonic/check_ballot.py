"""Exact finite controls for BALLOT.md, at threshold 9/16."""
from itertools import product

from check_current import require, step


def test_words(n):
    count = 0
    for word in product((0, 1), repeat=n):
        v = [0]
        for bit in word:
            v.append(v[-1] + 16 * bit - 9)
        low = v[-1]
        for j in reversed(range(n)):
            keep = all(v[i] > v[j] for i in range(j + 1, n + 1))
            new = min(v[j], low)
            require(0 <= low - new <= 7)
            require(keep == (low > new))
            count += 1
            low = new
    return count


def test_period(n):
    words = {0: 1}
    for _ in range(n):
        new = {}
        for height, count in words.items():
            for change in [-9, 7]:
                h = height + change
                if h > 0:
                    new[h] = new.get(h, 0) + count
        words = new
    successes = 0
    for x in range(1 << n, 2 << n):
        height = 0
        for _ in range(n):
            height += 16 * (x & 1) - 9
            if height <= 0:
                break
            x = step(x)
        else:
            successes += 1
    require(successes == sum(words.values()))
    return 1 << n


if __name__ == '__main__':
    print("Finite future minima:", test_words(12))
    print("Parity period checks:", sum(test_period(n) for n in range(1, 16)))
