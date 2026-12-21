"""Exact finite replay of SYNCHRONOUS.md. Python 3.10+, no dependencies."""


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def census(n, previous):
    # The integer representing a word has its first symbol in the low bit.
    limit = 1 << n
    powers = [3**k for k in range(n + 1)]
    marked = {}
    endpoints = {}
    words = {}
    for x in range(limit):
        y, q, word, grows, survives = x, 0, 0, True, True
        for j in range(n):
            bit = y & 1
            word |= bit << j
            q += bit
            y = shortcut(y)
            grows &= powers[q] > 1 << (j + 1)
            survives &= y > x
        assert word not in words
        d = limit * y - powers[q] * x
        assert d == sum((1 << i) * 3**r for r, i in
                        enumerate(j for j in reversed(range(n)) if word >> j & 1))
        key = (q, d % powers[q])
        marked[key] = max(marked.get(key, (-1, 0)), (d, word))
        words[word] = (x, q, d, y, grows, survives)
        # First source reaching y at exactly step n. Same-time meetings
        # persist, so this checks the entire prefix against all smaller starts.
        endpoints.setdefault(y, x)

    has_child = set()
    for q, r in marked:
        for j in range(q):
            has_child.add((j, r % powers[j]))
    leaves = {word for key, (_, word) in marked.items() if key not in has_child}
    assert {w for w in leaves if w & (limit // 2 - 1) not in previous} == set()
    assert all((w << 1 | 1) in leaves for w in previous)

    # Stress test the nearest-descendant injection numerically and symbolically.
    weights = [0] * (n + 1)
    leafweights = [0] * (n + 1)
    images = {}
    for key in sorted(marked):
        q, r = key
        weights[q] += 1
        leafweights[q] += int(key not in has_child)
        for j in reversed(range(q)):
            ancestor = (j, r % powers[j])
            if ancestor in marked:
                images.setdefault(ancestor, key)
                break
    assert images.keys() == has_child
    assert len(images) == len(set(images.values()))
    for a, b in ((1, 2), (63, 100), (2, 3), (9, 10)):
        mw = sum(w * a**q * (b - a)**(n - q) for q, w in enumerate(weights))
        ew = sum(w * a**q * (b - a)**(n - q) for q, w in enumerate(leafweights))
        assert a * ew >= (2 * a - b) * mw

    growing = both = certified = 0
    for word, (x, q, d, y, grows, survives) in words.items():
        if x < limit // 2:
            continue
        if survives:
            growing += 1
            both += int(endpoints[y] == x)
        if word in leaves and grows:
            assert survives and endpoints[y] == x
            certified += 1
    assert 0 < certified <= both <= growing
    print(f"{n:2d} {growing:9d} {both:8d} {certified:10d} "
          f"{len(marked):8d} {len(leaves):8d}")
    return leaves


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use Python without -O to run the assertions.")
    print(" n   growing     both  certified    marks   leaves")
    previous = {0}
    for n in range(1, 17):
        previous = census(n, previous)
