"""Finite checks of the three-arm grade and restart calculations. Standard library only."""
import argparse
from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


def step(x, n):
    for _ in range(n):
        x = T(x)
    return x


def signature(x, n):
    count = 0
    word = 0
    for i in range(n):
        count += x % 2
        word |= (x % 2) << i
        x = T(x)
    return count, x, word


def V(p):
    return prod(abs(p[i] - p[j]) for j in range(3) for i in range(j))


def cubic(a, b):
    return a*b*(a+b)


def check_drift():
    for a, b in product(range(-6, 7), repeat=2):
        for e, f, g in product(range(2), repeat=3):
            u, v = f-e, g-f
            change = cubic(a+u, b+v)+cubic(a-u, b-v)-2*cubic(a, b)
            assert change == 2*(b*u*u + a*v*v + 2*(a+b)*u*v)


def direct(n):
    total = alive = 0
    words = set()
    for x in range(1 << n):
        p, y, w = zip(*(signature(x+d, n) for d in (0, 1, -1)))
        if len(set(zip(p, y))) == 3:
            alive += 1
            total += V(p)
        words.add(w[0])
    assert len(words) == (1 << n)
    return alive, total


def branch(labels, digit):
    out = []
    for p, c in labels:
        # T applied to 3^p(2z+digit)+c, recording affine function of z.
        y = (3**p)*digit+c
        out.append((p+y%2, T(y)))
    return tuple(out)


def enumerate_prefixes(n, cross):
    population = Counter({((0, 0), (0, 1), (0, -1)): 1})
    print("steps no_join_count vandermonde_sum normalized_sum")
    for t in range(n+1):
        alive = sum(population.values())
        total = sum(V([p for p, _ in labels])*q for labels, q in population.items())
        if t <= cross:
            assert (alive, total) == direct(t)
        print(t, alive, total, Fraction(total, 1 << t))
        if t == n:
            break
        nxt = Counter()
        for labels, q in population.items():
            for digit in (0, 1):
                children = branch(labels, digit)
                if len(set(children)) == 3:
                    nxt[children] += q
        population = nxt


def test_cloud():
    for x in range(64):
        for i in range(6):
            w = step(x, i)
            for length in range(1, 7):
                q, low = divmod(w, 1 << length)
                a = signature(low, length)[0]
                assert step(w-low, length) == q
                assert step(w, length) == 3**a*q + step(low, length)
                assert step(w-low+(1 << length)-1, length) == 3**length*(q+1)-1
                for d in range(-3, 4):
                    p = signature(d, length)[0]
                    assert step(w-low+d, length) == 3**p*q + step(d, length)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--steps", type=int, default=15)
    parser.add_argument("--cross", type=int, default=11)
    args = parser.parse_args()
    check_drift()
    test_cloud()
    enumerate_prefixes(args.steps, args.cross)
