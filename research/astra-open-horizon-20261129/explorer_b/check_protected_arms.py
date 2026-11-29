"""Finite controls for the targeted-arm and tree-transplant identities."""
from collections import Counter
from random import Random


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def odd_step(n):
    value = 3 * n + 1
    exponent = (value & -value).bit_length() - 1
    return exponent, value >> exponent


def full_path(n):
    result = [n]
    while result[-1] != 1:
        result.append(step(result[-1]))
        assert len(result) < 10000
    return result


def prefix_population():
    rng = Random(20261129)
    checks = 0
    for _ in range(120):
        gaps = [1] * 80
        while len(gaps) < 140:
            gaps.extend([1] if rng.randrange(2) else [2, 1, 1])
        gaps = gaps[:rng.randrange(1, 141)]
        offset = 0
        total = 0
        for e in gaps:
            offset = 3 * offset + 2**total
            total += e
        binary = 2 ** (total + 1)
        scale = 3 ** len(gaps)
        base = (2**total - offset) * pow(scale, -1, binary) % binary
        depth = rng.randrange(5)
        modulus = 3**depth
        for z in range(modulus):
            i = (z - base) * pow(binary, -1, modulus) % modulus if modulus > 1 else 0
            endpoints = []
            for t in [i, i + modulus]:
                r = base + binary * t
                x = r
                assert x % modulus == z
                for e in gaps:
                    observed, x = odd_step(x)
                    assert observed == e
                assert (2**total) * x == scale * r + offset
                endpoints.append(x)
            assert endpoints[1] - endpoints[0] == 2 * scale * modulus
            checks += 1
    return checks


def arborescence(root, depth):
    paths = {root: ()}
    frontier = [root]
    for _ in range(depth):
        extended = []
        for x in frontier:
            options = [2 * x]
            if x % 3 == 2:
                options.append((2 * x - 1) // 3)
            for p in options:
                if p in paths:
                    continue
                assert step(p) == x
                paths[p] = (p % 2,) + paths[x]
                extended.append(p)
        frontier = extended
    return paths


def transplant():
    limit = 512
    small = set()
    for n in range(1, limit + 1):
        small.update(full_path(n))
    b = next((4**j - 1) // 3 for j in range(2, 100)
             if (4**j - 1) // 3 % 3 and (4**j - 1) // 3 not in small)
    assert odd_step(b)[1] == 1
    e0 = 1 if b % 3 == 2 else 2
    witnesses = 0
    vertices = 0
    for root in range(3, 80):
        paths = arborescence(root, 6)
        conductor = 3 ** max(sum(w) for w in paths.values())
        classes = {}
        for j in range(conductor):
            a = (2**e0 * 4**j * b - 1) // 3
            classes[a % conductor] = j
        assert len(classes) == conductor
        j0 = classes[root % conductor]
        for q in [1, 2, 3]:
            j = j0 + q * conductor
            a = (2**e0 * 4**j * b - 1) // 3
            assert odd_step(a) == (e0 + 2 * j, b)
            lifted = {}
            for x, word in paths.items():
                gain = 3**sum(word)
                assert (a - root) % gain == 0
                v = x + 2**len(word) * ((a - root) // gain)
                lifted[x] = v
                assert v > limit
                for bit in word:
                    assert v % 2 == bit
                    v = step(v)
                assert v == a
                vertices += 1
            assert len(set(lifted.values())) == len(lifted)
            witnesses += 1
    return b, witnesses, vertices


def exact_small_minima():
    limit = 8192
    least = {}
    for start in range(1, limit + 1):
        for x in full_path(start):
            least.setdefault(x, start)
    counts = Counter()
    examples = {}
    for r in range(3, limit + 1, 2):
        x = r
        for k in range(1, 12):
            e, y = odd_step(x)
            if e != 1 or least[x] != r or least[y] != r:
                break
            x = y
            for b in [1, 5, 53, 85]:
                if b in full_path(x):
                    counts[b, k] += 1
                    examples[b] = max(examples.get(b, (0, 0, 0)), (k, r, x))
    assert all(examples[b][0] >= 2 for b in [1, 5, 53, 85])
    return len(least), sum(counts.values()), sorted(examples.items())


if __name__ == "__main__":
    print("binary-prefix / ternary endpoint progressions:", prefix_population())
    print("floor-512 terminating unit, transplanted rooted graphs, replayed paths:", transplant())
    print("full shortcut states, protected incidences, longest (k,r,y) by target:", exact_small_minima())
