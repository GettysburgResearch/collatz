"""Bounded checks of Lifts. No limiting probabilities asserted."""
from collections import Counter
from fractions import Fraction as F


def bit(x):
    return x.numerator % 2


def advance(x, length):
    q = 0
    for _ in range(length):
        e = bit(x)
        x = (3**e*x+e)/2 if isinstance(x, F) else (3**e*x+e)//2
        q += e
    return x, q


def odd_returns(x, depth):
    t = 0
    while not bit(x):
        x /= 2
        t += 1
    for _ in range(depth):
        x = 3*x+1
        while not bit(x):
            x /= 2
            t += 1
    return x, t


def first(m, h):
    d = h+m
    Q, D = 3**d, 3**m
    count = 0
    for p in range(1, Q):
        if p % 3 == 0:
            continue
        for j in range(5):
            x = F(p, Q)+j
            y, t = odd_returns(x, h)
            v = y*D
            assert v.denominator == 1 and (v*2**t-p) % D == 0
            w = max(0, t-2*h)
            X = F(p*pow(2, -2*h-w, D) % D, D)
            i = 2*h+w-t
            c = int(y-2**i*X)
            assert y == 2**i*X+c
            z, a = advance(c, i)
            assert advance(y, i) == (3**a*X+z, a)
            Y, u = odd_returns(y, m)
            assert Y.denominator == 1 and odd_returns(x, d) == (Y, t+u)
            count += 1
    print("registrations", m, h, count)


def mergers(n):
    arms = [(0, -2), (0, 0), (0, 1), (1, -1), (1, 2), (2, -1)]
    all_equal = 0
    pairs = Counter()
    for x in range(1 << n):
        row = []
        for a, c in arms:
            y, k = advance(3**a*x+c, n)
            assert advance(3**a*(x+2**n)+c, n) == (y+3**(k+a), k)
            row.append((y, k+a))
        all_equal += len(set(row)) == 1
        for j in range(1, len(row)):
            if row[j-1] != row[j]:
                pairs[j] += 1
    assert (1 << n)-all_equal <= sum(pairs.values())
    print("whole family", n, all_equal, "of", 1 << n)


def segments(d, r, h):
    Q = 3**d
    size = 2*Q//3
    cycle = [pow(2, s, Q) for s in range(size)]
    assert len(set(cycle)) == size
    for s, p in enumerate(cycle):
        assert p % (1 << r) == -Q*((cycle[s-r] << r)//Q) % (1 << r)
    labels = [int(odd_returns(F(p, Q), d)[0]) for p in cycle]
    window = size//(3**h)
    entire, sample = Counter(labels), Counter(labels[:window])
    deviation = 0
    for i, y in enumerate(labels):
        a = sum(abs(sample[k]*size-window*v) for k, v in entire.items())
        deviation = max(deviation, a)
        sample[y] -= 1
        sample[labels[(i+window) % size]] += 1
    print("max TV versus period", d, window, F(deviation, 2*window*size))


if __name__ == "__main__":
    for params in [(4, 1), (3, 2), (5, 2)]:
        first(*params)
    for n in (7, 10, 13):
        mergers(n)
    for d in (5, 7, 9):
        segments(d, 6, 1)
