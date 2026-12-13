"""Exact finite checks for BALL.md."""

from fractions import Fraction
from itertools import product
from math import prod


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def core(x):
    for p in (2, 3):
        while not x % p:
            x //= p
    return x


def lead_pair(t):
    x, y = 23 + 32 * t, 69 + 96 * t
    u, v = x, y
    q, r = 0, 0
    for _ in range(5):
        q += u % 2
        r += v % 2
        u, v = shortcut(u), shortcut(v)
    assert u == v and (q, r) == (3, 2)
    assert 3**q * x == 3**r * y and core(x) == core(y)


def graph(x, depth):
    todo = [(x, 1, 1, 0, 0)]
    shifts = {}
    while todo:
        y, a, d, b, level = todo.pop()
        assert max(a, d, abs(b)) <= 4**level and d * y == a * x + b
        assert core(a) == core(d) == 1 and 6**depth % a == 0
        z = 6**depth * b // a
        assert abs(z) <= 24**depth
        w = 6**depth * x + z
        assert w == (6**depth // a) * d * y and core(w) == core(y)
        assert shifts.setdefault(z, core(y)) == core(y)
        if level == depth:
            continue
        if y % 2 == 0:
            todo.append((y // 2, a, 2 * d, b, level + 1))
        else:
            todo.append((shortcut(y), 3 * a, 2 * d, 3 * b + d, level + 1))
        todo.append((2 * y, 2 * a, d, 2 * b, level + 1))
        if y % 3 == 2:
            todo.append(((2 * y - 1) // 3, 2 * a, 3 * d, 2 * b - d, level + 1))
    return len(shifts), sum(z < 0 for z in shifts)


def ratios(x):
    states = [x]
    for _ in range(5):
        states.append(shortcut(states[-1]))
    count = 0
    for weights in product(range(3), repeat=5):
        q = sum(w for w, y in zip(weights, states) if y % 2)
        z = prod(Fraction(a, b) ** w for a, b, w in zip(states[1:], states, weights))
        v = Fraction(2 ** sum(weights), 3**q) * z
        assert v == prod(Fraction(3 * y + 1, 3 * y) ** w
                         for w, y in zip(weights, states) if y % 2)
        assert (v > 1) == bool(q)
        assert core(v.numerator) == core(z.numerator)
        assert core(v.denominator) == core(z.denominator)
        count += bool(q)
    return count


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    rows = []
    counts = 0
    for t in range(128):
        lead_pair(t)
        rows.append(graph(t + 1, 6))
        counts += ratios(t + 1)
    assert sum(b for _, b in rows) > 0 and counts > 0
    print("Checked 128 meetings, shifts and negative shifts",
          sum(a for a, _ in rows), sum(b for _, b in rows), "strict weighted ratios", counts)


if __name__ == "__main__":
    main()
