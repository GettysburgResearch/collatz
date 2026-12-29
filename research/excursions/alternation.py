"""Finite identities for Alternation and the fixed-count variant in Shadow."""
from math import comb, isqrt
from random import Random


def word(x, k):
    bits = []
    for _ in range(k):
        b = x & 1
        bits.append(b)
        x = ((3*x + 1) if b else x) >> 1
    return x, bits


def test(k, m, q, d, z):
    x = d*z
    u, bits = word(x, k)
    j = sum(bits)
    offset = (u << k) - x*3**j
    assert offset >= 0
    assert word(x % (1 << k), k)[1] == bits
    if j < q:
        return j
    y, rem = divmod(z*3**(j-q) + offset, 1 << k)
    assert rem == 0 and y >= 1
    if j == q and 1 <= z <= 1 << k:
        assert y == 1 + (offset >> k)
    assert (u-y) % (1 << m) == 0
    _, large = word(u, m)
    end, small = word(y, m)
    assert large == small
    t = m//2
    at, first = word(y, t)
    alt = all(a != b for a, b in zip(small[t:], small[t+1:]))
    assert alt == (at % (1 << (m-t)) in (1, 2))
    if (y+1) * 3**t <= 1 << m:
        assert at < 1 << (m-t)
        assert alt == (at in (1, 2))
    if not alt:
        # A hit before date t would force alternation.
        assert at * 2**t * 3**sum(first) <= y * 10**sum(first)
    assert end >= 1
    return j


def main():
    rng = Random(2901)
    for k in (8, 10, 12, 14, 16, 32, 64, 96, 128, 256, 1024):
        l = isqrt(isqrt(k**3))
        q = k//2
        while (k-2*q)**5 < 32*k**3:
            q -= 1
        assert q >= 0
        m = 4*k
        d = (1 << (k+m)) + pow(3**q, -1, 1 << (k+m))
        retained = 0
        number = 1 << k if k <= 12 else 200
        for i in range(number):
            w = (1 << l) + rng.getrandbits(l)
            b = i if k <= 12 else rng.getrandbits(k)
            z = (w << k) + b
            assert d*z >= 1 << (k+m+k+l)
            retained += test(k, m, q, d, z) >= q
        if k <= 12:
            assert retained == sum(comb(k, j) for j in range(q, k+1))
        print("unconditioned k", k, "checked", number, "nonnegative exponent", retained)
    for k in range(3, 15):
        m = k + 2
        q = k//2
        d = pow(3**q, -1, 1 << (k+m))
        central = sum(test(k, m, q, d, z) == q for z in range(1, (1 << k)+1))
        assert central == comb(k, q)
        print("fixed weight k", k, "checked", 1 << k, "central", central)


if __name__ == "__main__":
    main()
