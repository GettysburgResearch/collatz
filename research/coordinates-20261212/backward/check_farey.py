"""Exact checks for ALL_DENOMINATORS and FAREY, with even q included."""

from fractions import Fraction
from itertools import combinations
from math import gcd


def reverse_reading(bits: tuple[int, ...]) -> tuple[int, int, int]:
    """Numerators and denominator of x -> (slope*x+mark)/scale."""
    slope = scale = 1
    mark = 0
    for bit in reversed(bits):
        if bit:
            slope *= 3
            mark = 3*mark + scale
        scale *= 2
    return slope, mark, scale


def prime_factors(q: int) -> tuple[int, int, int]:
    k = d = 0
    while q % 2 == 0:
        q //= 2
        k += 1
    while q % 3 == 0:
        q //= 3
        d += 1
    return k, d, q


def check_split(bits, q, b, m, p, n):
    """Check the removal of arbitrary outer bits and inner gaps."""
    k, d, r = prime_factors(q)
    h = n - sum(bits[:k]) - d
    if h <= 0:
        return False
    cut = k
    while h:
        h -= bits[cut]
        cut += 1
    e = bits[:k]
    es, ei, ed = reverse_reading(e)
    us, ui, ud = reverse_reading(bits[k:cut])
    vs, vi, vd = reverse_reading(bits[cut:])
    assert ed == 2**k and vs == 3**d
    rx, rem = divmod(vs*b + q*vi, vd*ed*vs)
    assert rx > 0 and rem == 0
    m0, rem = divmod(us*rx + r*ui, ud)
    assert m0 > 0 and rem == 0
    assert m == es*vs*m0 + vs*r*ei
    if k:
        assert m % 2 == (e[-1] + m0) % 2
    if d:
        gap = bits[cut:].index(1)+1
        assert (b % 3 == 0) == ((2**gap*rx - r) % 3 == 0)
    assert (gcd(p, q) == 1) == (
        gcd(m0, r) == 1 and (k == 0 or m % 2 != 0) and (d == 0 or b % 3 != 0)
    )
    return True


def verify(n: int, max_t: int, limit: int):
    assert 1 <= limit < 2**n
    harmonic = [Fraction(0)]
    for q in range(1, limit+1):
        harmonic.append(harmonic[-1]+Fraction(1, q))
    words = pairs = splits = hit = tiny = 0
    for t in range(n, max_t+1):
        for cuts in combinations(range(1, t), n-1):
            words += 1
            bits = tuple(int(i == 0 or i in cuts) for i in reversed(range(t)))
            L, mark, D = reverse_reading(bits)
            assert D == 1 << t and L == 3**n
            # A second computation using only the physical gap positions.
            assert mark == sum(3**(n-i-1)*(1 << j)
                               for i, j in enumerate((0, *cuts)))
            a = (-mark*pow(L, -1, D)) % D
            assert 0 < a < D and a % 2
            near = Fraction(0)
            arc = None
            for q in range(1, limit+1):
                pairs += 1
                p, b = divmod(q*a, D)
                m, rem = divmod(L*b+q*mark, D)
                assert rem == 0 and 0 < b < D and m > 0
                splits += check_split(bits, q, b, m, p, n)
                term = Fraction(L, L*b+q*mark)
                assert term == Fraction(L, D*m)
                g = gcd(p, q)
                r = q//g
                if (b//g)*limit < D:
                    near += term
                if g == 1 and b*limit < D:
                    assert arc is None
                    arc = (p, r, b)
                    tiny += int(b*limit**3 < r*D)
            if arc is not None:
                hit += 1
                p, r, b = arc
                assert gcd(p, r) == 1 and r*a-p*D == b
                assert near == harmonic[limit//r]*Fraction(L, L*b+r*mark)
                assert all((k*r*a)//D == k*p for k in range(1, limit//r+1))
            else:
                assert near == 0
    return words, pairs, splits, hit, tiny


def main():
    totals = [0]*5
    for n, t, limit in [(n, 6*n, n) for n in range(1, 5)] + [(5, 17, 24)]:
        totals = [x+y for x, y in zip(totals, verify(n, t, limit))]
    print("words, pairs, positive-core splits, left arcs, cubic microarcs")
    print(*totals)
    print("All passed.")


if __name__ == "__main__":
    main()
