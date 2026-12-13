"""Finite controls for the equalities in SLOPES, SPECTRUM and AFFINE.

Each comparison is exact. No assertion on an asymptotic error is tested.
"""
from fractions import Fraction as F
from itertools import product


def require(condition):
    if not condition:
        raise RuntimeError("clock control failed")


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


def at(x, h):
    q = 0
    for _ in range(h):
        q += x % 2
        x = T(x)
    return x, q


def first(x, a):
    seen = set()
    while x not in seen:
        if x == a:
            return len(seen)
        seen.add(x)
        x = T(x)
        require(len(seen) < 5000)
    return None


def frames():
    # Check the exact shifts in both coordinates when peeling e steps.
    n = 0
    for z, e, g, c in product(range(50, 55), range(7), range(7),
                              range(-23, 24)):
        w = 2**e*3**g*z+c
        h, b = at(c, e)
        x = 3**(g+b)*z+h
        require(at(w, e) == (x, b))
        for j in (0, 4, 11):
            y, q = at(x, j)
            require(at(w, e+j) == (y, b+q))
            now = 10-e, 11+g
            end = now[0]+e+j, now[1]+b+q
            require(end == (10+j, 11+g+b+q))
            n += 1
    return n


def phases():
    # In units log_2(1), log_2(3), and log_2(y), compare coefficients
    # before exponentiating. The floor parameter m can be arbitrary.
    n = 0
    for t, q, m, c, b in product(range(11), range(8), range(9),
                                 (F(-1, 2), F(0), F(1, 3)),
                                 (F(0), F(1, 7))):
        # frac = log_2(y)+q gamma - t - m, when Z=2^(m+frac).
        # e(c log_2 y) e(q(c gamma+b)) e(-c(m+frac)).
        require((q*b-c*m+c*(t+m), q*c-c*q, c-c)
                == (t*c+q*b, 0, 0))
        n += 1
    return n


def hit_balance():
    # AFFINE (4), before taking the mean limit. z=4,5,7,8,13,16
    # are transient. Checking both parities catches missing endpoints.
    n = 0
    for z in (4, 5, 7, 8, 13, 16):
        require(first(T(z), z) is None)
        for m in (1, 7, 11, 100, 237):
            hit = {x for x in range(1, 2*m+1) if first(x, z) is not None}
            left = sum((F(3*(x % 3 == 2), 2*x-1)-F(1, 2*x))
                       for x in hit if x <= m)
            right = sum(F(1, x)*((T(x) <= m)-(x <= m)) for x in hit)
            if T(z) <= m:
                right -= F(1, z)
            require(left == right)
            n += 1
    return n


def exact_meeting():
    # On two sampled forms compare actual agreement with phase agreement.
    # Before reaching the cycle this differs only on a clock diagonal.
    n = 0
    for x in range(1, 257):
        for y in (5*x, 257-x):
            tx, ty = first(x, 1), first(y, 1)
            require(tx is not None and ty is not None)
            for delay in (0, 2, 5):
                u, v = x, at(y, delay)[0]
                for j in range(max(tx, ty)+3):
                    hit = u == v
                    p = tx-j
                    q = ty-j-delay
                    if p <= 0 and q <= 0:
                        require(hit == ((p-q) % 2 == 0))
                    elif hit:
                        require(p == q or max(p, q) <= 1)
                    u, v = T(u), T(v)
                    n += 1
    return n


if __name__ == "__main__":
    print("Peeled clocks", frames(), "phases", phases(),
          "hit balances", hit_balance(), "meeting comparisons",
          exact_meeting())
