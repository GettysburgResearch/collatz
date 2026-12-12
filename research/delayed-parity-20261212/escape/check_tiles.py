"""Checks the graph compression in COMPLEXITY and the tile recursions.

These finite checks do not implement the Subspace Theorem.
"""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import prod
from random import Random


def require(test, value):
    if not test:
        raise ArithmeticError(value)


def walk(tape, k):
    vertices = [tape[i:i + k] for i in range(len(tape) - k + 1)]
    out = defaultdict(set)
    for left, right in zip(vertices, vertices[1:]):
        out[left].add(right)
    special = {v for v in set(vertices) if len(out[v]) != 1}
    special.update((vertices[0], vertices[-1]))
    cuts = [i for i, v in enumerate(vertices) if v in special]
    roads = [tape[a:b] for a, b in zip(cuts, cuts[1:])]
    require(len(set(roads)) <= 2 * len(special), (tape, k))
    require(max(map(len, roads)) <= len(set(vertices)) + 1, (tape, k))
    cutoff = k // 4
    chunks = []
    left = 0
    while left < len(roads):
        right = left + 1
        while right < len(roads) and cuts[right + 1] - cuts[left] <= cutoff:
            right += 1
        chunks.append((left, right))
        left = right
    for (l, _), (_, r) in zip(chunks, chunks[1:]):
        require(cuts[r] - cuts[l] > cutoff, (tape, k))
    pieces = []
    powers = 0
    for l, r in chunks:
        i = l
        used = 0

        def emit(a, b, h=1):
            if a == b:
                return
            require(0 < b - a <= len(special) + 1, (a, b, tape, k))
            pieces.append((tape[cuts[a]:cuts[b]], h))

        while i < r:
            before = len(pieces)
            first = {}
            for j in range(i, r + 1):
                v = vertices[cuts[j]]
                if v in first:
                    f = first[v]
                    p = max(b for b in range(j, r + 1) if vertices[cuts[b]] == v)
                    d = cuts[j] - cuts[f]
                    h, rem = divmod(cuts[p] - cuts[f], d)
                    require(rem == 0, (tape, k, i, f, j, p))
                    require(tape[cuts[f]:cuts[p]] == tape[cuts[f]:cuts[j]] * h,
                            (tape, k, i, f, j, p))
                    if h > 1:
                        powers += 1
                    emit(i, f)
                    emit(f, j, h)
                    emit(p, min(p + 1, r))
                    i = p + 1
                    break
                first[v] = j
            else:
                emit(i, r)
                i = r
            used += len(pieces) - before
        require(used <= 3 * len(special) + 1, (tape, k, used))
    require(''.join(w * h for w, h in pieces) == tape[:-k], (tape, k))
    return powers


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def identity(x, sizes):
    start = x
    states = [x]
    centers, words, offsets = [], [], []
    for size in sizes:
        word = []
        for _ in range(size):
            word.append(x % 2)
            x = step(x)
        length = next(k for k in range(1, size + 1)
                      if size % k == 0 and word == word[:k] * (size // k))
        C = 0
        for i, e in enumerate(word[:length]):
            C = 3**e * C + 2**i * e
        centers.append(Fraction(C, 2**length - 3**sum(word[:length])))
        words.append(word)
        offsets.append(Fraction(2**size, 3**sum(word)))
        states.append(x)
    D = prod(c.denominator for c in centers)
    V, total = Fraction(1), Fraction(D * start)
    for i, (c, offset) in enumerate(zip(centers, offsets)):
        new_V = V * offset
        total += (new_V - V) * D * c
        require(total == new_V * D * states[i + 1], (start, sizes, i))
        V = new_V
    return sum(1 for w in words if len(set(w)) == 1 and len(w) > 1)


def main():
    counts = Counter()
    for bits in product('01', repeat=12):
        tape = ''.join(bits)
        for k in (4, 6, 8):
            counts['proper powers'] += walk(tape, k)
            counts['walks'] += 1
    rng = Random(615914)
    for _ in range(300):
        tape = ''.join(''.join(rng.choices('01', k=rng.randint(1, 6)))
                       * rng.randint(2, 30) for _ in range(15))
        k = min(len(tape) - 1, rng.randint(8, 80))
        counts['proper powers'] += walk(tape, k)
        counts['walks'] += 1
    for x in range(1, 2049):
        sizes = [rng.randint(1, 8) for _ in range(8)]
        counts['constant runs'] += identity(x, sizes)
        counts['endpoint equalities'] += len(sizes)
    for key, value in sorted(counts.items()):
        print(key, value)


if __name__ == '__main__':
    main()
