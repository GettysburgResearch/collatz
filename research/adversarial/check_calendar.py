"""First-hit finite model and exact strict-record row replay. No dependencies."""
from collections import Counter
from fractions import Fraction


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def trace(x):
    states = [x]
    grades = [0]
    while x != 1:
        assert len(states) < 10000
        grades.append(grades[-1] + x % 2)
        x = step(x)
        states.append(x)
    return states, grades


def predecessors(y):
    yield 2 * y
    if y % 3 == 2:
        yield (2 * y - 1) // 3


def records(z, depth):
    # Each extension adds one more suffix whose score must be positive.
    stack = [(z, 0, 0)]
    while stack:
        y, t, j = stack.pop()
        yield y, t, j
        if t == depth:
            continue
        for x in predecessors(y):
            q = j + x % 2
            if 11 * (t + 1) > 20 * q:
                stack.append((x, t + 1, q))


def finite_model(K):
    limit = 1 << K
    anchors = {}
    odd_counts = Counter()
    cells = Counter()
    for x in range(1, limit + 1):
        states, grades = trace(x)
        t, q = len(states) - 1, grades[-1]
        H = Fraction(1 << t, 3 ** q)
        assert H >= x
        if H > limit:
            continue
        scores = [11 * r - 20 * a for r, a in enumerate(grades)]
        if max(scores) == 0:
            assert x % 2
            anchors[x] = (t, q, H)
        if x % 2:
            odd_counts[q] += 1
        if 2 * H > limit:
            cut = scores.index(max(scores))
            cells[(q, states[cut], cut, grades[cut])] += 1
    assert sum(cells.values()) == sum(odd_counts.values())

    replay = Counter()
    for x in range(1, limit + 1):
        states, grades = trace(x)
        high = -1
        for t, (z, j) in enumerate(zip(states, grades)):
            score = 11 * t - 20 * j
            if score <= high:
                continue
            high = score
            if z not in anchors:
                continue
            u, q, Hz = anchors[z]
            H = Hz * Fraction(1 << t, 3 ** j)
            if H <= limit < 2 * H:
                # Test the clocks by independent dyadic rounding.
                k = (limit * 3 ** (j + q)).bit_length() - 1
                assert k - u == t
                replay[(q + j, z, t, j)] += 1
    assert replay == cells
    assert Counter({q: sum(v for key, v in cells.items() if key[0] == q)
                    for q in odd_counts}) == odd_counts
    return len(anchors), len(cells), sum(odd_counts.values())


def check_unit_padding():
    checked = 0
    for z in range(3, 65):
        sizes = Counter()
        for x, t, j in records(z, 17):
            if not j:
                continue
            r = x & -x
            v = 4 * x + (r if x % 3 == 0 else 0)
            assert v % 3
            sizes[(v, t + 2, j)] += 1
            a, b, largest = v, 0, 0
            for l in range(t + 2):
                largest = max(largest, 11 * l - 20 * b)
                b += a % 2
                a = step(a)
            assert a == z and b == j and 11 * (t + 2) - 20 * j > largest
            checked += 1
        assert max(sizes.values(), default=0) <= 2
    return checked


if __name__ == "__main__":
    print("anchors, finite cells, launches:", finite_model(14))
    print("unit insertions:", check_unit_padding())
