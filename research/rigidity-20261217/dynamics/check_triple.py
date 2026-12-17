"""Exact examples for TRIPLE.md. Python 3, assertions enabled."""
from itertools import product


def parity_word(twisted):
    clocks = (3, 5) if twisted else (2, 3, 5)
    return [int((j % p == 0) != bool(bit)) ^ ((j % 2) if twisted else 0)
            for j in range(30) for p in clocks for bit in range(2)]


def check(c, start, twisted):
    bits = parity_word(twisted)
    m = len(bits)
    x = start
    heights = []
    for u in bits:
        assert x > 0 and x % 2 == u
        heights.append(x)
        x = (3*x+c)//2 if u else x//2
    assert x == start and len(set(heights)) == m
    assert m == (120 if twisted else 180) and sum(bits) == m//2
    mixed = heights[:]
    for p in (2, 3, 5):
        mixed = [mixed[(t+m//p) % m] - mixed[t] for t in range(m)]
    assert all(v == 0 for v in mixed)
    # Also verify every cube separately, including larger step lengths in the grid.
    cubes = 0
    for gap in product(range(1, 2), range(1, 3), range(1, 5)):
        offsets = [sum(k*z*(m//p) for k, z, p in zip(gap, v, (2, 3, 5)))
                   for v in product((0, 1), repeat=3)]
        for t in range(m):
            assert sum(sign*heights[(t+d) % m] for sign, d in
                       zip((1, -1, -1, 1, -1, 1, 1, -1), offsets)) == 0
            cubes += 1
    print(f"c={c}, start={start}, period={m}, odd={sum(bits)}, {cubes} mixed sums vanish.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    check(631740362444191, 1190023566905567, False)
    check(213771625, 306560617, True)
