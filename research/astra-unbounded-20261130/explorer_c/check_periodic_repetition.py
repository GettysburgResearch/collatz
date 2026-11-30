"""Uniform cylinder witnesses for a broken run of the period 1011."""

import json


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def trace(x, t):
    q = 0
    for _ in range(t):
        q += x % 2
        x = shortcut(x)
    return q, x


def witness(initial):
    # The first arm is x. The second has initial grade 2 and value 9x+2.
    x, h = initial, 5
    while True:
        j, y = trace(x, h)
        k, z = trace(9 * x + 2, h)
        k += 2
        if j == k and y == z:
            return [initial, x, h, y, j]
        if (k, z) < (j, y):
            j, y, k, z = k, z, j, y
        gap = k - j
        delta = z - 3 ** gap * y
        want = int(gap > 0 and (delta == 0 or delta % 2))
        x += ((y % 2) ^ want) << h
        h += 1


def verify(data):
    assert [row[0] for row in data] == list(range(0, 32, 2))
    for initial, x, h, terminal, grade in data:
        assert x % 32 == initial and 0 <= x < 2 ** h
        assert trace(x, h) == (grade, terminal)
        assert trace(9 * x + 2, h) == (grade - 2, terminal)
    max_h = max(row[2] for row in data)
    max_j = 2 ** (max_h - 5) - 1
    last_tick = max(4 + 72 * max_j, 8 + 40 * max_j)
    return {"coset_depth": 5, "maximum_binary_depth": max_h,
            "maximum_power_index": max_j, "maximum_bracket_depth": last_tick,
            "sufficient_complete_periods": (last_tick + 3) // 4,
            "fields": ["initial_mod_32", "residue", "depth", "terminal",
                       "effective_grade"], "cylinders": data}


if __name__ == "__main__":
    print(json.dumps(verify([witness(a) for a in range(0, 32, 2)]),
                     separators=(",", ":")))
