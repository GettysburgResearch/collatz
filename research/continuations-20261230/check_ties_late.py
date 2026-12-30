"""Exhaust 34-bit positive ties, then enclose unlimited-clock winning mass.

The finite budget follows GettysburgResearch/collatz PR 255, TIES.md.
Run with standard-library Python 3.11 or newer.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q

N, R = 34, 22
J, K, D = 21, 6, 7
L, M, T = 38, 200, 45


def positive(x):
    y = x
    bits = []
    r = 0
    for i in range(N):
        odds = y % 2
        r += odds
        bits.append(odds)
        if 3**r <= 2**(i+1):
            return None
        y = (3*y+1)//2 if odds else y//2
    return y, r, bits[-1]


def ties():
    answers = []
    for r in range(1, N+1):
        a = 3**r
        if a <= 2**N:
            continue
        last = [min((3**k).bit_length()-1, N-r+k) for k in range(r)]
        top = sum((2**i)*3**(r-k-1) for k, i in enumerate(last))
        for gap in range(4, N//3+1, 4):
            budget = top - (gap+1)*a + 2**r

            def descend(k, before, rem, offset):
                if rem < 0:
                    return
                if k < 0:
                    u = (-offset * pow(a, -1, 2**N)) % 2**N
                    v = u + gap
                    s = positive(u)
                    assert s and s[1] == r and (s[0] << N) == a*u + offset
                    z = positive(v)
                    if z and z[:2] == s[:2]:
                        assert z[2] != s[2] and v < 2**N
                        answers.append((u, v, s[0], r))
                    return
                weight = 3**(r-k-1)
                for i in range(min(before-1, last[k]), k-1, -1):
                    cost = ((1 << last[k]) - (1 << i))*weight
                    if cost > rem:
                        break
                    descend(k-1, i, rem-cost, offset+(weight << i))

            descend(r-1, N, budget, 0)
    assert len(set(answers)) == len(answers) == 5
    assert all(r == R and v-u == 4 for u, v, y, r in answers)
    return sorted(answers)


def stopped_words(y):
    """Visit all legal prefixes up to T or R odds, whichever comes first."""
    stopped = defaultdict(list)
    unfinished = Counter()
    better = False

    def descend(x, t, r):
        nonlocal better
        if better:
            return
        if t < N and 3**r * 2**N > 3**R * 2**t:
            better = True
            return
        if r == R:
            stopped[t-N].append(x)
        elif not x % 3:
            return
        elif t == T:
            unfinished[r] += 1
        else:
            descend(2*x, t+1, r)
            if x % 3 == 2:
                descend((2*x-1)//3, t+1, r+1)

    descend(y, 0, 0)
    rest = sum(Q(c, 4**(T-N)*3**(R-r)) for r, c in unfinished.items())
    return better, stopped, rest


def early(d):
    bans = defaultdict(set)
    inv = [pow(2, -i, 3**J) for i in range(J+1)]

    def visit(t, r, x):
        if 3**r > 2**(t+d):
            bans[r].add(x % 3**r)
        elif t < J and 3**(r+J-t) > 2**(J+d):
            visit(t+1, r, x)
            visit(t+1, r+1, x+3**r*inv[t+1])

    visit(0, 0, 0)
    return bans


def late(d, ws, exclusions):
    """Union bound over crossing words missing the first J steps."""
    assert 3**K < 2**J and J < L < M
    mod = 3**K
    mask = []
    inv = pow(2, -d, mod)
    for c in range(mod):
        mask.append(sum(not any((inv*(c-x)) % 3**r in S
                                for r, S in exclusions.items() if r <= K)
                        for x in ws))
    track = [[0]*mod for _ in range(K)]
    track[0][0] = 1
    live = Counter()
    err = Q()
    for t in range(1, M+1):
        following = live.copy()
        for r, count in live.items():
            if 3**(r+1) > 2**(t+d):
                if t > J:
                    err += Q(count, 3**(r+1))
            else:
                following[r+1] += count
        if t <= L:
            for r in reversed(range(K)):
                if 3**(r+1) > 2**(t+d):
                    continue
                shift = (pow(2, -t, mod)*3**r) % mod
                if r+1 == K:
                    following[K] += sum(v*mask[(i+shift) % mod]
                                        for i, v in enumerate(track[r]))
                else:
                    for i, v in enumerate(track[r]):
                        track[r+1][(i+shift) % mod] += v
            if t == L:
                err += len(ws)*sum(Q(sum(v)*3**r, 4**(L+d))
                                   for r, v in enumerate(track))
        live = following
    err += sum(Q(c*3**r, 4**(M+d)) for r, c in live.items())
    return err


def enclose(u, v, y):
    better, stopped, err = stopped_words(y)
    if better:
        return Q(), Q()
    assert sorted(stopped[0]) == [u, v] and min(stopped) == 0
    banned = defaultdict(set)
    for d, ws in stopped.items():
        if d > D:
            err += Q(len(ws), 4**d)
            continue
        for r, values in early(d).items():
            iv = pow(2, -d, 3**r)
            for x in ws:
                banned[r].update((iv*(c-x)) % 3**r for c in values)
    disjoint = {}
    for r, values in sorted(banned.items()):
        disjoint[r] = {v for v in values
                       if not any(v % 3**s in S for s, S in disjoint.items())}
    hi = 1 - sum(Q(len(S), 3**r) for r, S in disjoint.items())
    for d, ws in stopped.items():
        if d <= D:
            err += late(d, ws, disjoint)
    return hi-err, hi


if __name__ == '__main__':
    for u, v, y, r in ties():
        lo, hi = enclose(u, v, y)
        print(u, v, y, float(lo), float(hi))
        if u == 7435082747:
            assert Q('0.15478906') < lo <= hi < Q('0.16886842')
        elif u == 15257926651:
            assert Q('0.15439650') < lo <= hi < Q('0.16867165')
        else:
            assert lo == hi == 0
