"""Exact finite checks for LADDER.md. No simulation of asymptotic claims."""
from collections import Counter
from functools import cache
from anchors import paths


def previous(x):
    yield 2*x, 0
    if x % 3 == 2:
        yield (2*x-1)//3, 1


def histories(x, n):
    # x, Q_n, lowest D (including 0), lowest D after 0, highest R
    def search(x, t, j, low, high):
        if t == n:
            yield x, j, min(low, 0), low, high
            return
        for y, b in previous(x):
            yield from search(y, t+1, j+b, min(low, 22*(t+1)-35*(j+b)),
                              max(high, 2*(j+b)-t-1))
    yield from search(x, 0, 0, 1+22*n, 0)


@cache
def strict(x, t):
    return sum(3**j for _, j, _, low, _ in histories(x, t) if low > 0)


def check_minima(z, n):
    all_words = list(histories(z, n))
    minima = Counter()
    for i in range(n+1):
        for x, j, low, _, _ in histories(z, i):
            if low == 22*i-35*j:
                minima[low] += 3**j*strict(x, n-i)
    original = Counter()
    for _, j, low, _, _ in all_words:
        original[low] += 3**j
    assert minima == original
    # finite-horizon form of (6) at every intermediate depth
    for t in range(1, n+1):
        value = 0
        for x, j, _, low, _ in histories(z, t):
            if low > 0:
                value += 3**j * sum(3**q for _, q, d, _, _ in histories(x, n-t)
                                    if d > -(22*t-35*j))
        assert value == strict(z, n)


def check_ladders(v, h, n):
    z = 4*v - 1
    first = Counter()
    for t in range(h, n+1, 2):
        for x, j, _, _, high in histories(z, t-1):
            if high == h-1 and 2*j-(t-1) == h-1 and x % 3 == 2:
                y = (2*x-1)//3
                assert y % 4 == 3
                first[((y+1)//4, j+1)] += 1
    # For an incoming path of total duration i, 3^i*w <= 2^(2i-h)*v.
    imax = (n+h)//2
    upto = 2**(2*imax-h)*v//3**imax
    direct = Counter((w, i) for w in range(1, upto+1)
                     for i, u in paths(w, h) if u == v and i <= imax)
    assert first == direct


if __name__ == "__main__":
    for z in range(1, 50):
        for n in range(1, 15):
            check_minima(z, n)
    print("Last minima and strict barriers checked at 49 targets through 14 bits")
    for v in range(1, 120):
        for h in range(1, 4):
            check_ladders(v, h, 17)
    print("First passages checked at 119 targets through height 3 and 17 bits")
