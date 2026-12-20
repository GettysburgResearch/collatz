"""Exact small cumulative counts with ALL incoming times, for TAIL.md.

Enumerate every positive launch below 2^n. Each continuation is followed
until a state with a known suffix, with the cycle of 1 checked directly.
Only smaller sources can witness failure, even at large incoming depth.
"""
from collections import Counter


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def direct(x):
    seen = set()
    while x not in seen:
        seen.add(x)
        x = step(x)
    assert x == 1 or x == 2
    return seen


def enumerate_all(max_n=18):
    assert step(1) == 2 and step(2) == 1
    least = {1: 1, 2: 1}
    max_t = (3*max_n+1)//2
    cnt = Counter()
    prior = set()
    rows = []
    for x in range(1, 1 << max_n):
        # First arrival from the smallest launch wins. By induction a hit
        # in the dictionary has its whole future in the dictionary.
        z = x
        while z not in least:
            least[z] = x
            z = step(z)
        if x > 1:
            assert least[z] < x  # rules out an unexpected new cycle
        if x < 256:
            assert (least[x] == x) == (x not in prior)
        z = x
        minimum = x
        for t in range(1, max_t+1):
            z = step(z)
            if t == 1 or z < minimum:
                minimum = z
            assert 0 < least[z] <= x
            if x < 256:
                assert (least[z] == x) == (z not in prior)
            cnt[t, 'strict'] += int(minimum > x)
            cnt[t, 'least'] += int(minimum > x and least[z] == x)
            cnt[t, 'half'] += int(2*minimum >= x)
            if 2*minimum < x:
                break
        if x < 256:
            prior.update(direct(x))
        if not x & (x+1):
            n = x.bit_length()
            j = (3*n+1)//2
            row = (n, cnt[n,'strict'], cnt[n,'least'], cnt[n,'half'],
                   cnt[j,'strict'], cnt[j,'least'], cnt[j,'half'])
            rows.append(row)
    return rows


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("requires Python assertions")
    print("n  strict(n) least(n) half(n)  strict(j) least(j) half(j), j=ceil(3n/2)")
    for row in enumerate_all():
        print(*row)
    assert row == (18, 7495, 2222, 23538, 3443, 1000, 11635)
