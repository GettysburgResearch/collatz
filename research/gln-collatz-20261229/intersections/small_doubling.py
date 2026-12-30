"""SmallDoubling.md. Exhaust toy laws, then construct blocks with exact first moments.

Python 3.10+, standard library. No result in the note depends on this script.
"""
from collections import Counter
from itertools import combinations, product
from math import log, log2


def entropy(outcomes):
    c = Counter(outcomes)
    n = c.total()
    return log2(n) - sum(t * log2(t) for t in c.values()) / n


def parity(x, n):
    w = []
    for _ in range(n):
        e = x & 1
        w.append(e)
        x = (3 ** e * x + e) // 2
    return tuple(w)


def residue(w):
    modulus = 1 << len(w)
    offset, q = 0, 0
    for i, e in enumerate(w):
        offset = (3 ** e) * offset + (e << i)
        q += e
    return -offset * pow(3, -q, modulus) % modulus


def check_entropy():
    trials = 0
    for k in range(1, 10):
        for b in combinations(range(9), k):
            n = 3
            h = entropy(x % (1 << n) for x in b)
            q = sum(sum(parity(x, n)) for x in b) / k
            gap = max(h - 2 * min(q, n-q), 0) ** 2 / (2 * n * log(2))
            for sign in (1, -1):
                grown = entropy(x + sign*y for x in b for y in b)
                assert grown + 1.0e-12 >= entropy(b) + gap
                trials += 1
    print("entropy tests", trials)


def example(b, blocks, n):
    gamma = log2(3)
    a = 2 * round((1 - 1 / gamma) * b)
    words = []
    for positions in combinations(range(a), a // 2):
        w = tuple(int(i in positions) for i in range(a))
        if all(abs(sum(w[:j]) - j / 2) <= a**(2/3) for j in range(a+1)):
            words.append(w + (1,) * (b-a))
    full = set()
    counts = Counter()
    for parts in product(words, repeat=blocks):
        w = sum(parts, ())
        r = residue(w)
        assert parity(r, len(w)) == w and r not in full
        full.add(r)
        counts[r >> n] += 1
    index, k = counts.most_common(1)[0]
    selected = {r for r in full if (r >> n) == index}
    assert len(selected) == k
    signs = []
    for sign in (1, -1):
        sums = {x + sign*y for x in selected for y in selected}
        translates = [min(t for t in full if t >> n == i)
                      for i in counts if i % 3 == max(
                          range(3), key=lambda r: sum(j % 3 == r for j in counts))]
        packed = {z + t for z in sums for t in translates}
        assert 3*len(translates) >= len(counts)
        assert len(packed) == len(translates) * len(sums)
        signs.append(len(sums))
    print(f"b={b}, m={b*blocks}, n={n}, a={a}, |A|={len(full)}, "
          f"|B|={k}, |B+B|={signs[0]}, |B-B|={signs[1]}")


if __name__ == "__main__":
    check_entropy()
    example(8, 2, 16)
    example(8, 2, 12)
    example(6, 4, 12)
