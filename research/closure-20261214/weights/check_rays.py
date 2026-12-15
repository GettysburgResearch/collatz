"""Finite checks for RAYS.md. No extrapolation from the sampled octaves."""


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def lift(m, Y):
    while m < Y:
        m *= 2
    return m


def direct(start, Y, T=step):
    seen = {}
    x = start
    while x < Y and x not in seen:
        seen[x] = len(seen)
        x = T(x)
    if x >= Y:
        assert 2 * x < 3 * Y
        return x
    cycle = {v for v in seen if seen[v] >= seen[x]}
    return None if cycle == {1, 2} else lift(min(cycle), Y)


def code(start, Y, T=step):
    def f(x):
        return T(x) if x < Y else x

    a = f(start)
    b = f(f(start))
    while a != b:
        a, b = f(a), f(f(b))
    if a >= Y:
        return a
    m, v = a, f(a)
    while v != a:
        m = min(m, v)
        v = f(v)
    return None if m == 1 else lift(m, Y)


def partial(y, K, direction=1, T=step):
    Y = 1 << (y.bit_length() - 1)
    Z = 2 * Y if direction == 1 else Y // 2
    if min(Y, Z) < 4:
        return None
    for x in range(1, min(K(Y), K(Z)) + 1):
        if code(x, Y, T) == y:
            z = code(x, Z, T)
            if z is not None and all(code(v, Z, T) != z for v in range(1, x)):
                return z
            break
    return None


def test(K, k_min, k_max, T=step):
    edges, nodes, starts = 0, 0, 0
    seen = set()
    old_codes = old_labels = {}
    for k in range(k_min, k_max + 1):
        Y = 1 << k
        labels, codes, changes = {}, {}, {}
        for x in range(1, K(Y) + 1):
            starts += 1
            y = codes[x] = code(x, Y, T)
            assert y == direct(x, Y, T)
            if x in old_codes:
                v = old_codes[x]
                if v is None:
                    assert y is None
                assert changes.setdefault(v, y) == y
            if y is not None:
                assert Y <= y < 2 * Y
                labels.setdefault(y, x)
        nodes += len(labels)
        if k > k_min:
            assert not (seen - set(old_labels.values())) & set(labels.values())
            for y, x in old_labels.items():
                z = partial(y, K, 1, T)
                assert z == (codes[x] if x in labels.values() else None)
                if z is not None:
                    assert 4 * y < 3 * z and z < 4 * y
                    edges += 1
            for z, x in labels.items():
                y = partial(z, K, -1, T)
                assert y == (old_codes[x] if x in old_labels.values() else None)
        seen.update(labels.values())
        old_labels, old_codes = labels, codes
    return starts, nodes, edges


def mixed_test():
    # Synthetic odd rule for this test only.  The even rule is unchanged.
    path = [9, 13, 19, 27, 39, 57, 85, 127, 189, 283, 423, 425,
            427, 429, 431, 640]
    altered = {5: 7, 7: 5, **dict(zip(path, path[1:]))}

    def T(x):
        return altered.get(x, step(x))

    assert all(2 * T(x) <= 3 * x + 1 for x in altered)
    assert code(5, 512, T) == code(9, 512, T) == 640
    assert code(5, 1024, T) == code(9, 1024, T) == 1280
    K = lambda Y: Y.bit_length() - 1
    assert partial(640, K, 1, T) == 1280
    return test(K, 2, 15, T)


if __name__ == "__main__":
    print("starts, vertices, edges")
    print("ordinary", test(lambda Y: Y.bit_length() - 1, 2, 32))
    # Larger finite budgets exercise nonempty exit sets.
    counts = test(lambda Y: min(Y - 1, 256), 2, 16)
    assert counts[2] > 0
    print("ordinary with larger finite budgets", counts)
    print("synthetic mixed collision", mixed_test())

