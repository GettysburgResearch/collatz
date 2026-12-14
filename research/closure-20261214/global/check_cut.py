"""Exact finite record and suffix identities for CUT. Python 3.10+."""
from collections import Counter, defaultdict

from check_intervals import step, strict


def path(x, n):
    states, counts, dates = [x], [0], [0]
    word = []
    best, t = 0, 0
    for i in range(1, n+1):
        bit = x & 1
        word.append(bit)
        x = step(x)
        states.append(x)
        counts.append(counts[-1]+bit)
        score = 22*i-35*counts[-1]
        if score > best:
            best, t = score, i
        if t == i:
            dates.append(i)
    return tuple(word), states, counts, t, dates


def admissible(w):
    q = 0
    for i, e in enumerate(w, 1):
        q += e
        if 35*q < 22*i:
            return False
    return True


def crossing(w, b):
    a, r = 1, 1
    for e in w:
        if a >= r*b:
            return False
        a *= 3**e
        r *= 2
    return a >= r*b


def direct(g):
    n = 2*g
    fixed, first = defaultdict(set), defaultdict(set)
    for x in range(1, 4**g+1):
        bits, states, q, t, _ = path(x, n)
        if q[n] != g:
            continue
        w = bits[t:]
        b = len(w)
        if 2 <= b <= g:
            fixed[b].add((x, states[t], w))
        k = q[t]
        for m in range(2, g+1):
            if x*3**g > 8*m*4**g or 3**(g-k) < m*2**b:
                continue
            if all(3**(q[i]-k) < m*2**(i-t) for i in range(t, n)):
                first[m].add((x, states[t], w))
    return fixed, first


def by_prefix(g):
    n = 2*g
    fixed, first = defaultdict(set), defaultdict(set)
    fair = Counter()
    for t in range(n):
        j = n-t
        if 22*t < 9*g:
            continue
        for r in range(1, 2**t+1):
            w, states, q, _, _ = path(r, t)
            k = q[t]
            if not 0 <= g-k <= j or not strict(w[::-1]):
                continue
            for d in range(2**j):
                x, u = r+(d << t), states[t]+3**k*d
                assert u*2**t == x*3**k + states[t]*2**t-r*3**k
                v, after, p, _, _ = path(u, j)
                if p[j] != g-k or not admissible(v):
                    continue
                assert j < 2 or u >= 3
                if 2 <= j <= g:
                    fixed[j].add((x, u, v))
                for b in range(2, g+1):
                    if x*3**g <= 8*b*4**g and crossing(v, b):
                        assert after[-1] >= b*u
                        first[b].add((x, u, v))
            if 2 <= j <= g:
                for m in range(2**j):
                    v = tuple((m >> i) & 1 for i in range(j))
                    if sum(v) == g-k and admissible(v):
                        fair[j, v] += 1
    assert Counter((j, w) for j in fixed for x, u, w in fixed[j]) == fair
    return fixed, first


if __name__ == "__main__":
    cnt_fixed, cnt_first = 0, 0
    for g in range(2, 9):
        a, c = direct(g)
        assert (a, c) == by_prefix(g)
        cnt_fixed += sum(map(len, a.values()))
        cnt_first += sum(map(len, c.values()))
    print(f"Checked {cnt_fixed} fixed-date and {cnt_first} first-crossing cases.")
