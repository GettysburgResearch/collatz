"""Integer replay of the cut, multiplicative phase and frequency map."""
from itertools import combinations


def cut(a, n, s):
    elapsed = 0
    for j in range(n-1, n-s-1, -1):
        a += 3**j
        g = (a & -a).bit_length() - 1
        assert g > 0
        elapsed += g
        a >>= g
    return elapsed, a


def check(r, h):
    # Small h>0 cases exercise the algebra outside the asymptotic ratio.
    n = r+h
    s = r//3
    d = n-s
    m = r-d
    assert d >= m >= 1
    D, M, N = 3**d, 3**m, 3**n
    period = 2*3**(r-1)
    index = {}
    a = 1
    for j in range(period):
        index[a] = j
        a = (2*a) % (D*M)
    kappa, rem = divmod(index[1+D], period//M)
    assert rem == 0 and kappa % 3
    slopes = {(7+kappa*pow(u, -1, M)) % M for u in range(M) if u % 3}
    assert len(slopes) == 2*M//3
    starts = {a: cut(a, n, s) for a in range(1, 2*N, 2) if a % 3}
    by_time = {}
    for a, (t, b) in starts.items():
        u = 2**t*b
        c, rem = divmod(u-a, D)
        assert rem == 0
        assert ((index[a % (M*D)] - index[u % (M*D)]) +
                (period//M)*kappa*pow(u, -1, M)*c) % period == 0
        by_time.setdefault(t, set()).add(c)
    for t, seen in by_time.items():
        offsets = set()
        for tail in combinations(range(1, t), s-1):
            c = sum(2**i*3**(s-k-1) for k, i in enumerate((0,)+tail))
            assert c not in offsets
            offsets.add(c)
            for b in range(c*D//2**t+1, (c*D+2*N-1)//2**t+1):
                if b % 2 and b % 3:
                    assert starts[2**t*b-c*D] == (t, b)
        assert seen <= offsets
    return len(starts)


if __name__ == "__main__":
    total = sum(check(r, 0) for r in range(3, 11))
    total += sum(check(r, 1) for r in range(6, 10))
    print(f"cut and phase replay: {total} starts")
