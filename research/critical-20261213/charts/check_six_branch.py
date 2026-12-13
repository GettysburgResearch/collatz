"""Integer certificate for SIX_BRANCH.md. Run without optimization."""
from math import comb

P, Q = 3**12, 2**19
A = tuple(8**(5-i) * 9**i for i in range(6))
D = tuple(a1-a0 for a0, a1 in zip(A, A[1:]))


def candidates(residual, i=4, suffix=()):
    # All earlier weights are divisible by 8**(5-i).
    if i == 0:
        v, r = divmod(residual, D[0])
        if not r and abs(v) <= 27:
            yield (v,) + suffix
        return
    for v in range(-27, 28):
        left = residual - v * D[i]
        if left % 8**(5-i) == 0:
            yield from candidates(left, i-1, (v,) + suffix)


def cost(t):
    points = (0,) + t + (0,)
    return sum(max(x-y, 0) for x, y in zip(points, points[1:]))


def check():
    assert tuple(7*a for a in A) == (229376, 258048, 290304, 326592, 367416, 413343)
    assert D == (4096, 4608, 5184, 5832, 6561)
    assert max(A) * 7 < 58 * (P-Q)
    assert 27*(max(A)-min(A)) < 2*Q
    rows = list(candidates(Q))
    assert len(rows) == 12 and min(map(cost, rows)) == 27
    for t in rows:
        assert sum(d*v for d, v in zip(D, t)) == Q
    print("Carry candidates and minimum cost", len(rows), min(map(cost, rows)))

    m, n, h = 1918, 1_900_000, 13
    assert P**52 > 2 * Q**52 and P**50 < 2 * Q**50
    assert (n-m)//52 > 19*m + 12 + (m+49)//50
    assert 52*58 < 2**12
    size = sum(comb(m+1, j) * comb(m+1-j, k) * comb(h-1, j-1) * comb(h-1, k-1)
               for j in range(1, h+1) for k in range(1, h+1))
    assert (size-1)*Q**m > 2*h*(2**176+58)*P**m
    print("Distinct signed sums required", size)
    print("Least root at depth", n, "exceeds 2^176")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    check()
