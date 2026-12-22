"""Check the labelled cycle construction and the marked-cycle identity."""
from collections import Counter
from fractions import Fraction
from itertools import permutations, product
from math import comb, factorial

from check_jumps import make, require


def partition(permutation):
    used = set()
    for label in range(len(permutation)):
        if label in used:
            continue
        cycle = []
        while label not in used:
            used.add(label)
            cycle.append(label)
            label = permutation[label]
        yield cycle


def rotate(cycle, weights):
    # Subtracting p from every increment does not change the rotations.
    total = sum(weights[i] for i in cycle)
    m = len(cycle)
    partial = [0]
    for label in cycle[:-1]:
        partial.append(partial[-1] + m*weights[label] - total)
    require(len(set(partial)) == m)
    pivot = partial.index(min(partial))
    return Fraction(total, m), cycle[pivot:] + cycle[:pivot]


def check(n):
    # A common large multiplier and small base-(n+1) digits give distinct
    # averages to disjoint label subsets. Signs use the original exact counts.
    scale = (n+1)**(n+3)
    rows = [Counter(w.q for w in (make(b) for b in product((0, 1), repeat=m))
                    if w.positive) for m in range(n+1)]
    total = 0
    for q in range(n+1):
        bits = [int(i < q) for i in range(n)]
        weights = [scale*bit + (n+1)**i for i, bit in enumerate(bits)]
        images = set()
        marked = Counter()
        for perm in permutations(range(n)):
            parts = sorted(rotate(cycle, weights) for cycle in partition(perm))
            require(len({slope for slope, _ in parts}) == len(parts))
            image = tuple(i for _, part in parts for i in part)
            require(image not in images)
            images.add(image)
            positive = all(3**sum(bits[i] for i in part) > 2**len(part) for _, part in parts)
            odds = 0
            path_positive = True
            for i, label in enumerate(image, 1):
                odds += bits[label]
                path_positive &= 3**odds > 2**i
            require(positive == path_positive)
            if positive:
                for _, part in parts:
                    marked[n-len(part)] += len(part)
        require(len(images) == factorial(n))
        total += len(images)
        for i in range(n):
            count = sum(c*comb(n-i, q-a) for a, c in rows[i].items()
                        if 0 <= q-a <= n-i and 3**(q-a) > 2**(n-i))
            require(marked[i] * comb(n, q) == factorial(n) * count)
    return total


if __name__ == "__main__":
    print("Labelled permutations across counts", sum(check(n) for n in range(1, 9)))
