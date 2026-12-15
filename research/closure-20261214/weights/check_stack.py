"""Finite endpoint checks for STACK.md, using terminal corrected height Y+2."""
from fractions import Fraction


def T(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def S(x):
    return (3 * x - 1) // 2 if x % 2 else x // 2


def negative_rows(L):
    row = {1: 0}
    for _ in range(L):
        row = {**{2 * u: k + 1 for u, k in row.items()},
               **{(2 * u + 1) // 3: k for u, k in row.items() if u % 3 == 1}}
    return row


def test(Y, n):
    row, q, D, L = {Y: 0}, 0, Fraction(1), 0
    cases = 0
    shifts = set()
    for depth in range(1, n + 1):
        row = {**{2 * u: z for u, z in row.items()},
               **{(2 * u - 1) // 3: z + 1 for u, z in row.items() if u % 3 == 2}}
        prev = q
        q = max(row.values())
        if q > prev:
            D = 2 * D / 3
            L += 1
        else:
            D = 1 + 2 * D
            L = 0
        if not (D < 1 and L < depth):
            continue
        P = Fraction((Y + 2) << depth, 3 ** q)
        minima = [v for v, z in row.items() if z == q]
        assert len(minima) == 1
        U = minima[0] + 1
        assert U < P <= U + D
        offsets = negative_rows(L)
        B = set()
        for k in range(q + 1):
            if 3 ** k * D > 1:
                break
            if row.get(3 ** k * U - 1) == q - k:
                B.add(k)
            full = {3 ** k * U - x for x, z in row.items() if z == q - k}
            expected = {m for m, j in offsets.items() if k - j in B}
            assert expected == full.intersection(offsets)
            for m in full:
                v = m
                for _ in range(L):
                    v = S(v)
                assert m > 0 and ((v == 1) == (m in expected))
            cases += 1
        shifts.update(B)
    return cases, shifts


def lifted(tail_start, tail_bits, L):
    # Preserve the specified tail parities, and prepend L odd departures.
    t = (-(tail_start + 1) * pow(2 ** tail_bits, -1, 3 ** L)) % 3 ** L
    u = tail_start + (t << tail_bits)
    y = (((u + 1) // 3 ** L) << L) - 1
    for _ in range(L):
        assert y % 2
        y = T(y)
    assert y == u
    for _ in range(tail_bits):
        y = T(y)
    return test(y, L + tail_bits)


def cycles():
    for c in (5, 17):
        x, p, e = c, 0, 0
        while p == 0 or x != c:
            p += 1
            e += x % 2 == 0
            x = S(x)
        assert p <= 3 * e
        assert (2 ** p) * (9 ** e) >= (3 ** (p - e)) * (8 ** e)
        print("negative cycle", c, "period", p, "evens", e)


if __name__ == "__main__":
    cycles()
    cases = 0
    for u in range(2, 100, 2):
        cases += lifted(u, 7, 8)[0]
    print("small finite comparisons", cases)
    count, shifts = lifted(146, 8, 18)
    assert shifts >= {0, 1, 2, 3}
    print("extra-shift fixture", count, "comparisons, shifts", sorted(shifts))

