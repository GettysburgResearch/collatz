"""Exhaustive small-endpoint checks of UNDERCUT, using exact suffix weights."""
from collections import Counter
from fractions import Fraction
from check_records import follow, minimizers, separate


def verify(start, h, stats):
    z = [start]
    for _ in range(h):
        z.append(follow(z[-1], 1)[0])
    q, w, p = [0]*(h+1), [0]*(h+1), [0]*(h+1)
    e, bad = [0]*(h+1), [False]*(h+1)
    a, coupon = [0]*h, [0]*h
    endpoint = z[-1]
    for j in range(h, -1, -1):
        n, odd = h-j, z[j] % 2
        if n:
            q[j] = q[j+1]+odd
        H, winners = minimizers(endpoint, n)
        p[j] = Fraction(H, 3**q[j])
        assert p[j] <= z[j]
        w[j] = Fraction(3**q[j], 2**n * endpoint)
        v = separate(H)[1]
        e[j] = q[j]-v
        if j == h:
            continue
        prev = minimizers(endpoint, n-1)[0]
        K = v-separate(prev)[1]
        assert e[j+1] == e[j]+K-odd
        assert w[j+1] == 2*w[j]/3**odd
        a[j] = 3*(2*p[j+1]/3**odd-p[j])
        drop = H < 2*prev
        bad[j] = odd and (not drop or winners[-1] != p[j])
        if not drop:
            assert H == 2*prev and K == a[j] == 0
            continue
        x = winners[-1]
        y, qx = follow(x, n)
        assert y == endpoint
        E = q[j]-qx
        assert x == Fraction(3)**E * p[j]
        assert 0 < a[j] <= Fraction(3)**(-E)
        assert K >= 1+separate(x)[1]
        stats["drops"] += 1
        stats["ties"] += len(winners) > 1
        if E < 0:
            assert 3*x < z[j] and 3*x <= p[j]
            coupon[j] = Fraction(3**qx, 2**n * endpoint)
            stats["undercuts"] += 1
        if E > 0:
            stats["larger"] += 1
    balance = debt = due = credit = 0
    last_odd = None
    for i in range(h-1, -1, -1):
        if z[i] % 2:
            if last_odd is not None and last_odd-i > 2:
                assert bad[i] or bad[last_odd]
                due += w[i]
            last_odd = i
        debt += w[i] * bad[i]
        credit += coupon[i]
        balance += (a[i]-(z[i] % 2))*w[i]
        assert balance == 3*(z[i]-p[i])*w[i]
        assert balance+debt/6 <= credit
        assert due*8 <= debt*11
        stats["suffixes"] += 1
    stats["paths"] += 1


def main():
    stats = Counter()
    for y in range(1, 2001):
        verify(y, 12, stats)
        if y % 100 == 0:
            minimizers.cache_clear()
    for endpoint, depth in ((151877, 19), (27218, 15), (7535, 16)):
        for origin in minimizers(endpoint, depth)[1]:
            verify(origin, depth, stats)
        minimizers.cache_clear()
    assert all(stats[name] > 0 for name in ["ties", "undercuts", "larger"])
    print(dict(stats))


if __name__ == "__main__":
    main()
