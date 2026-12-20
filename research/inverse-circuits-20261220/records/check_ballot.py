"""Exact ballot counts and certified fixed-point brackets. Python 3.10+."""
from math import comb, pi, sin, tan
import sys

from check_flux import step

UNIT = 2**64


def ballot_residues(t, h):
    """Build from the right with all nonempty suffix heights positive."""
    assert 1 <= h <= t and (t-h) % 2 == 0
    q = (t+h)//2
    n = 2**t
    inv = [pow(3, -j, n) for j in range(q+1)]

    def visit(i, j, excess, x):
        if i == 0:
            assert j == 0 and excess == h
            yield x % n
            return
        if j:
            yield from visit(i-1, j-1, excess+1, x-(inv[j] << (i-1)))
        if j < i and excess > 1:
            yield from visit(i-1, j, excess-1, x)
    yield from visit(t, q, 0, 0)


def passage(x, t, h, sign):
    z = 0
    for k in range(1, t+1):
        odd = x & 1
        z += 2*odd-1
        x = ((3*x+sign)//2 if odd else x//2)
        if z == h:
            return k == t
    return False


def example(t, h):
    n = 2**t
    total = low = high = 0
    for x in ballot_residues(t, h):
        assert 0 < x < n
        if t * 3**((t+h)//2)*x < n:
            v, seen = x, set()
            for _ in range(t):
                assert v != 1
                seen.add(v)
                v = step(v)
            assert len(seen) < t
        total += 1
        low += UNIT//x
        high += UNIT//(n-x)
    assert t*total == h*comb(t, (t+h)//2)
    # Each true sum lies in [reported_integer, reported_integer+total]/UNIT.
    print((t, h), "count", total, "integer lower sums", low, high,
          "approx", f"{low/UNIT:.8f}", f"{high/UNIT:.8f}")


def check(t, h):
    n = 2**t
    xs = set(ballot_residues(t, h))
    assert xs == {x for x in range(1, n) if passage(x, t, h, 1)}
    assert {n-x for x in xs} == {x for x in range(1, n) if passage(x, t, h, -1)}
    assert t*len(xs) == h*comb(t, (t+h)//2)
    if t <= 7:
        # Floating sanity check only. The proof uses the geometric series.
        for x in xs:
            rhs = sum((1-2*a/n)*sin(2*pi*a*x/n) for a in range(1, n))
            assert abs(rhs-1/tan(pi*x/n)) < 1e-9


def check_band():
    # Floating checks of the finite kernel only. Use arbitrary small bandwidths.
    n, low, high = 257, 8, 96
    def d(a, b):
        return 2*max(0, 1-a/(2*b))-max(0, 1-a/b)
    for x in range(1, n):
        u = pi*x/n
        def fejer(b):
            return pi/n*(1/tan(u)-sin(2*b*u)/(2*b*sin(u)**2))
        def plateau(b):
            return 2*fejer(2*b)-fejer(b)
        value = 2*pi/n*sum((d(a, high)-d(a, low))*sin(2*a*u)
                           for a in range(low+1, 2*high))
        assert abs(plateau(high)-plateau(low)-value) < 1e-10


def factor(x, t, h):
    # Scan up to first hit of 1 so all records above 2 are known.
    y = z = x
    j = b = q = height = 0
    heights = [0]
    for i in range(1, 10001):
        q += z & 1
        z = step(z)
        heights.append(2*q-i)
        if 11*i-20*q > b and z > 2:
            j, y, b, height = i, z, 11*i-20*q, heights[-1]
        if z == 1:
            break
    else:
        raise AssertionError(x)
    if j >= t:
        return None
    if max(heights[:j+1]) >= h:
        return False
    return passage(y, t-j, h-height, 1)


if __name__ == "__main__":
    check_band()
    for t in range(1, 14):
        for h in range(1+(1-t % 2), t+1, 2):
            check(t, h)
    for t, h in [(8, 4), (10, 2), (15, 3), (27, 9), (64, 16)]:
        for x in range(3, min(2**t, 8192)):
            answer = factor(x, t, h)
            if answer is not None:
                assert answer == passage(x, t, h, 1)
    for m in range(1, 5):
        example(5*m, m)
    for m in [1, 2]:
        example(m**3, m**2)
    if "--long" in sys.argv:
        example(25, 5)
        example(27, 9)
