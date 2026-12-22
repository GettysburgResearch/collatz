"""Verify the entire 21-bit tripling certificate using only Python integers."""
from itertools import combinations
from pathlib import Path


def verify(offsets, width, order):
    assert offsets == sorted(set(offsets))
    assert offsets[0] == 0 and 3*offsets[-1] < 2**width
    for a in offsets[1:]:
        x, y, q = a, 3*a, 0
        for _ in range(width):
            q += (x & 1) - (y & 1)
            x = (3*x+1)//2 if x & 1 else x//2
            y = (3*y+1)//2 if y & 1 else y//2
        assert x == y and q == 1, a
    checked = 0
    for multiplier in (1, 3):
        columns = [sum(1 << j for j, x in enumerate(offsets)
                       if (multiplier*x >> i) & 1)
                   for i in range(width)]
        for degree in range(order):
            for mask in combinations(columns, degree):
                support = (1 << len(offsets))-1
                for subset in mask:
                    support &= subset
                assert support.bit_count() % 2 == 0
                checked += 1
    print("offsets", len(offsets), "monomial sums", checked)


if __name__ == "__main__":
    assert __debug__
    data = Path(__file__).with_name("offsets.txt").read_text()
    verify(list(map(int, data.split())), 21, 6)
    for x, expected in ((21, 6), (63, 68)):
        for _ in range(expected):
            assert x != 1
            x = (3*x+1)//2 if x & 1 else x//2
        assert x == 1
    print("first hit dates at 21 and 63", 6, 68)
