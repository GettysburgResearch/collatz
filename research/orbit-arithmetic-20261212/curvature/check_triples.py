"""Exact finite tests of TripleEnergy.lean and TRIPLE_ENERGY.md."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from random import Random


def energy(words):
    sums = Counter(tuple(a+b+c for a, b, c in zip(*t))
                   for t in product(words, repeat=3))
    return Fraction(sum(n*n for n in sums.values()), len(words)**6)


def log3_ceil(n):
    k = 0
    while 3**k < n:
        k += 1
    return k


def window(x, floor):
    n = log3_ceil(32 * floor)
    labels, windings, tags = [], [], []
    for j in range(n+1):
        if not floor <= x < 4 * floor:
            return None
        tag = 2 if x < 2 * floor else 1
        labels.append(x * tag)
        if j:
            b = previous_gap + previous_tag - tag
            assert b in (1, 2)
            assert labels[-1] * 2**b == 3 * labels[-2] + previous_tag
            if b == 1:
                assert previous_tag <= tag
            windings.append(b)
        if j == n:
            break
        tags.append(tag)
        previous_tag = tag
        x = 3*x + 1
        previous_gap = (x & -x).bit_length()-1
        x >>= previous_gap
    assert 2**sum(windings) >= 16 * floor
    return tuple(windings), tuple(tags), tuple(labels)


def main():
    rng = Random(1235)
    samples = 0
    for binary_count, triangle_count in ((1, 0), (0, 1), (1, 1), (2, 1), (0, 2), (3, 0)):
        alphabets = [[(0,), (1,)]]*binary_count + [[(0,0), (0,1), (1,1)]]*triangle_count
        words = [sum(w, ()) for w in product(*alphabets)]
        bound = Fraction(20, 64)**binary_count * Fraction(93,729)**triangle_count
        assert energy(words) == bound
        for _ in range(64):
            sample = rng.choices(words, k=rng.randrange(1,15))
            assert energy(sample) >= bound
            samples += 1
    groups = defaultdict(list)
    for floor in range(40, 900, 4):
        for x in range(floor+1, 4*floor, 2):
            w = window(x, floor)
            if w is not None:
                b, c, y = w
                groups[floor, b].append((c, y))
    total = 0
    for (floor, b), group in groups.items():
        by_tags = {}
        for a in product(group, repeat=3):
            tags = tuple(sum(data) for data in zip(*(x[0] for x in a)))
            labels = tuple(sum(data) for data in zip(*(x[1] for x in a)))
            assert by_tags.setdefault(tags, labels) == labels
            total += 1
    assert total and groups
    print(samples, "integer-weighted code tests;", len(groups),
          "physical classes;", total, "ordered triples tested")


if __name__ == "__main__":
    main()
