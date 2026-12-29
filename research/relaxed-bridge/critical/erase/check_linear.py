"""Exact arithmetic checks for Linear.md. Python 3, no optimization."""

from itertools import product

B, U = 6, 4096
P, Q = 3**B, 2**U
D3 = 3**3*2**(2+2*P)


def check_two_steps():
    counts = [0, 0]
    for v in (Q, 2*Q):
        for a in range(-(P//2), P//2+1):
            if a == 0:
                continue
            if (D3*a) % P:
                counts[0] += 1
                continue
            for b in range(P):
                z = D3*(v*a+P*b) % (P*P)
                assert z % P == 0 and z != 0
                counts[1] += 1
    return counts


def check_paths():
    # Smaller alphabet for exhaustive path tests; retain valuation < log_3 P.
    p, q, d, n = 9, 2**12, 3*2**7, 3
    count = 0
    for D in (3, 5, 15):
        N = D*p**n
        for bits in product((0, 1), repeat=n):
            vs = [q << bit for bit in bits]
            us = [q]+vs[::-1]
            inverses = [pow(v, -1, N) for v in us]
            lifts = {}
            for l in range(N):
                z = []
                h = 2*l
                for inv in inverses:
                    h = h*inv % N
                    z.append(h)
                    h *= p
                z.reverse()
                assert (z[0] == 0) == (l % D == 0)
                for j, v in enumerate(vs):
                    assert (p*z[j+1]-v*z[j]) % N == 0
                for j in range(1, n+1):
                    key = (z[0], j, d*z[j] % N)
                    if key not in lifts:
                        lifts[key] = (z[j-1], set())
                    prev, endings = lifts[key]
                    assert prev == z[j-1]
                    endings.add(z[j])
                    assert len(endings) <= 3
                count += 1
    return count

def iterate(y, length, avoid=None):
    odd = 0
    for _ in range(length):
        assert y != avoid
        if y & 1:
            y = 3*y+1
            odd += 1
        y //= 2
    return y, odd


def letters(t, r, total):
    E = (total, 3000, 2990, 3+2*P+2*t, 3+2*r, 1, 0)
    return tuple(a-b for a, b in zip(E, E[1:]))


FIXED = (1 << 3000)+(3 << 2990)+3**4*2+3**5
A = [9 << (3+2*P+2*t) for t in range(P)]
C = [27 << (3+2*r) for r in range(P)]
A0 = (FIXED+A[0]+C[0])*pow(Q, -1, 27) % 27


def solution(goal, D, U2):
    # Solve U2*a1 + P*a2 congruent to goal modulo P^2*D.
    # a2 always lies in one coset modulo 27.
    goal -= (U2+P)*FIXED
    low = 27*P
    first = {U2*x % low: i for i, x in enumerate(A)}
    assert len(first) == P
    last = {y % (D*P): i for i, y in enumerate(C)}
    for r, y in enumerate(C):
        t = first[(goal-U2*y-P*A[0]) % low]
        target, rem = divmod(goal-U2*(A[t]+y), P)
        assert rem == 0
        for s, x in enumerate(A):
            z = last.get((target-x) % (D*P))
            if z is not None:
                assert (U2*(A[t]+y)+P*(x+C[z])-goal) % (D*P**2) == 0
                return letters(t, r, U)+letters(s, z, U+(U2 == 2*Q))
    raise ValueError((D, U2 == 2*Q))

def check_visits():
    visits = 0
    smallest = 10**9
    for m, v, q, s, z, bit in product((0, 3, 5), (0, 1), (1, 5, 7), (0, 7), (1, 17), (0, 1)):
        M = 2**m*3**v*q
        s %= M
        y0, p = iterate(s, m)
        D = q*3**(v+p)
        S, R = 2*U+512, 24
        H = S-m-2*U-bit
        h = next(i for i in range(1, 163) if (2**H*z-2**i-3-9*A0) % 243 == 0)
        prep = (2**H*z-2**h-3)//9
        U2 = Q << bit
        gaps = solution(prep*Q*U2-P*P*y0, D, U2)
        y = z
        for e in (H-h, h)+gaps:
            assert e > 0
            y, rem = divmod((y << e)-1, 3)
            assert rem == 0 and y > z and y & 1
        assert (y-y0) % D == 0
        w = s+2**m*((y-y0)//3**p)
        J = p+2+2*B
        assert w % M == s
        assert iterate(w, S, avoid=z) == (z, J)
        assert (2**R-1)*2**S*z <= 2**R*3**J*w < 2**(R+S)*z
        visits += 1
        smallest = min(smallest, w.bit_length())
    return visits, smallest


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without Python -O.")
    print("First and second vanishing factors:", check_two_steps())
    print("Variable path and stopping checks:", check_paths())
    print("First visits and shortest start bit size:", check_visits())
