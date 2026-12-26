"""Arithmetic replay for Clocks.md. The finite-state simulation is a proof."""

from fractions import Fraction
from random import Random

P = (0,)*6 + (1,)
MARK = (1,) + (0,)*6


def step(x):
    return (3*x+1)//2 if x%2 else x//2


def trace(x, n):
    bits = []
    for _ in range(n):
        bits.append(x%2)
        x = step(x)
    return tuple(bits), x


def lift(bits):
    mod = 1 << len(bits)
    y = 0
    inv3 = pow(3, -1, mod)
    for bit in reversed(bits):
        y = (2*y-1)*inv3 % mod if bit else 2*y % mod
    return y


def gap(m):
    assert m >= 1
    b = Fraction(64, 125)
    z = (128*b-1)/3
    assert z.denominator == 125 and z.numerator % 3
    lengths = [7]
    for _ in range(m-1):
        good = []
        for a in range(3, 7):
            x = ((1 << a)*z-1)/3
            if 125 % x.denominator == 0 and x.numerator % 3:
                good.append((a,x))
        assert good
        a,z = good[0]
        lengths.append(a)
    zeros = 7*m-sum(lengths)
    word = (0,)*zeros + sum(((1,)+(0,)*(a-1) for a in lengths[::-1]), ())
    d = (1 << zeros)*z-b
    assert d.denominator == 1 and d > 0
    assert word[-7:] == MARK and all(word[i:i+7]!=MARK for i in range(0,7*m-7,7))
    return int(d), word


def check_lift(m, suffix):
    d, word = gap(m)
    low = lift(P*m + suffix)
    y = low + (1 << (7*m + len(suffix)))
    w, z = trace(y, 7*m)
    v, other = trace(y + d, 7*m)
    assert w == P*m and v == word and other == z
    assert trace(z, len(suffix))[0] == suffix


def inverse_to_power(bits):
    # Small tests only. The exponent can be exponential in the word length.
    q = sum(bits)
    a = Fraction(0)
    for bit in reversed(bits):
        a = (2*a - 1)/3 if bit else 2*a
    scale = Fraction(1 << len(bits), 3**q)
    e = 1
    for _ in range(2*3**max(0,q-1)+10):
        x = a + (1 << e)*scale
        if x.denominator == 1 and x > 0:
            assert trace(int(x), len(bits)) == (bits, 1 << e)
            return int(x), e
        e += 1
    raise AssertionError("no power found")


def main():
    rng = Random(791)
    vals = []
    for m in range(1, 161):
        d, w = gap(m)
        assert d.bit_length() <= 7*m+1
        vals.append(d)
        for j in [0, 1, 73, 211]:
            check_lift(m, tuple(rng.randrange(2) for _ in range(j)))
    assert len(set(vals)) == len(vals)
    cases = 0
    for m in range(1, 6):
        for suffix in [(), P, MARK, (0,1,0,1,0)]:
            y,e = inverse_to_power(P*m + suffix)
            d,w = gap(m)
            assert trace(y+d, 7*m+len(suffix)) == (w+suffix, 1 << e)
            cases += 1
    print("gaps", vals[:10])
    print(4*len(vals), "positive lifts and", cases, "simultaneous power landings")


if __name__ == "__main__":
    main()
