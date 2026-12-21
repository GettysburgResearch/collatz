"""Exact row recurrence, deterministic truncation and unbiased sampler.

Run without arguments for finite checks. Use --help for row evaluations.
The sampler is uncapped. It is not an estimate of infinite-time density.
"""

from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from random import Random


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def arrivals(y, t):
    """Return terminal suffix (s,k) or None."""
    if y <= 2:
        return None
    k = 0
    first_positive = t+1
    for s in range(1, t+1):
        k += y % 2
        y = step(y)
        if 11*s > 20*k:
            first_positive = min(s, first_positive)
        if y == 1:
            return (s, k) if first_positive > s-2 else None
    return None


def inverse(y, D):
    """Strict inverse words generated in reverse order."""
    stack = [(0, 0, y)]
    while stack:
        i, h, x = stack.pop()
        yield i, h, x
        if i < D:
            stack.append((i+1, h, 2*x))
            if x % 3 == 2 and 11*(i+1) > 20*(h+1):
                stack.append((i+1, h+1, (2*x-1)//3))


def proposals(y, n, h):
    for length in range(1, n+1):
        q = (11*length-1)//20
        if 11*length-20*q > 11 or not 0 <= h-q <= n-length:
            continue
        m = 3**q
        lo = max(3, ((y-7)*(1 << length)+m-1)//m)
        hi = (y << length)//m
        if lo <= hi:
            yield length, q, lo, hi


def match(x, length, q, y):
    k = 0
    for i in range(1, length+1):
        k += x % 2
        x = step(x)
        if 11*i > 20*k:
            return i == length and k == q and x == y
    return False


class Row:
    def __init__(self, t, j):
        if t < 3 or not 1 <= j <= t//2:
            raise ValueError("need t >= 3 and 1 <= j <= t/2")
        self.t, self.j, self.p = t, j, F(j, t)
        self.w = lru_cache(None)(self._weight)
        self.P = lru_cache(None)(self._binomial)

    def _weight(self, n, h):
        return (2*self.p)**h * (2-2*self.p)**(n-h)

    def _binomial(self, n, h):
        if not 0 <= h <= n:
            return F()
        return self.w(n, h) * F(comb(n, h), 2**n)

    def deterministic(self, D):
        """The positive, telescoped form of (5)."""
        t, j = self.t, self.j
        answer = F()
        for y in range(3, (1 << min(t, D))+1):
            test = arrivals(y, t)
            if test is None:
                continue
            s, k = test
            n, h = t-s, j-k
            if not 0 <= h <= n:
                continue
            subtotal = F()
            for i, a, x in inverse(y, min(n, D)):
                if i == min(n, D):
                    subtotal += self.P(n-i, h-a) * self.w(i, a) / x
            answer += self.w(s, k)*subtotal
        return answer/self.P(t, j)

    def sample(self, rng):
        """One draw of (8). Each copy has its own independent subtree."""
        t, j = self.t, self.j
        d = rng.randrange(t+1)
        y = rng.randrange(1 << d, 2 << d)
        test = arrivals(y, t)
        if test is None:
            return F()
        s, k = test
        if not 0 <= j-k <= t-s:
            return F()
        stack = [(t-s, j-k, y)]
        hits = 0
        while stack:
            n, h, v = stack.pop()
            if n == 0:
                hits += 1
                continue
            for length, q, lo, hi in proposals(v, n, h):
                x = rng.randrange(lo, hi+1)
                if match(x, length, q, v):
                    mass = self.w(length, q)*(hi-lo+1)*v/x
                    assert 0 < mass <= 1024
                    copies, r = divmod(mass.numerator, mass.denominator)
                    copies += rng.randrange(mass.denominator) < r
                    stack.extend([(n-length, h-q, x)]*copies)
        return hits*(t+1)*2**d*self.w(s, k)/(y*self.P(t, j))

    def exact_expectation(self):
        """Small cases only. Integrate uniform proposals and rounding exactly."""
        @lru_cache(None)
        def mean(n, h, y):
            if not 0 <= h <= n:
                return F()
            if n == 0:
                return F(1)
            total = F()
            for length, q, lo, hi in proposals(y, n, h):
                for x in range(lo, hi+1):
                    if match(x, length, q, y):
                        mass = self.w(length, q)*(hi-lo+1)*y/x
                        assert 0 < mass <= 1024
                        total += mass*mean(n-length, h-q, x)/(hi-lo+1)
            return total

        t, j = self.t, self.j
        answer = F()
        for y in range(3, (1 << t)+1):
            test = arrivals(y, t)
            if test is not None:
                s, k = test
                answer += mean(t-s, j-k, y)*self.w(s, k)/y
        return answer/self.P(t, j)


def check():
    M = 14
    forward = defaultdict(F)
    for x in range(2, (1 << M)+1):
        z, j = x, 0
        for t in range(1, M+1):
            j += z % 2
            z = step(z)
            if z == 1:
                forward[t, j] += F(2**t, x*comb(t, j))
                break
    checks = nonempty = 0
    for t in range(3, M+1):
        for j in range(1, t//2+1):
            row = Row(t, j)
            direct = forward[t, j]
            assert row.deterministic(t) == direct == row.exact_expectation()
            checks += 1
            nonempty += bool(direct)
    print("exact rows", checks, "nonempty", nonempty)
    rng = Random(731)
    row = Row(6, 2)
    samples = [row.sample(rng) for _ in range(5000)]
    assert all(v >= 0 for v in samples)
    assert any(samples) and forward[6, 2]
    print("uncapped smoke test", sum(bool(v) for v in samples), "positive draws")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--row", type=int, nargs=2, metavar=("TIME", "GRADE"))
    parser.add_argument("--depth", type=int, help="deterministic cutoff, default ceil(log2 t)")
    parser.add_argument("--draws", type=int, help="uncapped random samples")
    parser.add_argument("--seed", type=int)
    parser.add_argument("--exact", action="store_true", help="print exact fraction in hex")
    args = parser.parse_args()
    if args.row is None:
        check()
    else:
        row = Row(*args.row)
        if args.draws:
            if args.draws < 1:
                parser.error("draws must be positive")
            rng = Random(args.seed)
            answer = sum(row.sample(rng) for _ in range(args.draws))/args.draws
        else:
            D = (row.t-1).bit_length() if args.depth is None else args.depth
            if D < 1:
                parser.error("depth must be positive")
            answer = row.deterministic(D)
        if args.exact:
            print(hex(answer.numerator) + "/" + hex(answer.denominator))
        else:
            print(float(answer))

