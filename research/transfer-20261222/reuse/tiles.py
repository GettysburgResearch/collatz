"""Replay the finite Rule 110 identities in BOUND.md with Python 3.10+."""
from itertools import product

A = "00110001"
D = "11110001"
U = "11110111"


def step(x):
    return "".join(str((110 >> int(x[i:i+3], 2)) & 1)
                   for i in range(len(x) - 2))


def rows(x, n):
    for _ in range(n):
        x = step(x)
    return x


def ordinary_packet(bits):
    return A * 2 + "".join(A + (D if b else A) for b in bits) + A * 2


def alternate_packet(bits):
    return A * 2 + "".join(U + (D if b else A) for b in bits) + A * 2


def snapshot(x, d):
    """Two rightmost bits per row, stronger than the three-state test."""
    out = []
    for _ in range(d):
        assert len(x) >= 2
        out.append(x[-2:])
        x = step(x)
    return tuple(out)


def verify():
    for a, b in product((A, D + A), repeat=2):
        x = a + b
        assert rows(x, 4) == x[6:-2]
    for left in "01":
        p, q, r = [left + w for w in (D + A, U + A, U + D)]
        assert rows(p, 3) == rows(q, 3) == rows(r, 3)
        assert (p[1:6], p[-6:]) == (q[1:6], q[-6:]) == (r[1:6], r[-6:])
    assert [i for i, (a, b) in enumerate(zip(A + A, A + D)) if a != b] == [8, 9]
    assert [i for i, (a, b) in enumerate(zip(U + A, U + D)) if a != b] == [8, 9]
    print("All four delay cases, both collision contexts and both displacements passed.")


def sample():
    # Two payload bits suffice for a small full-boundary check. The theorem
    # uses arbitrarily many. Test all four possible rounding residues.
    r, m = 2, 64
    lag = 2 * m
    bits = list(product(range(2), repeat=r))
    h = len(ordinary_packet(bits[0]))
    padding = A * ((lag + 8 - h) // len(A))
    for d in range(4 * m - 3, 4 * m + 1):
        past = A * (2 * d // len(A) + 1)
        ordinary, alternate, final = {}, {}, {}
        for e, f in product(bits, repeat=2):
            start = past + ordinary_packet(e)
            x = start + ordinary_packet(f)
            y = start + alternate_packet(f)
            ordinary[e, f] = snapshot(x, d)
            alternate[e, f] = snapshot(y, d)
            final[e, f] = snapshot(x + padding, d)
        assert len(set(ordinary.values())) == len(bits) ** 2
        for e in bits:
            assert len({alternate[e, f] for f in bits}) == 1
            assert len({final[f, e] for f in bits}) == 1
        assert len(set(alternate.values())) == len(set(final.values())) == len(bits)
        print(f"Depth {d}: ordinary, alternate and final boundary multiplicities passed.")


if __name__ == "__main__":
    verify()
    sample()
