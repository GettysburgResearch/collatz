"""Exact finite fusion, gap and launch identities. The asymptotic is not tested."""

from collections import Counter
from math import comb


def check(condition, *context):
    if not condition:
        raise AssertionError(context)


def experiment(h, c, n):
    mass, pos, neg = [Counter() for _ in range(3)]
    launch, mixed = Counter(), Counter()
    unresolved_tie = Counter()
    for x in range(2**n):
        y = 3**h * x + c
        gap = h
        fused = False
        for t in range(n + 1):
            fused_now = (gap == 0 and x == y)
            check(not fused or fused_now)
            fused = fused_now
            if not fused:
                mass[t] += 1
                pos[t] += max(0, gap)
                neg[t] += max(0, -gap)
                unresolved_tie[t] += gap == 0
            e, f = x % 2, y % 2
            if e != f:
                mixed[t] += 1
                launch[t] += gap == 0
            x, y = (3**e * x + e) // 2, (3**f * y + f) // 2
            gap += f - e
    for t in range(n + 1):
        check(pos[t] - neg[t] == h * 2**n, h, c, t)
        check(mixed[t] <= mass[t] and launch[t] <= unresolved_tie[t], h, c, t)
        if t:
            check(2 * (pos[t] - pos[t-1]) == launch[t-1], h, c, t)
            check(2 * (neg[t] - neg[t-1]) == launch[t-1], h, c, t)
            check(mass[t] <= mass[t-1], h, c, t)
    return sum(v > 0 for v in unresolved_tie.values()), sum(launch.values())


def unit_kernels():
    n_cells = 0
    for n in range(65):
        pi = Counter({k: comb(n, k) for k in range(n + 1)})
        total = 0
        for i in range(n + 1):
            for j in range(i + 1, n + 2):
                det = pi[i] * pi[j - 1] - pi[j] * pi[i - 1]
                numerator = comb(n+1, i) * comb(n+1, j) * (j - i)
                check((n + 1) * det == numerator, n, i, j)
                total += det
                n_cells += 1
        check(total == comb(2*n, n) + comb(2*n, n+1), n)
    return n_cells


if __name__ == "__main__":
    print("unit-gap determinant cells", unit_kernels())
    laws = ties = launched = 0
    for h in (0, 1, 2, 3, 5, 8, 12):
        for c in (-81, -17, -2, 0, 1, 2, 3, 20, 64, 371):
            u, a = experiment(h, c, 10)
            ties += u
            launched += a > 0
            laws += 1
    check(0 < launched < laws and ties > 0)
    print("laws, dates with unresolved ties, laws with launches", laws, ties, launched)
