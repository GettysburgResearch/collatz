"""Rational shell envelope for component minima and finite meeting tests."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import cache

I = 20
STOP = 1024


def native():
    counts = Counter()
    for r in range(I+1):
        if 3**r < 2**I:
            continue
        blocked = defaultdict(set)

        def incoming(t, j, offset):
            if (3**j << I) > (3**r << t):
                blocked[j].add((pow(2, -t, 3**j)*offset) % 3**j)
            if t+1 >= I or (3**min(r, j+I-1-t) << I) <= (3**r << t):
                return
            incoming(t+1, j, offset)
            if j < r:
                incoming(t+1, j+1, 3*offset+(1 << t))

        incoming(0, 0, 0)
        inv = pow(2, -I, 3**r)

        def walk(t, j, offset):
            if j > r or j+I-t < r or 3*3**j < 3*2**t-t:
                return
            if t == I:
                y = (inv*offset) % 3**r
                if not any(y % (3**s) in B for s, B in blocked.items()):
                    counts[r] += 1
                return
            walk(t+1, j, offset)
            walk(t+1, j+1, 3*offset+(1 << t))

        walk(0, 0, 0)
    assert all(3**j > 2**I or 3*3**j < 3*2**I-I for j in range(I+1))
    return counts


@cache
def weight(d, a):
    ok = (0, 1, 3, 6, 7)
    return max(sum(Q(1, t) for t in range(2**d, 2**(d+1))
                   if (z+a*t) % 9 in ok) for z in range(9))


def bounds():
    counts = native()
    assert counts == dict(enumerate((3174, 5683, 4251, 1976, 632, 135, 18, 1), 13))
    print('surviving prefixes', dict(counts))
    prob = {I: Q(sum(counts.values()), 2**I)}
    powers = [3**j for j in range(STOP+1)]
    for b in range(I+1, STOP+1):
        counts = {j: counts.get(j, 0)+counts.get(j-1, 0)
                  for j in range(b+1) if 3*powers[j] >= 3*2**b-b}
        prob[b] = Q(sum(counts.values()), 2**b)
    rate = Q(97, 100)
    assert Q(4, 3)**8 * Q(3, 5)**5 < rate**8
    total = rate**(STOP+1)/(1-rate)
    sums = {}
    for k in range(STOP, 31, -1):
        total += min(rate**k, *(prob[k-d]*weight(d, pow(2, k-d, 9))
                                for d in range(2, 9)))
        if k in (32, 48, 64, 68, 71, 80, 100, 128, 160, 256):
            sums[k] = total
    for k, v in sorted(sums.items()):
        print(k, float(v))
    return sums


if __name__ == '__main__':
    result = bounds()
    for n, threshold in [(32, "0.064150"), (64, "0.011310"),
                         (71, "0.007998"), (100, "0.002046"),
                         (128, "0.000585"), (256, "0.000002971")]:
        assert result[n] < Q(threshold)
