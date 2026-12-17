"""Exact finite checks for DUAL §§3 and 7. No asymptotic input is checked."""
from itertools import product
from math import prod


def partitions(n, start=0):
    if start == n:
        yield ()
        return
    yield from partitions(n, start+1)
    for end in range(start+1, n+1):
        for suffix in partitions(n, end):
            yield ((start, end),) + suffix


def centered(x, q):
    return (x+q//2) % q-q//2


def verify(M, clocks, intervals):
    n, Q = len(clocks), prod(clocks)
    probes = []
    for s, t in intervals:
        length = M**(t-s)
        rows = (length+7)//8
        c = pow(M, s-n-1, Q)*prod(clocks[t:]) % Q
        bad = max([0]+[j for j in range(1, t-s+1)
                       if prod(clocks[t-j:t]) > M**j])
        probes.append((s, t, c, length, rows, bad))
    paths = {}
    for v in range(Q):
        phase = [0]*(n+1)
        phase[n] = centered(v*pow(M, -1, Q), Q)
        for i in reversed(range(n)):
            phase[i] = centered(phase[i+1]*clocks[i]*pow(M, -1, Q), Q)
        assert phase[0] == 0
        labels = [clocks[i]*phase[i+1]-M*phase[i] for i in range(n)]
        assert all(a % Q == 0 for a in labels)
        paths[v] = labels
    candidates = set(range(Q))
    cells = {}
    support = {0}
    for s, t, c, length, rows, bad in probes:
        support = {(a+j*c) % Q for a in support for j in range(rows)}
        for v in range(Q):
            if 8*length*abs(centered(v*c, Q)) <= Q:
                e = t-bad-1 if bad else t
                assert all(paths[v][i] == 0 for i in range(s, e))
            else:
                candidates.discard(v)
    for v in range(Q):
        key = tuple((v*c % Q)*(64*rows)//Q
                    for _, _, c, _, rows, _ in probes)
        cells.setdefault(key, []).append(v)
    for cell in cells.values():
        assert all((v-cell[0]) % Q in candidates for v in cell)
    assert Q <= 300**len(probes)*len(candidates)*len(support)
    return len(paths), len(candidates)


if __name__ == '__main__':
    cases = paths = candidates = 0
    for b, n in [(1, 5), (2, 3)]:
        for clocks in product([3**i for i in range(b+1)], repeat=n):
            for intervals in partitions(n):
                p, c = verify(2**b, clocks, intervals)
                cases += 1
                paths += p
                candidates += c
    print('Clock and interval tests', cases)
    print('Paths', paths, 'accepted', candidates)
