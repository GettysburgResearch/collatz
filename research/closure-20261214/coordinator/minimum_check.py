"""Integer checks for MINIMUM. Marks have triangular support, so no floats needed."""
from collections import Counter
from rare_clock import history


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def small():
    assert 3**22 * 200**35 < 399**35
    assert 601**22 < (1 << 35) * 200**22
    for x in range(1, 1025):
        for t in range(1000):
            if x == 1:
                break
            x = step(x)
        assert x == 1


def runs(N):
    den, num = 3**N, 4**N
    assert num > 3*N*den
    counts = Counter()
    for x in range(num//(3*den)+1, (3*num-1)//den+1):
        path = [x]
        parity_score = [0]
        for _ in range(2*N):
            parity_score.append(parity_score[-1]+22-35*(path[-1] % 2))
            path.append(step(path[-1]))
        a = min(path)
        if a <= 1 or a == x:
            continue
        n = path.index(a)
        assert n > 0 and path[n-1] == 2*a
        i = parity_score.index(max(parity_score[:n]))
        u = path[i]
        assert all(v < parity_score[i] for v in parity_score[:i])
        assert all(v <= parity_score[i] for v in parity_score[i:n])
        if a >= 1024:
            assert all(v > u for v in path[:i])
        z = a
        for d in range(1, 1001):
            z = step(z)
            if z < a:
                break
        assert z < a and n <= 2*N < n+d
        counts[a >= 1024, n-1 > i] += 1
    assert counts[True, True] and counts[True, False]
    print("N", N, "by min >= 1024, nontrivial remainder", dict(counts))


def simultaneous(n):
    N = 1 << (5*n)
    rev, addr = history(n)
    mod, m = 3**(n+1), 1 << n
    lift = (2+addr-N)*pow(2*m, -1, mod) % mod
    a = N//2-1+(lift or mod)*m
    assert N//2 <= a <= N and a % 3 and 2*a % mod == addr
    x = a
    for _ in range(n):
        assert x % 2
        x = step(x)
        assert x > a
    v, q, best = 2*a, 0, 0
    seen = {v}
    roots = 1
    for j, e in enumerate(rev, 1):
        u = (2*v-e)//3**e
        assert step(u) == v and u % 2 == e and u % 3
        assert a < u <= 6*a and u not in seen
        seen.add(u)
        v, q = u, q+e
        s = 35*q-22*j
        if s >= best:
            roots += 1
            best = s
    assert 13*(roots-1) >= best >= 35*q-22*n
    print("n", n, "distinct roots guaranteed by one history", roots)


if __name__ == "__main__":
    small()
    for N in (31, 37):
        runs(N)
    for n in (16, 128, 1024, 4096):
        simultaneous(n)
