"""Exact arithmetic checks for HEIGHT.md. Standard Python 3."""
from fractions import Fraction as Rat
from math import lcm


def move(u, a):
    """Apply the odd map to x = 2u-1, checking its valuation."""
    n = 3*(2*u-1) + 1
    assert u > 1 and n % (2 << a) == (1 << a)
    return ((n >> a) + 1) // 2


def remove(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return n, k


def order(a, b, q):
    k = 1
    while pow(a, k, q) != pow(b, k, q):
        k += 1
    return k


def start(p, r):
    """A positive multiple of p congruent to one modulo r."""
    return p*(r + pow(p, -1, r))


def path(m, e, f, q, L):
    k, l = 3*L, 5*L
    for full in (False, True):
        if full:
            a = 2 + order(2, 1, 3**(f+1)*q)
            u = start(2**(k+e), 3**(f+1)*q)
            v = ((u << a) - (1 << (a-1)) + 1) // 3
            low = [a]
        else:
            u = start(2**(k+e), 3**(l+f))
            v = 1 + 4**l*((u-1)//3**l)
            low = [2]*l
        w = v
        for a in low:
            w = move(w, a)
        assert w == u
        for i in range(k):
            w = move(w, 1)
        assert w % 2**e == (v-1) % 3**f == (w-v) % q == 0
        ratio = Rat(3**(len(low)+k)*v, 2**(sum(low)+k)*w)
        assert ratio <= 1 - Rat(1, (4 if full else 2)*u)
        # Check the two unbounded sequences for a finite number of dates.
        p, r = w, v
        for i in range(1, 12*L+1):
            old = p
            p = move(p - m * ((p >> e) % 2), 1)
            assert p % 2**e == 0 and old < p
            z = next(z for z in (r, r+m, r+2*m) if (z-1) % (3**(f+1)) == 0)
            r1 = 1 + 4*((z-1)//3)
            assert r1 > r and move(r1, 2) == z and (r1-1) % 3**f == 0
            r = r1
            if i % L == 0:
                assert (p-r) % q == 0


def bridge(m, e, f, q, L, ratio):
    # Explicit allowance for the last e ascent moves and bounded descent errors.
    C = 12*m*((3**e + 2**e - 1)//2**e + 1)
    v = 1 + (100*C//3**f)*3**f
    w = start(2**e, q) + m*((ratio*v)//m)
    assert (v-w) % q == 0
    # For this finite test use an interval of width C in place of 1.
    # P_n - 3m <= A**n W <= P_n makes the choice fully rational.
    p, n, l = w, 0, 0
    scale = Rat(1)
    B = Rat(4, 3)**L
    while True:
        while p-3*m > (v+C)*scale*B:
            scale *= B
            l += L
        if n >= e and l >= f and p-3*m > (v+C)*scale and p < (v+2*C)*scale:
            break
        for i in range(L):
            p = move(p-m*((p >> e) % 2), 1)
            n += 1
        assert n < 200000

    word = [1]*n + [2]*l
    c = [v % (1 << e)]
    for a in reversed(word):
        h = (1 << a)*c[-1] - (1 << (a-1)) + 1
        c.append(h*pow(3, -1, 1 << e) % (1 << e))
    c.reverse()
    assert c[0] == 0
    x = w
    for t, a in enumerate(word):
        assert x % (1 << e) == c[t]
        h = (1 << a)*c[t+1] - (1 << (a-1)) + 1
        z = next(x-r*m for r in range(4) if (3*(x-r*m)-h) % (1 << (e+a)) == 0)
        if t < n-e:
            assert z == x-m*((x >> e) % 2)
        x = move(z, a)
    assert v <= x <= v+3*C and (x-v) % m == 0
    return len(word)


if __name__ == "__main__":
    # The single-reset excursion in ENDPOINT.
    for k in range(2, 13):
        d = 2**(k+2)
        n = next(i for i in range(2**k, 2**(k+1)) if (21*pow(3, i+1, d)+1) % d == 0)
        u = 21 << n
        for a in [1]*n + [2] + [1]*k:
            u = move(u, a)
        assert u == 3**k*(21*3**(n+1)+1)//d

    total, runs = 0, 0
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 15, 18, 21, 24, 27,
              30, 36, 45, 60, 84, 120, 180):
        n, e = remove(m, 2)
        q, f = remove(n, 3)
        L = lcm(order(3, 2, q), order(4, 3, q))
        path(m, e, f, q, L)
        for ratio in (Rat(1, 8), Rat(1), Rat(15)):
            total += bridge(m, e, f, q, L, ratio)
            runs += 1
    print("checked", runs, "connections comprising", total, "ordinary moves")
