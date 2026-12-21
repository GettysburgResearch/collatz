"""Single-query reduction of MARGIN.md using exact integer comparisons.

The prefix list is a finite certificate. Its source words are reconstructed
and checked here. This reference encoder is sequential Python. Uniformity
of the parallel version is a separate mathematical assertion.
"""
from itertools import count
from fractions import Fraction
from random import Random

NUM = (1586131, 5230367, 3363611, 3562739, 4391711, 2579647,
       3975035, 1691731, 2184691, 2505971, 3206591, 3455387,
       2670163, 2737343, 2845699, 3307547, 3666419, 4338779,
       3364451, 2559491, 4351679, 3570947, 3225599, 3462035,
       3457403, 2477555, 2051443, 4076339, 3048731, 3469435,
       2683327, 2558419, 3158395, 2699635, 3281939, 4006399)
MOD = 3**13


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def certificate():
    for c in NUM:
        x = -c*pow(MOD, -1, 1 << 20) % (1 << 20)
        y, q = x, 0
        for k in range(1, 21):
            q += y % 2
            y = step(y)
            assert 3**q > 1 << k
        assert q == 13 and y*(1 << 20) == x*MOD+c
    assert 2*(max(NUM)-min(NUM)) < 1 << 23
    checked = 0
    for u in range(1, (MOD+1)//2):
        if not u % 3:
            continue
        checked += 1
        near = far = 0
        for c in NUM[1:]:
            p = (c-NUM[0])*u % MOD
            if 2*p < MOD:
                near = max(near, p)
            else:
                far = max(far, MOD-p)
            if 2*(near+far) > MOD:
                break
        assert 2*(near+far) > MOD
    return checked


def gap(k):
    # A positive lower bound on max(r,1/r)-1 for r=3^j/2^i != 1.
    eps = Fraction(1)
    for j in range(1, k+1):
        p = 3**j
        b = 1 << (p.bit_length()-1)
        eps = min(eps, Fraction(p-b, b), Fraction(2*b-p, p))
    return eps


def schedule(t, A, B):
    assert Fraction(3)**A >= Fraction(2)**B
    eps = gap(abs(A)+abs(B)+t)
    for a in count(max(13,A+13)):
        b = (3**(a-A)).bit_length()-1+B
        n = b+t
        if b < a+7 or n < 23:
            continue
        if (3**(a-A) <= (1+eps/4)*(1 << (b-B))
                and 4*n < eps*(1 << (n-1))):
            return a, b


def encode(x, t, A, B, ab=None):
    assert t >= 1 and x >= 1 and Fraction(3)**A >= Fraction(2)**B
    a, b = ab or schedule(t, A, B)
    n = b+t
    # From the end of the twenty steps, do a-13 odds then b-a-7 evens.
    mod = 1 << (n-20)
    y = ((((x << (b-a-7))+1) * pow(3, 13-a, mod) << (a-13)) - 1) % mod
    inv = pow(MOD, -1, 1 << n)
    for c in NUM:
        z = ((y << 20)-c)*inv % (1 << n)
        if z.bit_length() == n:
            return z
    raise AssertionError("No leading bit")


def validate(x, t, A, B, ab):
    a, b = ab
    z = encode(x, t, A, B, ab)
    y, cnt = z, 0
    for _ in range(b):
        cnt += y % 2
        y = step(y)
        assert y > z
    assert cnt == a and (x-y) % (1 << t) == 0
    c = 0
    xin = x
    want = got = None
    for j in range(1, t+1):
        assert xin % 2 == y % 2
        c += xin % 2
        xin, y = step(xin), step(y)
        if want is None and Fraction(3)**(A+c) < Fraction(2)**(B+j):
            want = j
        if got is None and y < z:
            got = j
    assert want == got
    return z.bit_length()


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    print("Trit multipliers up to reflection:", certificate())
    cases = longest = 0
    for t in range(1, 10):
        for A in range(6):
            for B in range((3**A).bit_length()):
                ab = schedule(t, A, B)
                for x in range(1, 2**t+1):
                    longest = max(longest, validate(x, t, A, B, ab))
                    cases += 1
    rng = Random(120212)
    for t in range(1, 8):
        for B in range(1, t+1):
            for A in range(B+1):
                if 3**A > 1 << B:
                    continue
                ab = schedule(t, -A, -B)
                for x in range(1, 2**t+1):
                    longest = max(longest, validate(x, t, -A, -B, ab))
                    cases += 1
    for _ in range(250):
        t = rng.randint(10, 130)
        A = rng.randrange(31)
        B = rng.randrange((3**A).bit_length())
        n = validate(1+rng.getrandbits(2*t), t, A, B, schedule(t, A, B))
        longest = max(longest, n)
        cases += 1
    print("Exact first-date comparisons:", cases, "largest output length:", longest)
