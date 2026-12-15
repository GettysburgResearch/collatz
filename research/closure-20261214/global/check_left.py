"""Outward CDF enclosures for the alternating endpoint coefficient in LEFT.md."""
from bisect import bisect_left, bisect_right

import numpy as np


def main():
    # Mesh integers stand for their value divided by m. Uniform below one,
    # multiplicatively spaced above one. Keep out-of-range values as sentinels.
    m = 1024
    grid = list(range(m))
    grid += [k << j for j in range(33) for k in range(m, 2*m)]
    grid.append(m << 33)
    q = 1 << 44
    bound = q - 20*(q >> 16)
    n = len(grid)
    # Lower and upper at the positive interior mesh, followed by the
    # outside sentinel. Values at nonpositive arguments are zero.
    lo = np.zeros(n+1, dtype=np.int64)
    hi = np.full(n+1, q, dtype=np.int64)
    hi[0] = 0
    lo[n] = bound
    for x in grid:
        assert x >= 0
    def indices(num, den):
        if num <= 0:
            return 0, 0
        if num > den*grid[-1]:
            return n, n
        return (bisect_right(grid, num//den)-1,
                bisect_left(grid, (num+den-1)//den))
    a, b = np.asarray([indices(2*x, 1) for x in grid]).T
    c, d = np.asarray([indices(2*x-m, 3) for x in grid]).T
    for _ in range(700):
        lo[:n] = (lo[a]+lo[c])//2
        hi[:n] = (hi[b]+hi[d]+1)//2
    assert np.all(lo <= hi)
    # Sum (-1/2)^l P_l through l=17. Bound the whole omitted absolute tail.
    total = -(q << 1)
    for j in range(18):
        l, u = indices(((2 << j)-1)*m, 3)
        term = int(lo[l]) if j % 2 == 0 else -int(hi[u])
        total += term << (18-j)
    assert 100*total > q*(1 << 18)
    print("Certified alternating sum > 1/100.")
    print("Integer lower numerator:", total, "denominator:", q << 18)


if __name__ == "__main__":
    main()

