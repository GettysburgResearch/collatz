"""Audit the reduction from arbitrary trajectories to first descent, not a solver."""
from functools import cache
from math import comb
import critical as f


@cache
def schedule(t, q):
    r0 = 2*t + 2
    # Least z with 3**(r0+q+z) < 2**(r0+t+2*z).
    z = 0
    while 3**(r0+q+z) >= 1 << (r0+t+2*z):
        z += 1
    assert 4 <= z <= 5*t
    for r in range(r0, r0+5):
        a = 3**(r+q+z)
        end = a.bit_length()
        L = end-r-t
        if a**2 >= 1 << (2*end-1) and a**8 <= 1 << (8*end-1):
            assert 2*z <= L <= 2*z+3
            return r, L, z
    raise AssertionError("rotation cover")


def seed(x, t, r, H):
    y = 1+((x+1)*pow(3, -r, 1 << t)-1) % (1 << t)
    return ((y + (H << t)) << r)-1


def hit(X):
    y = X
    for _ in range(X.bit_length()):
        y = f.step(y)
        if y < X:
            return True
    return False


def probabilities(t, q):
    """Numbers of free suffixes in the lower and upper events."""
    r, L, z = schedule(t, q)
    lo, hi = 0, 0
    for side in range(2):
        alive = [1]
        a = 3**(r+q)
        for i in range(1, L+1):
            j = r+t+i
            alive = [x+y for x, y in zip([0]+alive, alive+[0])]
            prod = a
            for u in range(i+1):
                bad = prod**8 <= (1 << (8*j-1)) if side == 0 else 3*prod < (1 << (j+1))
                if bad:
                    alive[u] = 0
                prod *= 3
        m = (1 << L)-sum(alive)
        if side == 0:
            lo = m
        else:
            hi = m
    assert (lo-hi)*L >= comb(L,z)
    return lo, hi


def ballot(X, r, t, q, H, L):
    """Twice the answer minus the two calibration bits from the same random tape."""
    a = 3**(r+q)
    below, above = False, False
    for j in range(1, L+1):
        if H >> (j-1) & 1:
            a *= 3
        below |= a**8 <= 1 << (8*(r+t+j)-1)
        above |= 3*a < 1 << (r+t+j+1)
    return 2*hit(X)-int(below)-int(above)


if __name__ == "__main__":
    assert __debug__
    for t in range(1, 61):
        for q in range(t):
            schedule(t, q)
    print("Rotation and rounding: 1830 thresholds")
    for t in range(1, 11):
        for q in range(t):
            probabilities(t, q)
    print("Exact probability gaps: 55 thresholds")
    tests = 0
    for t in range(1, 5):
        for q in range(t):
            r, L, z = schedule(t, q)
            if L > 16:
                continue
            lo, hi = probabilities(t, q)
            for x in range(1, 2**t+1):
                c = f.walk(x, t)[1]
                hits = votes = 0
                for H in range(2**L, 2**(L+1)):
                    X = seed(x, t, r, H)
                    assert X.bit_length() == r+t+L+1
                    hits += hit(X)
                    votes += ballot(X, r, t, q, H, L)
                    tests += 1
                assert hits >= lo if c <= q else hits <= hi
                assert votes == 2*hits-lo-hi
                assert votes >= lo-hi if c <= q else votes <= hi-lo
    print("Individual bit-length first-descent queries checked:", tests)
