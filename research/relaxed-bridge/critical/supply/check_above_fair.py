"""Bounded checks for AboveFair.md. Run with python3 check_above_fair.py."""

from collections import defaultdict
from math import comb


def constants():
    # h_2(25/41)<193/200. For z=2^(41/25)/3 > 1019/981,
    # log z >= 2(z-1)/(z+1)>19/500.
    assert 41**(41*200) < (25**25 * 16**16)**200 * 2**(193*41)
    assert 2**41 * 981**25 > 3**25 * 1019**25
    # log(4/3)<.29 via cubic Taylor lower bound on exp(.29).
    assert 3 * (6000000 + 6*29*10000 + 3*29**2*100 + 29**3) > 4*6000000
    assert 29 * 500 < (201-193) * 19 * 100


def suffixes(y, d, b, q):
    """Enumerate integral inverse paths with every suffix l costing <= bl/q."""
    def visit(z, n, u, cap):
        cap = min(cap, u + b*n//q)
        if n == 0:
            assert u <= cap
            yield u, z
            return
        if z % 3 == 0:
            return
        for g in range(1 if z % 3 == 2 else 2, cap-u-n+2, 2):
            yield from visit(((z << g)-1)//3, n-1, u+g, cap)
    yield from visit(y, d, 0, d*b//q)


def check(y, d, b, q):
    # k=floor((b/q-log_2(3))d) by raising to the q-th power.
    k = (((1 << (b*d)) // 3**(d*q)).bit_length()-1)//q
    assert b*25 >= q*41 and b < 2*q and k >= 1
    bucket = defaultdict(set)
    for u, x in suffixes(y, d, b, q):
        assert x > 0 and x % 2 and x not in bucket[u]
        bucket[u].add(x)
        # The offset is < 2^(k+1)/(3(1019/981-1)).
        offset = (y << u) - x * 3**d
        assert 0 < 3 * 38 * offset < 981 * (1 << (k+1)) * 3**d
        v, a, odds = x, 0, 0
        for i in range(u):
            if v % 2:
                odds += i < k
                a += 1
                assert i <= b*(a-1)//q
                v = 3*(v//2)+2
            else:
                v //= 2
        assert a == d and v == y and odds >= k*q//b
    for starts in bucket.values():
        assert len(starts) <= 19 * sum(comb(k, i) for i in range(k*q//b, k+1))
    return sum(map(len, bucket.values())), len(bucket), max(map(len, bucket.values()), default=0)


if __name__ == "__main__":
    constants()
    for b, q, d in [(41, 25, 23), (7, 4, 27), (9, 5, 30), (19, 10, 30)]:
        ys = list(range(1, 150, 2)) + [2*3**d-1]
        data = [check(y, d, b, q) for y in ys]
        assert data[ys.index(47)] == check(47+2*3**d*10**80, d, b, q)
        print(f"beta={b}/{q}, d={d}:", tuple(sum(t) for t in zip(*data))[:2],
              "paths and occupied buckets,", max(t[2] for t in data), "max bucket")
