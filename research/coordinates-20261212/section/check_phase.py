"""Finite consistency for PHASE. Exact grouping and lifts, no limit claim."""
from collections import Counter, defaultdict
from math import comb


def trace(x, k):
    assert 0 < x and x % 2 == 1
    word = []
    for _ in range(k):
        t = 3*x + 1
        g = (t & -t).bit_length() - 1
        x = t >> g
        word.append(g)
    return x, tuple(word)


def run(m):
    M = 2**(m+1)
    k = m//3
    bins = defaultdict(list)
    sizes = Counter()
    for r in range(1, M, 2):
        y, word = trace(r, k)
        s = sum(word)
        if 9*k > 5*s or s > m:
            continue
        c = sum((g-1)//2 for g in word)
        sizes[s] += 1
        scale = 3**k * 2**(m-s)
        assert y < 3*scale
        assert scale**5 * 2**k <= 2**(5*m)
        bins[s, c, y].append(r)
        for u in (1, 17, 2**32+57):
            assert trace(M*u+r, k) == (2*scale*u + y, word)
    assert sizes == Counter({s: comb(s-1, k-1)*2**(m-s)
                             for s in range((9*k+4)//5, m+1)})
    print(f"m={m} k={k} retained={sum(sizes.values())} groups={len(bins)} "
          f"largest={max(map(len, bins.values()))}")
    return sum(sizes.values()) > len(bins)


if __name__ == "__main__":
    assert any([run(m) for m in (6, 12, 15, 18)])
