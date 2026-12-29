"""Exact comparison of every budget on bounded ordinary inverse trees."""
from fractions import Fraction as F
from collections import Counter

def children(y, cap):
    for h in range(1, cap + 1):
        a, b = divmod((y << h) - 1, 3)
        if not b and a % 3:
            yield a, h

def run(v, n, stats):
    # Keep every inverse path within time 4n. This includes each full
    # odd-depth optimum by (3) and the least unit gap bound.
    cap = 4*n
    level = [(v, 0, F(v))]
    a, m, X = [], [], []
    G = [F(v)]*(cap+1)  # smallest price at the previous depth budget
    for k in range(n + 1):
        x, t, p = min(level, key=lambda row: row[2])
        assert t <= 4*k
        a.append(t)
        m.append(p)
        X.append(x)
        stats['optima'] += 1
        row = G.copy()
        for w, s, q in level:
            j = next(i for i, u in enumerate(m) if u <= q)
            assert j <= k and a[j] <= s
            if w != X[j] or k != j:
                r = s - a[j]
                assert r >= 2 and 0 < 3*(3**(k-j)*w - (X[j]<<r)) < (1<<r)
            else:
                assert s == a[j] and p <= q
            row[s] = min(row[s], q)
            stats['paths'] += 1
        for h in range(1, cap+1):
            row[h] = min(row[h-1], row[h])
            assert row[h] == min(m[l] for l in range(k+1) if a[l]<=h)
            assert (row[h] < min(G[h], row[h-1])) == (h == t)
            stats['budgets'] += 1
        if k:
            j = max(i for i in range(k) if a[i] <= t)
            cost = min(G[t], row[t-1]) / p
            assert cost == m[j]/p
            local = F(3*x+1,3*x)
            assert m[-2]/p <= cost <= local
            b = (3*x+1) & -(3*x+1)
            if j == k-1:
                assert cost == local and (3*x+1)//b == X[j]
            else:
                assert cost > m[-2]/p and j >= 1
                assert p*local > m[j-1]
                stats['switches'] += 1
                stats['longest'] = max(stats['longest'], k-j)
            s = t-a[j]
            assert 0 <= s <= 4 and 0 < (X[j]<<s)-3**(k-j)*x <= 3**(k-j-1)
        G = row
        if k < n:
            level = [(z,s+h,F((3**(k+1))*z,1<<(s+h)))
                     for w,s,_ in level for z,h in children(w,cap-s)]
    if v == 19:
        assert X[2:5] == [133,709,59] and a[2:5] == [6,10,8]

if __name__ == "__main__":
    stats = Counter()
    for v in range(1, 300, 2):
        if v%3:
            run(v, 7, stats)
    print(dict(stats))
