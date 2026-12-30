"""Small checks of frequency paths and of the fresh-trit count, exact integers."""
from collections import Counter
from itertools import product


def center(h, q):
    return (h+q//2) % q-q//2


def cost(n, h, u):
    # Explicit path search, independently of the dynamic program below.
    q = 1 << (n+u)
    best = n
    for digits in product((0, 1), repeat=n):
        a, m = center(h, q), q
        large = 0
        for e in digits:
            here = 8*abs(a) >= m
            large += here
            m //= 2
            parent = center(pow(3**e, -1, m)*a, m)
            if not here and 8*abs(parent) < m:
                assert a == 3**e*parent
            a = parent
        best = min(large, best)
    return best


def verify():
    paths = jumps = grids = 0
    for u in range(1, 4):
        levels = [[0]*(1 << u)]
        for n in range(1, 8):
            q = 1 << (n+u)
            prev = levels[-1]
            row = []
            for h in range(q):
                mark = 8*abs(center(h, q)) >= q
                z = min(prev[h*pow(3**e, -1, q//2) % (q//2)] for e in (0, 1))
                c = z+mark
                assert c == cost(n, h, u)
                for k in range(1, n+1):
                    for d in range(k+1):
                        m = q >> k
                        assert z <= k-1+levels[n-k][h*pow(3**d, -1, m) % m]
                        jumps += 1
                row.append(c)
                paths += 1
            levels.append(row)
    for d in range(3, 9):
        for frozen in range(1, d):
            for j in (1, 2):
                for t in (0, 1, 5):
                    nums = [p*pow(2, -t, 3**d) % 3**d
                            for p in range(j, 3**d, 3**frozen)]
                    assert all((v-nums[0]) % 3**frozen == 0 for v in nums)
                    assert len(set(nums)) == 3**(d-frozen)
                    for n in range(1, 9):
                        mod = 1 << (n+1)
                        counts = Counter((x*pow(3**d, -1, mod)+j) % mod for x in nums)
                        assert max(counts.values())-min(counts[k] for k in range(mod)) <= 1
                        grids += 1
    print(paths, 'minimum path costs,', jumps, 'jump bounds,', grids, 'trit grids')


if __name__ == '__main__':
    verify()
