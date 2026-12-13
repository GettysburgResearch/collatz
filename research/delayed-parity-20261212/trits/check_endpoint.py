"""Finite controls for MASKS, BARRIER and ENDPOINT. No uniform estimates."""

from collections import defaultdict
from fractions import Fraction
from itertools import product


def require(value):
    if not value:
        raise AssertionError("trit endpoint identity failed")


def centered(x, n):
    """Numerator of the representative in (-1/2,1/2]."""
    y = x % n
    return y - n if 2 * y > n else y


def phase_cells():
    checks = 0
    for length in range(2, 9):
        m = 1 << length
        for word in product((0, 1), repeat=length):
            r = sum(word)
            q = 3**r
            # Include exact half-integers in both input and output cells.
            for n, num in [(31, 7), (2 * m, m - 1), (2 * q, 1), (59, -25)]:
                prev = centered(m * num, n)
                j = total = 0
                for i, bit in enumerate(word, 1):
                    j += bit
                    x = centered((3**j * num) << (length - i), n)
                    c = 2 * x - 3**bit * prev
                    require(c % n == 0 and abs(c) <= 3 * n)
                    if max(abs(x), abs(prev)) * 10 <= n:
                        require(c == 0)
                    total += (1 << (i - 1)) * 3**(r - j) * (c // n)
                    prev = x
                a = (m * num - centered(m * num, n)) // n
                b = (q * num - centered(q * num, n)) // n
                require(total == q * a - m * b)
                require((total * pow(q, -1, m) - a) % m == 0)
                checks += 1
    return checks


def recovery():
    checks = collisions = 0
    # Fixed L=2. Full lift strings, including the initial all-zero choice.
    m = 4
    for length in range(3, 6):
        for grades in product(range(3), repeat=length):
            qs = [3**r for r in grades]
            for n in (1, 2):
                if n >= length:
                    continue
                for first in (Fraction(0), Fraction(1, 7)):
                    prod_left = prod_right = 1
                    for q in qs[:n]:
                        prod_left *= q
                    for q in qs[n:]:
                        prod_right *= q
                    if m**(length - n) <= prod_left * prod_right:
                        continue
                    paths = [(first, ())]
                    for q in qs:
                        new = []
                        for x, labels in paths:
                            for k in range(q):
                                z = (m * x + k) / q
                                y = Fraction(centered(z.numerator, z.denominator),
                                             z.denominator)
                                a = q * y - m * x
                                require(a.denominator == 1)
                                new.append((y, labels + (int(a),)))
                        paths = new
                    require(len(paths) == prod_left * prod_right)
                    require(len(set(y for y, _ in paths)) == len(paths))
                    require(len(set(labels[n:] for _, labels in paths)) == len(paths))
                    checks += len(paths)
                    # Contrast what happens if the prescribed suffix is empty.
                    collisions += len(paths) - 1
    require(collisions > 0)
    return checks


def decomposition():
    words = entries = checks = 0
    # p=11/20, beta=3/5. The integer mass is 20^length times
    # the probability. Work at fixed length as well as fixed grade.
    weights = defaultdict(int)
    covered = defaultdict(int)
    classes = defaultdict(list)
    for t in range(1, 14):
        for tail in product((0, 1), repeat=t - 1):
            word = (1,) + tail
            k = sum(word)
            size = 3**k
            y = 0
            positions = [i for i, bit in enumerate(word) if bit]
            cuts = positions + [t]
            for bit in word:
                y = (3**bit * y + bit) * pow(2, -1, size) % size
            mass = 11**k * 9**(t - k)
            weights[t, k, y] += mass
            hits = 0
            for i in cuts:
                p = word[:i]
                w = word[i:]
                restricted = all(5 * sum(p[-j:]) <= 3 * j
                                 for j in range(1, len(p) + 1))
                root = all(5 * sum(w[:j]) >= 3 * j for j in range(1, len(w) + 1))
                if not (restricted and root):
                    continue
                x = y
                for bit in reversed(w):
                    x = 2 * x - bit
                    require(x % 3**bit == 0)
                    x //= 3**bit
                z = 0
                for bit in p:
                    z = (3**bit * z + bit) * pow(2, -1, size) % size
                require((x - z) % 3**sum(p) == 0)
                hits += 1
                covered[t, k, y] += mass
                checks += 1
            require(hits > 0)
            words += 1
            v = sum(2**pos * 3**(k - i - 1) for i, pos in enumerate(positions))
            classes[t, k, y].append(v)
    for key, mass in weights.items():
        require(covered[key] >= mass)
        entries += 1
    pairs = 0
    for (_, k, _), nums in classes.items():
        for a, b in zip(sorted(nums), sorted(nums)[1:]):
            require((b - a) % 3**k == 0 and (b - a) >= 3**k)
            pairs += 1
    return words, entries, checks, pairs


if __name__ == "__main__":
    words, entries, checks, pairs = decomposition()
    print(f"trit endpoint: {phase_cells()} phase codes, {recovery()} recovered lifts,"
          f" {words} words, {entries} cells, {checks} cuts, {pairs} spacings")
