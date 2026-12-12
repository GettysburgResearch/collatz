"""Finite arithmetic for ONE_EXCESS §§3–4.

Check the terminal ballot at each of twelve fixed targets, including 4.
The scan reads all possible sources from the affine upper bound and
independently walks the inverse tree. No infinite count is inferred.
"""


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def inverse(y, length):
    # Reverse W must remain nonnegative except at the last step.
    data = [(y, 0)]
    for i in range(1, length + 1):
        nxt = []
        for u, w in data:
            if w + 1 <= length - i - 1:
                nxt.append((2 * u, w + 1))
            if u % 3 == 2 and w - 1 <= length - i - 1:
                if i == length or w >= 1:
                    nxt.append(((2 * u - 1) // 3, w - 1))
        data = nxt
    assert all(w == -1 for x, w in data)
    return {x for x, w in data if x % 3}


def forward(y, length):
    out = set()
    for x in range(3, 1 + (y << length) // (3 ** ((length + 1) // 2))):
        if x % 3 == 0:
            continue
        z, r = x, 0
        for _ in range(length):
            r += 2 * (z % 2) - 1
            if r <= 0:
                break
            z = step(z)
        if r == 1 and z == y:
            out.add(x)
    return out


def projection_test():
    cases = cuts = 0
    for x in range(4, 32769):
        if x % 3 == 0:
            continue
        n = x
        states = [x]
        heights, scores, records = [0], [0], [0]
        for s in range(1, 81):
            heights.append(heights[-1] + 2 * (n % 2) - 1)
            scores.append(scores[-1] + 22 - 35 * (n % 2))
            n = step(n)
            states.append(n)
            if n < 3:
                break
            if scores[-1] <= scores[records[-1]]:
                continue
            u = heights[-1]
            if u > 0 and all(heights[i] >= u for i in records[1:]):
                cases += 1
                d = max(i for i in range(s) if heights[i] == u - 1)
                assert 9 * d <= 35 * (u - 1)
                assert all(heights[j] >= u for j in range(d + 1, s + 1))
                assert states[d] % 3
                if d:
                    cuts += 1
            records.append(s)
    assert cuts
    return cases, cuts


if __name__ == "__main__":
    targets = [y for y in range(4, 21) if y % 3]
    lengths = list(range(5, 52, 2))
    counts = []
    for y in targets:
        total = 0
        for s in lengths:
            a = forward(y, s)
            b = inverse(y, s)
            assert a == b, (y, s, a ^ b)
            total += len(a)
        counts.append((y, total))
    print("target/length pairs", len(targets) * len(lengths))
    print("sources by target", counts)
    print("first passages and nonempty cuts", projection_test())
