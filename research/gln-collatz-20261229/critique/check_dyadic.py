"""Signed grade identities of Dyadic.md. No stationary density input."""
from collections import Counter
from math import comb


def track(x, h):
    grade = 0
    for _ in range(h):
        bit = x % 2
        grade += bit
        x = (3*x+1)//2 if bit else x//2
    return grade, x


def run():
    early = late = 0
    for b in range(1, 9):
        full = 1 << b
        for h in range(1, b+1):
            m = b-h
            for r in range(-3, 4):
                frequencies = Counter()
                for tape in range(full):
                    low = tape % (1 << m)
                    z = r + (tape-low)//(1 << m)
                    assert z << m == (r << m)+tape-low
                    assert track(z, h)[0] == track((r+(tape >> m)) % (1 << h), h)[0]
                    frequencies[track(z, h)[0]] += 1
                    early += 1
                assert frequencies == {i: (1 << m)*comb(h, i) for i in range(h+1)}
        for t in range(1, 10):
            for r in range(-11, 12, 2):
                q, x = track(r, t)
                frequencies = Counter()
                for tape in range(full):
                    z = r + (tape << t)
                    first, y = track(z, t)
                    assert z % 2 and first == q and y == x + 3**q*tape
                    grade = track(z, t+b)[0]
                    assert grade-q == track(y % full, b)[0]
                    frequencies[grade-q] += 1
                    late += 1
                assert frequencies == {i: comb(b, i) for i in range(b+1)}
    print("dyadic samples through depth 8", early, "early", late, "late")


if __name__ == "__main__":
    run()
