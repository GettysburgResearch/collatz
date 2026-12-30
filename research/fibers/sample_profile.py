"""Empirical distributions on complete finite families, no asymptotic fitting."""
from collections import Counter
from itertools import combinations
from math import comb


def grade(m):
    k = 0
    while 3**k < 2**m:
        k += 1
    return k


def sample(m, k, survival):
    pow3 = [3**j for j in range(k+1)]
    inv = pow(3, -k, 1 << m)
    starts, states = [], []
    for ones in combinations(range(m), k):
        if survival and any(pow3[j] < (1 << pos) for j, pos in enumerate(ones)):
            continue
        b = sum(pow3[k-1-j] << pos for j, pos in enumerate(ones))
        x = (-b*inv) % (1 << m)
        y = (x*pow3[k]+b) >> m
        assert x > 0 and 0 < y < pow3[k]
        starts.append(x)
        states.append((k, y))
    n = len(starts)
    assert len(set(starts)) == n
    assert n == comb(m, k) if not survival else n*m >= comb(m, k)
    t = 0
    while 4**(t+1) <= 3**(2*k+t+1):
        t += 1
    old = [1]*n
    print("m, k, survive, count", m, k, survival, n)
    for j in range(t+1):
        at = Counter(states)
        sizes = [at[key] for key in states]
        assert all(a <= b for a, b in zip(old, sizes))
        old = sizes
        if j in (0, t//4, t//2, 3*t//4, t):
            sizes_sorted = sorted(sizes)
            # D=floor(m-log_2(3)k+(1-log_2(3)/2)j) by squared comparison.
            D = max(0, (2*(m+j) - (3**(2*k+j)).bit_length())//2)
            cells = Counter(x >> D for x in starts)
            c = sorted(cells[x >> D] for x in starts)
            print("  date, groups, singletons, lower median, maximum, D, cell lower median",
                  m+j, len(at), sizes.count(1), sizes_sorted[(n-1)//2],
                  sizes_sorted[-1], D, c[(n-1)//2])
        states = [(q+1, (3*y+1)//2) if y & 1 else (q, y//2) for q, y in states]


if __name__ == "__main__":
    for m in (12, 16, 20, 24):
        sample(m, grade(m), True)
    sample(16, 8, False)
