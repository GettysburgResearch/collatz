"""Difference coverage of a single 21-bit layer. Python >= 3.10."""
from itertools import combinations

if not __debug__:
    raise SystemExit("run without -O")


def main():
    k, s = 21, 5
    m = 2**k
    inv = [pow(3, -i-1, m) for i in range(s)]
    layer = sorted({-sum(inv[i] << pos for i, pos in enumerate(P)) % m
                    for P in combinations(range(k), s)})
    assert len(layer) == 20349
    packed = bytearray(m//8)
    for r in layer:
        y, count = r, 0
        for _ in range(k):
            count += y%2
            y = (3*y+1)//2 if y%2 else y//2
        assert count == s
        packed[r//8] |= 1 << (r%8)
    # The odd differences must be covered. Exact integer bit operations.
    v = int.from_bytes(packed, 'little')
    full = (1 << m) - 1
    missing = 2*(full//3)
    for j, r in enumerate(layer):
        missing &= ~((v >> r) | (v << (m-r)))
        if missing == 0:
            break
    assert missing == 0
    print(f'{len(layer)} residues checked, {j+1} translates cover all {m//2} odd shifts')


if __name__ == '__main__':
    main()
