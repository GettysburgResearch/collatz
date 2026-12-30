"""Finite identities for Branches.md, using standard-library arithmetic."""
from fractions import Fraction
from functools import lru_cache


def odd_step(y):
    v = 3*y+1
    g = (v & -v).bit_length()-1
    return v >> g, g


def legal(y, g):
    return ((y << g)-1) % 3 == 0


def parent(y, g):
    assert legal(y, g)
    x = ((y << g)-1)//3
    assert odd_step(x) == (y, g)
    return x


@lru_cache(maxsize=None)
def incoming(r, z):
    if r < 0:
        return Fraction(0)
    if r == 0:
        return Fraction(1)
    q = 3**(r-1)
    assert 0 <= z < 3*q
    period = 2*q
    assert pow(2, period, 3*q) == 1
    ans = Fraction(0)
    for g in range(1, period+1):
        if legal(z, g):
            v = ((z << g)-1)//3 % q
            ans += 3 * (1 << (period-g)) * incoming(r-1, v)
    return ans / ((1 << period)-1)


def h(r, y):
    return Fraction(0) if r < 0 else incoming(r, y % 3**r)


def competitor(r, y, gap):
    if r == 0:
        return Fraction(1)
    q = 3**(r-1)
    period = 2*q
    total = Fraction(0)
    for g in range(1, period+1):
        if legal(y, g):
            weight = Fraction(1 << (period-g), (1 << period)-1)
            if (gap-g) % period == 0:
                assert gap >= g
                weight -= Fraction(1, 1 << gap)
            total += 3*weight*h(r-1, parent(y, g))
    return total


def records(gaps):
    # s_j-s_i > sqrt(3) (j-i), i<j, tested by exact squaring.
    s = [0]
    for g in gaps:
        s.append(s[-1]+g)
    cut = 0
    for j in range(1, len(s)):
        if (s[j]-s[cut])**2 > 3*(j-cut)**2:
            cut = j
    return cut


def inverse(y, r, forbidden):
    if r == 0:
        yield y, ()
        return
    for g in range(1, 7):
        if g == forbidden or not legal(y, g):
            continue
        for x, tail in inverse(parent(y, g), r-1, None):
            yield x, (g,) + tail


def above(gaps):
    return all(sum(gaps[:j])**2 > 3*j*j for j in range(1, len(gaps)+1))


def check_cut(y, gap, r):
    # Exhaust the finite tree, and build it separately as records plus cones.
    direct = {}
    for x, gs in inverse(y, r, gap):
        dates = gs[::-1]
        j = records(dates)
        z = x
        for g in dates[:j]:
            z, d = odd_step(z)
            assert d == g
        assert x not in direct
        direct[x] = (z, j, Fraction(3**r, y << sum(gs)))
    split = {}
    for length in range(r+1):
        for z, outer in inverse(y, length, gap):
            forward = outer[::-1]
            if any(sum(forward[:j])**2 > 3*j*j for j in range(1, length+1)):
                continue
            j = r-length
            for x, inner in inverse(z, j, gap if length == 0 else None):
                if not above(inner):
                    continue
                assert x not in split
                den = Fraction(y << sum(outer), 3**length)
                split[x] = (z, j, Fraction(3**j, 1 << sum(inner))/den)
    assert direct == split
    return len(direct)


def trit(rational, q):
    return rational.numerator * pow(rational.denominator, -1, q) % q


def check_controls():
    # Average the excluded row over each initial trit cylinder.
    checks = lifts = 0
    periods = [(1,), (1, 2), (1, 1, 2), (1, 2, 1, 1, 2),
               (1, 1, 1, 2, 1, 1, 4)]
    for word in periods:
        d = 3**len(word) - 2**sum(word)
        assert d > 0 and d % 2 == 1 and d % 3 != 0
        b = s = 0
        for g in word:
            b = 3*b + (1 << s)
            s += g
        y = start = Fraction(-b, d)
        for i, g in enumerate(word, 1):
            y = (3*y+1)/(1 << g)
            assert y <= -1 and d % y.denominator == 0
            assert y.numerator % 2 and y.numerator % 3
            for r in range(1, 6):
                q = 3**max(0, r-i)
                c = trit(y, 3**i)
                c += 3**i * (1-c % 2)
                expected = competitor(min(i, r), c, g)
                values = [competitor(r, c+2*3**i*j, g) for j in range(q)]
                assert sum(values, Fraction(0)) == q*expected
                checks += q
        assert y == start
        for n in (1, 2, 3):
            prefix = (word*n)[:n]
            for prec in (1, 2, 3):
                q = 3**(n+1+prec)
                for z in range(3**prec):
                    val = z
                    for g in prefix:
                        val = (3*val+1)*pow(2, -g, q) % q
                    residue = (3*val+1) % q
                    e = next(t for t in range(2, 2*q+2, 2)
                             if pow(2, t, q) == residue)
                    e += 2*q
                    x = ((1 << e)-1)//3
                    for g in reversed(prefix):
                        x = parent(x, g)
                    assert x > 0 and x % 2 and x % 3**prec == z
                    for g in prefix:
                        x, gap = odd_step(x)
                        assert gap == g
                    assert 3*x+1 == (1 << e)
                    assert odd_step(x) == (1, e)
                    lifts += 1
    print(f"Periodic templates checked: {periods}")
    print(f"Conditional first-gap control rows checked: {checks}")
    print(f"Terminating positive lifts checked: {lifts}")


def main():
    rows = counts = 0
    for launch in [1, 7, 27, 97, 871]:
        y = launch
        gain = Fraction(1)
        low = None
        for i in range(1, 17):
            prev = y
            y, gap = odd_step(prev)
            a = Fraction(3, 1 << gap)
            gain *= a
            for r in range(6):
                b = competitor(r, y, gap)
                assert b >= 0 and b == h(r, y)-a*h(r-1, prev)
                if r == 5:
                    v = b / gain
                    low = v if low is None else min(low, v)
                rows += 1
            for r in range(6):
                counts += check_cut(y, gap, r)
        print(f"launch {launch}: minimum through odd date 16 of b_i(5) = {float(low):.9g}")
    print(f"Exact geometric rows checked: {rows}")
    print(f"Words in bounded trees checked against the record split: {counts}")
    check_controls()


if __name__ == "__main__":
    main()
