"""Finite comparisons for Halving and the cut identity of Discrepancy."""
from fractions import Fraction
from collections import Counter


def paths(m):
    if not m:
        yield ()
        return
    for i in range(1, m+1):
        for rest in paths(m-i):
            yield (i,)+rest


def check(bound=15):
    pairs = set()
    counts = Counter()
    for s in range(1, bound+1):
        binary = set()
        for g in paths(s):
            n = len(g)
            t = [0]
            for j in g:
                t.append(t[-1]+j)
            b = sum(3**i << (s-j) for i, j in enumerate(t[1:]))
            a = 3**n
            v = -b*pow(a, -1, 1 << s) % (1 << s)
            assert v % 2 and v not in binary
            binary.add(v)
            keep = all((1 << t[i]) >= 2*3**i for i in range(1, n+1))
            options = []
            for d in range(n+1):
                if any((1 << t[i]) < 2*3**i for i in range(1, d+1)):
                    continue
                if d and (4*t[d] >= 7*d+4 or any(
                        4*(t[d]-t[i]) >= 7*(d-i) for i in range(1, d))):
                    continue
                if all(4*(t[i]-t[d]-(d == 0)) >= 7*(i-d)
                       for i in range(d+1, n+1)):
                    options.append(d)
            minimum = min(range(n+1), key=lambda i: 4*t[i]-7*i-4*(i > 0))
            assert options == ([minimum] if keep else [])
            for x in (v-(1 << s), v, v+(1 << s)):
                y, seen = x, []
                q = 0
                for _ in range(s):
                    seen.append(y)
                    q += y % 2
                    y = (3*y+1 if y % 2 else y)//2
                assert q == n and y*(1 << s) == a*x+b
                assert (y == 1 and 1 not in seen) == (x > 0 and keep and a*x <= 1 << s)
                if keep:
                    assert len(set(seen+[y])) == s+1
                    if x > 0:
                        assert 10000*a*x > 6676*y*(1 << s)
                        assert min(seen)*100 > 104*y
                    else:
                        assert max(seen) <= 2*y
                    counts[minimum > 0] += 1
                    if y == 1:
                        assert (n, x) not in pairs
                        pairs.add((n, x))
                        assert Fraction(a, 1 << s)/Fraction(a*x, 1 << s) == Fraction(1, x)
        assert len(binary) == 1 << (s-1)
    print("shortcut lengths through", bound, "hit pairs", len(pairs),
          "retained samples by positive cut", sorted(counts.items()))


if __name__ == "__main__":
    check()
