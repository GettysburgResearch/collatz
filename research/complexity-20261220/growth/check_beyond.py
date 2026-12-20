"""Finite stress tests for BEYOND.md. Python 3.10+, no external inputs.

Checks all first-collision couplings induced by small word pairs, including
the integrality, zero-exponent score estimate, and independent swap formulas.
No finite test verifies the asymptotic exponent.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import product


@lru_cache(maxsize=None)
def data(w):
    q, d = 0, 0
    for i, a in enumerate(w):
        if a:
            q += 1
            d = 3 * d + (1 << i)
    return q, d, Fraction(d, 3**q)


def pow3(e):
    return Fraction(3) ** e


def check(u, v, excess, k):
    _, _, ru = data(u)
    _, _, rv = data(v)
    residual = rv - pow3(-excess) * ru
    assert residual == -k * pow3(-excess)
    e, c = -excess, k * pow3(-excess)
    m, swaps = 0, 0
    for i, (a, b) in enumerate(zip(u, v)):
        assert c.denominator % 2
        if not e:
            assert c and c.denominator == 1
        assert b == a ^ (c.numerator % 2)
        m += bool(e or a != b)
        if e and a == b and i+1 < len(u) and u[i+1] == v[i+1] == 1-a:
            def flip(w):
                return w[:i] + w[i:i+2][::-1] + w[i+2:]
            ju, jv = sum(u[:i]), sum(v[:i])
            changed = data(flip(v))[2] - pow3(-excess) * data(flip(u))[2]
            diff = abs(changed - residual)
            expected = Fraction(1 << i, 3) * abs(pow3(-jv) - pow3(-ju-excess))
            scale = Fraction(1 << i, 3**min(jv, ju+excess))
            assert diff == expected
            assert Fraction(2, 9) * scale <= diff <= scale / 3
            swaps += 1
        e += b-a
        c = (3**b * c + b - pow3(e)*a) / 2
    assert e == c == 0
    assert 3**sum(u) <= 1 << (len(u) + 3*m)
    return swaps


def enumeration(n):
    words = tuple(product((0, 1), repeat=n))
    pairs = swaps = 0
    for u in words:
        q, d, _ = data(u)
        for v in words:
            if u[-1] == v[-1]:
                continue
            b, dv, _ = data(v)
            if b < q or (d-dv) % 3**q:
                continue
            pairs += 1
            swaps += check(u, v, b-q, (d-dv) // 3**q)
    return pairs, swaps


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to activate checks.")
    print("length first_meetings mixed_swaps")
    totals = [0, 0]
    for n in range(1, 11):
        counts = enumeration(n)
        print(n, *counts)
        totals = [a+b for a, b in zip(totals, counts)]
    assert all(totals)
    print("total", *totals)
