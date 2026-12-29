"""Exact finite diagnostics for NearLinear.md. Run without Python -O."""

from collections import defaultdict
from fractions import Fraction
from itertools import product


def check_rows():
    total = 0
    for b in range(1, 11):
        P = 3**b
        seen = set()
        y = 0
        for _ in range(P):
            seen.add(y)
            y = (4*y+1) % P
        assert len(seen) == P and y == 0
        total += len(seen)
    # Terminal products distinguish paths even at a nonzero start.
    paths = 0
    for P, n in ((3, 6), (9, 4), (27, 3)):
        Q = 2**12
        for D in (3, 5, 21):
            N = D*P**n
            points = set()
            for l in range(N):
                a = 2*l*pow(Q, -n-1, D) % D
                b = 2*l*pow(Q, -1, N) % N
                assert (P**n*b-Q**n*a*(N//D)) % N == 0
                assert (a == 0) == (l % D == 0)
                points.add(b)
            assert len(points) == N
            paths += N
    return total, paths


def probe_lower_count(h, t):
    # Sweep all x in [1/4,1/2], treating closed endpoint ties conservatively.
    left, right = Fraction(1, 4), Fraction(1, 2)
    events = defaultdict(int)
    y = 1
    for i in range(h):
        denom = 1 << (y.bit_length()-1)
        scale = (8 << t)*y
        for r in range((1 << t)+1):
            start = max(left, Fraction((8*r+1)*denom, scale))
            end = min(right, Fraction((8*r+7)*denom, scale))
            if start < end:
                events[start] += 1
                events[end] -= 1
        y *= 3
    count = 0
    minimum = h
    for x, change in sorted(events.items()):
        count += change
        if x < right:
            minimum = min(count, minimum)
    assert left in events and right in events and count == 0
    assert minimum*8 >= h
    return minimum

def iterate(y, count, avoid=None):
    odds = 0
    for _ in range(count):
        assert y != avoid
        if y & 1:
            odds += 1
            y = 3*y+1
        y //= 2
    return y, odds


def check_visits():
    # Small analogue with only the two permutation positions and the last flip.
    b, n, u = 4, 2, 340
    P, Q = 3**b, 2**u
    digits = []
    for t1, t2, tail in product(range(P), range(P), (1, 2)):
        E1, E2 = 3+2*P+2*t1, 3+2*t2
        a = 2**E1+3*2**E2+9*2**tail+27
        digits.append((a, (u-E1, E1-E2, E2-tail, tail)))
    assert len(set(a for a, _ in digits)) == 2*P**2
    visits = 0
    for m, v, q, s, z in product((0, 2, 4), (0, 1), (1, 5), (0, 7), (1, 5, 17)):
        M = 2**m*3**v*q
        s %= M
        top, p = iterate(s, m)
        D = q*3**(v+p)
        mod = D*P**n
        R = 10
        H = 256
        S, J = m+H+u*n, p+2+b*n
        h = next(h for h in range(1, 19)
                 if (2**H*z-2**h-3-9*2) % 27 == 0)
        a0 = (2**H*z-2**h-3)//9
        goal = (a0-P**n*pow(Q, -n, mod)*top) % mod
        right = {a*P*pow(Q, -2, mod) % mod: word for a, word in digits}
        for a, word in digits:
            other = right.get((goal-a*pow(Q, -1, mod)) % mod)
            if other is not None:
                break
        else:
            raise AssertionError((M, s, z))
        y = z
        for e in (H-h, h)+word+other:
            y, rem = divmod((y << e)-1, 3)
            assert rem == 0 and y > z and y & 1
        assert (y-top) % D == 0
        w = s+2**m*((y-top)//3**p)
        assert w % M == s and iterate(w, S, avoid=z) == (z, J)
        assert ((2**R-1)*2**S*z <= 2**R*3**J*w < 2**(R+S)*z)
        visits += 1
    return visits


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Please run without -O.")
    print("Permutation entries, paths", check_rows())
    print("Probe minima of 512", [probe_lower_count(512, t) for t in range(4, 7)])
    print("First visits", check_visits())
