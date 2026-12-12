"""Exact finite checks for PROFILE and WIRES, with integer height windows.

The middle word is enumerated without a prefix.  For each nonempty
table it determines a unique join pair, then the compatible prefix
words are read by label.  We compare every reconstructed entry with
the ordinary iteration.  These checks do not test asymptotic claims.
"""

from collections import defaultdict
from functools import lru_cache
from itertools import product


def require(ok):
    if not ok:
        raise ValueError("tensor control failed")


def trajectory(x, n):
    states = [x]
    word = []
    for _ in range(n):
        b = x % 2
        word.append(b)
        x = (3**b * x + b) // 2
        states.append(x)
    return tuple(word), states


@lru_cache(None)
def data(length):
    table = {}
    seen = set()
    for word in product((0, 1), repeat=length):
        p, intercept = 0, 0
        for i, bit in enumerate(word):
            p += bit
            if bit:
                intercept = 3 * intercept + (1 << i)
        require((p, intercept) not in seen)
        seen.add((p, intercept))
        label = (intercept * pow(1 << length, -1, 3**p)) % 3**p
        table[word] = p, intercept, label
    return table


def check_words(n, j, h, low, high, ymax):
    k, mid, tail = n // 2, h - j, n - h
    direct, assembled = set(), set()
    for x in range(low, high + 1):
        w, states = trajectory(x, n)
        y = states[n]
        p2 = sum(w[j:h])
        if sum(w) != k or y > ymax or states[h] > 3**p2:
            continue
        d = data(j)[w[:j]][2]
        require(states[j] % 3**sum(w[:j]) == d)
        direct.add((x, w, y))

    prefixes = defaultdict(list)
    for u, (p, C, d) in data(j).items():
        prefixes[p, d].append((u, C))
    tables, pairs = 0, 0
    for y in range(1, ymax + 1):
        suffix = {}
        for t, (p, C, label) in data(tail).items():
            if y % 3**p != label:
                continue
            z = ((y << tail) - C) // 3**p
            require(z > 0 and z not in suffix)
            suffix[z] = (t, p)
        for v, (p2, C2, label2) in data(mid).items():
            z = label2 or 3**p2
            if z not in suffix:
                continue
            t, p3 = suffix[z]
            p1 = k - p2 - p3
            if p1 < 0 or p1 > j:
                continue
            z1, rem = divmod((z << mid) - C2, 3**p2)
            require(z1 > 0 and rem == 0)
            d = z1 % 3**p1
            require(((z << mid) - C2 - 3**p2 * d) % 3**(p1 + p2) == 0)
            tables += 1
            for u, C1 in prefixes[p1, d]:
                x, rem = divmod((z1 << j) - C1, 3**p1)
                require(x > 0 and rem == 0)
                pairs += 1
                if low <= x <= high:
                    assembled.add((x, u + v + t, y))
    require(assembled == direct and len(direct) >= 2)
    return tables, pairs, len(direct)


def check_projection():
    # For every graph on a 2 by 3 grid, the successive first-owner
    # projections of a full set of shifts have disjoint images and
    # recover the entire product of wires.
    vertices = list(product(range(2), range(3)))
    tested = 0
    for mask in range(1, 1 << len(vertices)):
        graph = {pair for i, pair in enumerate(vertices) if (mask >> i) & 1}
        projected = defaultdict(int)
        used = set()
        for row, col in vertices:
            shifted = {((i + row) % 2, (j + col) % 3) for i, j in graph}
            keep = shifted - used
            for i, j in keep:
                projected[i, (i, j), j] += 1
            used |= keep
        require(projected == {(i, (i, j), j): 1 for i, j in vertices})
        tested += 1
    return tested


if __name__ == "__main__":
    cases = [(12, 1, 8, 1, 180, 9), (16, 2, 12, 2, 398, 12),
             (18, 2, 13, 5, 631, 12), (18, 1, 9, 11, 919, 18)]
    print("Middle tables, compatible triples, retained entries")
    for case in cases:
        print(case, check_words(*case))
    print("Graphs tested", check_projection())
