"""Finite signed grid and origin checks for Sides.md. No limit estimates."""
from collections import defaultdict
from itertools import product
from math import ceil, floor

from check_balanced import F, GAPS, barrier, residue, tails, threshold


def test(s):
    return max(F(), 1 - 2 * abs(abs(s) - 1))


def add(ans, d, s, value):
    if abs(s) < 2 and test(s):
        ans[d, 1 if s > 0 else -1] += value * test(s)


def forward(k, j, a, b, m):
    ans = defaultdict(F)
    step = F(3**j, 2**k)
    for d, tail, weight in tails(m):
        r = b + a * tail
        theta = (residue(2**k * r, j) - 2**k * r) / 3**j
        for n in range(ceil(-2 / step - theta), floor(2 / step - theta) + 1):
            add(ans, d, step * (n + theta), step * weight)
    return ans


def backward(n, k, a, m):
    # On the barrier all retained u lie in [0,4] including the forced tail.
    limit = 4 + max(floor((2 / a) * F(2 ** ((7*d - 1) // 4), 3**d))
                    for d in range(1, m + 1))
    ans = defaultdict(F)
    for x in range(-limit, limit + 1):
        for u, mass in barrier(m)[x % 3**m]:
            assert 0 < u < 4
            add(ans, 0, a * (x - u), a * mass)
        if x % 2 == 0:
            continue
        y, d, gap = x, 0, 0
        for t in range(1, (7*m - 1) // 4 + 1):
            if y % 2:
                d += 1
                gap = 0
            gap += 1
            if d > m or 4*t >= 7*d or gap > max(GAPS):
                break
            y = (3 * y + 1 if y % 2 else y) // 2
            z = a * F(3**d, 2**t)
            q = m - d
            ratio = 3**n / (z * 2**t)
            assert 3**q <= ratio < 3**(q+1)
            for u, mass in barrier(q)[x % 3**q]:
                assert 0 < u < 4
                add(ans, d, z * (x - u), z * mass)
    return ans


def check_last_maximum():
    tested = 0
    for start in range(-511, 512, 2):
        y = start
        states, gaps, scores = [start], [], [0]
        for _ in range(12):
            a = 3 * y + 1
            g = (abs(a) & -abs(a)).bit_length() - 1
            y = a // 2**g
            gaps.append(g)
            scores.append(scores[-1] + 4*g - 7)
            states.append(y)
        cuts = []
        for i, x in enumerate(states):
            u = 0
            ok = True
            for j, g in enumerate(reversed(gaps[:i]), 1):
                u += g
                ok &= 4*u >= 7*j
            ok &= all(s < scores[i] for s in scores[i+1:])
            if ok:
                cuts.append(i)
                z = F()
                for g in gaps[:i]:
                    z = (3 * z + 1) / 2**g
                assert (x-z) * F(2**u, 3**i) == start
        assert cuts == [max(i for i, s in enumerate(scores) if s == max(scores))]
        tested += 1
    return tested


def main():
    count = 0
    observed = set()
    for n in (3, 4):
        for k in range(6):
            j = n + threshold(k)
            for bits in product((0, 1), repeat=k):
                a = F(3 ** sum(bits), 2**k)
                b = F()
                for bit in reversed(bits):
                    b = (3**bit * b + bit) / 2
                m = j - sum(bits)
                direct = forward(k, j, a, b, m)
                assert direct == backward(n, k, a, m)
                observed.update(direct)
                count += 1
    for sign in (-1, 1):
        assert {(d, sign) for d in range(4)} <= observed
    print("prefixes", count, "signed cuts", len(observed),
          "last maxima", check_last_maximum())


if __name__ == "__main__":
    main()
