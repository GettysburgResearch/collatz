"""Check the path type, strict rate bounds and three-walk uniqueness over integers."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import log2, prod


def require(statement, message):
    if not statement:
        raise ArithmeticError(message)


def rate_bounds():
    edge = (1, 21, 78, 78, 21, 1)
    masses = [a + b for a, b in zip((0,) + edge, edge + (0,))]
    left, right = masses[::2], masses[1::2]
    require(left == [1, 99, 99, 1] and right == [22, 156, 22], 'vertex types')
    total = sum(edge)
    power = lambda values: prod(x**x for x in values)
    # 2^(3 total R*) as an exact fraction.
    ratio = Fraction(2**(3*total) * total**total * power(edge)**3,
                     (power(left) * power(right))**2)
    # Integer interval arithmetic for 24 fractional bits of log2(ratio).
    numerator, denominator = ratio.numerator, ratio.denominator
    exponent = numerator.bit_length() - denominator.bit_length()
    if numerator < (denominator << exponent):
        exponent -= 1
    scale = 2**80
    divisor = denominator << exponent
    lo, hi = (scale * numerator) // divisor, -((-scale * numerator) // divisor)
    prefix = exponent
    for _ in range(24):
        lo, hi = lo*lo // scale, -((-hi*hi) // scale)
        require((lo >= 2*scale) == (hi >= 2*scale), 'separated logarithm digit')
        bit = int(lo >= 2*scale)
        if bit:
            lo, hi = lo//2, (hi+1)//2
        prefix = 2*prefix + bit
    lower = Fraction(prefix, 2**24 * 3 * total)
    upper = Fraction(prefix + 1, 2**24 * 3 * total)
    require(Fraction(55511, 100000) < lower <= upper < Fraction(55512, 100000),
            'strict rate bracket')
    require(ratio < Fraction(16, 5)**total, 'improvement over the sixth-moment constant')
    return (log2(ratio.numerator)-log2(ratio.denominator))/(3*total)


def replay():
    cube = list(product(range(2), repeat=3))
    def total(triple):
        return tuple(map(sum, zip(*triple)))
    valid = 0
    for code in combinations(cube, 4):
        sums = [total(t) for t in combinations_with_replacement(code, 3)]
        if len(set(sums)) != len(sums):
            continue
        valid += 1
        L = list(product(range(2), repeat=3))
        lr = defaultdict(set)
        rl = defaultdict(set)
        for u in L:
            for color in code:
                v = tuple(a + b for a, b in zip(u, color))
                lr[u].add(v)
                rl[v].add(u)
        counts = Counter((u, v) for u in L for w in lr[u] for z in rl[w] if z != u
                         for v in lr[z] if v != w)
        require(max(counts.values()) <= 2, 'nonreturning three-step multiplicity')
    require(valid > 0, 'nonempty graph replay')
    return valid


if __name__ == '__main__':
    print(f'path rate {rate_bounds():.10f}; checked {replay()} dimension-three codes')
