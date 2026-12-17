"""Arithmetic enclosures and finite replays for FOURTH.md."""

from collections import Counter, defaultdict
from cmath import exp
from fractions import Fraction as F
from itertools import product
from math import ceil, log2, pi


class Interval:
    """Closed rational intervals, using outward interval operations."""

    def __init__(self, a, b=None):
        self.lo = F(a)
        self.hi = self.lo if b is None else F(b)
        assert self.lo <= self.hi

    def __add__(self, y):
        y = interval(y)
        return Interval(self.lo + y.lo, self.hi + y.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, y):
        return self + (-interval(y))

    def __rsub__(self, y):
        return interval(y) + (-self)

    def __mul__(self, y):
        y = interval(y)
        values = [x * z for x in (self.lo, self.hi) for z in (y.lo, y.hi)]
        return Interval(min(values), max(values))

    __rmul__ = __mul__

    def __truediv__(self, y):
        y = interval(y)
        assert y.lo * y.hi > 0
        return self * Interval(1 / y.hi, 1 / y.lo)

    def __rtruediv__(self, y):
        return interval(y) / self


def interval(y):
    return y if isinstance(y, Interval) else Interval(y)


def log_interval(x, terms=48):
    """log(x) from twice the arctanh series, with a geometric tail."""
    x = F(x)
    assert x > 0
    z = (x - 1) / (x + 1)
    center = 2 * sum(z**k / k for k in range(1, 2 * terms, 2))
    error = 2 * abs(z) ** (2 * terms + 1) / ((2 * terms + 1) * (1 - z**2))
    return Interval(center - error, center + error)


def check_scalar():
    l2 = log_interval(2)
    gamma = log_interval(3) / l2
    rho = 1 / gamma
    delta = F(1, 10**7)
    eta = F(1, 10**5)
    c0 = F(521, 1000)
    assert (rho - delta).lo > F(22, 35)
    assert gamma.hi * delta < eta
    for c, p, top in [
        (c0, F(592, 1000), F(955570, 10**6)),
        (c0 + gamma / 4, F(672, 1000), F(955557, 10**6)),
    ]:
        w = 2 * p - 1
        entropy = (-p * log_interval(p) - (1 - p) * log_interval(1 - p)) / l2
        value = entropy + log_interval(1 + w**4) / (4 * l2) + c * (p - rho)
        slope = log_interval((1 - p) / p) / l2 + 2 * w**3 / ((1 + w**4) * l2) + c
        assert value.hi < top
        assert max(abs(slope.lo), abs(slope.hi)) < F(2, 1000)
        assert top + F(2, 1000) ** 2 / 2 < F(95558, 10**5)
    exponent = (-1 + eta + 4 * (F(95558, 10**5) + c0 * delta)) / 3
    assert exponent < F(9408, 10**4)
    return exponent


def block(bits):
    q = [0]
    offset = 0
    for i, bit in enumerate(bits):
        q.append(q[-1] + bit)
        offset = (3 if bit else 1) * offset + bit * (1 << i)
    j = min(range(len(bits) + 1), key=lambda i: F(3 ** q[i], 1 << i))
    return (j, q[j], q[-1]), offset


def source(bits):
    (_, _, q), c = block(bits)
    modulus = 1 << len(bits)
    return -c * pow(3, -q, modulus) % modulus


def law(size, key):
    j, qj, q = key
    weight = bound = F(1)
    for length, count in ((j, qj), (size - j, q - qj)):
        if length:
            p = F(count, length)
            weight *= p**count * (1 - p) ** (length - count)
            bound *= ((1 + (2 * p - 1) ** 4) / 2) ** length
    return weight, bound


def check_groups(size):
    groups = defaultdict(list)
    seen = set()
    for bits in product((0, 1), repeat=size):
        key, c = block(bits)
        j, qj, q = key
        assert c <= size * 2**j * 3 ** (q - qj)
        x = source(bits)
        assert x not in seen
        seen.add(x)
        for bit in bits:
            assert bit == x % 2
            x = (3 * x + 1) // 2 if bit else x // 2
        groups[key].append(c)

    for key, values in groups.items():
        weight, bound = law(size, key)
        histogram = Counter((u + v) % (1 << size) for u in values for v in values)
        # Cauchy-Schwarz gives the largest signed-sum mass at residue zero.
        assert weight**4 * sum(v * v for v in histogram.values()) <= bound

    # Expand the two Fejer expressions for (5) at all four block positions.
    if size <= 6:
        key = max(groups, key=lambda k: len(groups[k]))
        weight = float(law(size, key)[0])
        values = groups[key]
        k = 1 << size
        pairs = Counter(u + v for u in values for v in values)
        sums = Counter()
        for u, a in pairs.items():
            for v, b in pairs.items():
                sums[u - v] += a * b
        for s in range(0, 4 * size, size):
            modulus = 1 << (4 * size - s)
            multiplier = pow(3, -key[2] - ceil(s / log2(3)), modulus)

            def e(n, b):
                return exp(2j * pi * ((b * n * multiplier) % modulus) / modulus)

            fourier = sum(
                (1 - abs(b) / (2 * k)) * abs(sum(e(n, b) * weight for n in values)) ** 4
                for b in range(1 - 2 * k, 2 * k)
            )
            signed = sum(
                count * weight**4 * abs(sum(e(n, b) for b in range(2 * k))) ** 2 / (2 * k)
                for n, count in sums.items()
            )
            assert abs(fourier - signed) < 1e-10
    return len(groups)


def check_full(size):
    total = 4 * size
    modulus = 1 << total
    grades = Counter()
    for x in range(modulus):
        state, accumulated, q = x, 0, 0
        for s in range(0, total, size):
            bits = []
            for _ in range(size):
                bits.append(state % 2)
                state = state // 2 if not state % 2 else (3 * state + 1) // 2
            (_, _, local_q), c = block(bits)
            q += local_q
            if s == 0:
                q_first = q
            accumulated -= (1 << s) * c * pow(3, -q, 1 << (total - s))
        assert accumulated % modulus == x
        beta = 1 / log2(3) - 1e-7
        grades[q_first >= beta * size, q >= beta * total] += 1
    assert sum(grades.values()) == modulus and grades[True, True] > 0
    return grades[True, True]


if __name__ == "__main__":
    print("Exponent before polynomial factors", check_scalar())
    print("Block groups checked", sum(check_groups(i) for i in range(1, 9)))
    print("Both grades at L = 1..4", [check_full(i) for i in range(1, 5)])
