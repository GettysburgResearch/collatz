"""Exact small-cube checks for CARRIES equations (1), (4) and erasures."""

from fractions import Fraction
from itertools import product


def walsh(values):
    result = list(values)
    for i in range((len(values) - 1).bit_length()):
        for x in range(len(values)):
            if not (x >> i) & 1:
                y = x | (1 << i)
                result[x], result[y] = result[x] + result[y], result[x] - result[y]
    return [Fraction(v, len(values)) for v in result]


def check_edges(f):
    size = len(f)
    d = (size - 1).bit_length()
    add = [sum((v - f[(z + (1 << i)) % size]) ** 2
               for z, v in enumerate(f)) for i in range(d)] + [0]
    xor = [sum((v - f[z ^ (1 << i)]) ** 2
               for z, v in enumerate(f)) for i in range(d)]
    assert all(2*add[i] >= xor[i] and
               4*add[i] <= 8*xor[i] + 3*add[i+1] for i in range(d))
    assert sum(add) <= 8 * sum(xor)
    assert sum(xor) == 4*size*sum(i.bit_count()*v*v
                                  for i, v in enumerate(walsh(f)))


def target(x, n):
    for _ in range(n):
        x = (3*x+1)//2 if x % 2 else x//2
    return 1 - 2*(x % 2)


def check_mask(n, p):
    values = [target(x, n) for x in range(1 << (n-1), 1 << n)]
    W = walsh(values)
    m = 1 << (n-p-1)
    masked = Fraction()
    for low in range(1 << p):
        B = [0]*m + values[low::1 << p] + [0]*(2*m)
        masked += sum(i.bit_count()*v*v for i, v in enumerate(walsh(B)))
    assert 4*masked/(1 << p) == sum(
        (1+(s >> p).bit_count())*v*v for s, v in enumerate(W))
    # Erase each high bit with probability 1/2.
    average = Fraction()
    for erased in range(m):
        remaining_mask = (len(values)-1) ^ (erased << p)
        totals = {}
        for z, sign in enumerate(values):
            key = z & remaining_mask
            totals[key] = totals.get(key, 0) + sign
        average += Fraction(sum(t*t for t in totals.values()),
                            len(values)*(1 << erased.bit_count()))
    assert average/m == sum(v*v/(1 << (s >> p).bit_count())
                            for s, v in enumerate(W))


if __name__ == "__main__":
    for d in range(1, 4):
        for f in product((-1, 0, 1), repeat=(1 << d)):
            check_edges(f)
    print("All ternary-valued tables on 1 to 3 bits pass carry and Walsh checks.")
    for n in range(3, 10):
        for p in range(1, n-1):
            check_mask(n, p)
    print("Mask and uniform erasure identities pass for 3 to 9 bits.")
