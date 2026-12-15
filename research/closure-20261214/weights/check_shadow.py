"""Exact bounded checks for SHADOW.md."""


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def S(x):
    return (3 * x - 1) // 2 if x % 2 else x // 2


def cycle(seed):
    values = [seed]
    while S(values[-1]) != seed:
        values.append(S(values[-1]))
    return values


def records(c, bound):
    p = len(c)
    result = []
    for v in range(1, bound + 1):
        x, q, seen = v, 0, set()
        while x not in seen and x not in c:
            seen.add(x)
            assert len(seen) <= 100
            q += x % 2
            x = S(x)
        if x in c:
            h = len(seen)
            i = (c.index(x) - h) % p
            gain = q - sum(c[(i + t) % p] % 2 for t in range(h))
            result.append((v, i, gain, h))
    return result


def table(c):
    C = max(c)
    G = max(g for _, _, g, _ in records(c, 4 * C // 3))
    data = records(c, (1 + 3 ** G) * C)
    assert max(g for _, _, g, _ in data) == G
    gains = [max(g for _, i, g, _ in data if i == t) for t in range(len(c))]
    wins = [{v for v, i, g, _ in data if i == t and g == gains[t]}
            for t in range(len(c))]
    H = max(h for v, i, g, h in data if v in wins[i])
    bits = "".join(str(v % 2 + gains[i] - gains[(i + 1) % len(c)])
                   for i, v in enumerate(c))
    return G, H, gains, wins, bits


def positive(c, data, N, coeff):
    G, H, gains, wins, bits = data
    p = len(c)
    path = [(coeff << N) - c[0]]
    for i in range(N):
        assert path[-1] % 2 == c[i % p] % 2
        path.append(T(path[-1]))
    row, A, checked = {path[-1]: 0}, 0, 0
    total = sum(x % 2 for x in path[:-1])
    for i in reversed(range(N)):
        row = {**{2 * v: q for v, q in row.items()},
               **{(2 * v - 1) // 3: q + 1 for v, q in row.items() if v % 3 == 2}}
        A += path[i] % 2
        if total - A < G + 1 or N - i < H:
            continue
        b = max(row.values())
        assert b == A + gains[i % p]
        target = path[-1] + c[N % p]
        assert target % (3 ** b) == 0
        shift = (target << (N - i)) // (3 ** b)
        assert {v for v, q in row.items() if q == b} == {
            shift - z for z in wins[i % p]}
        checked += 1
    return checked


if __name__ == "__main__":
    small, big = cycle(5), cycle(17)
    first, second = table(small), table(big)
    assert first == (0, 5, [0, 0, 0], [{5}, {7}, {9, 10}], "110")
    assert second == (1, 7, [0] * 6 + [1] * 4 + [0],
                      [{17}, {25}, {37}, {55}, {82, 83, 84}, {41, 42},
                       {21}, {31}, {45, 46}, {23}, {33, 34}], "11110011010")
    for c, data in ((small, first), (big, second)):
        count = sum(positive(c, data, N, a)
                    for N in (16, 22, 27, 30) for a in (1, 2, 5))
        print("cycle", c[0], "G", data[0], "H", data[1],
              "bits", data[-1], "positive rows", count)

