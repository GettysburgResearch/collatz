"""Exact small clock matches and an independent residue-code test."""
from random import Random


def need(condition):
    if not condition:
        raise ArithmeticError("failed clock match")


def path(x, n):
    z, p, c = x, 1, 0
    out = [(z, p, c)]
    for t in range(n):
        f = z & 1
        z = (3**f*z+f)//2
        p *= 3**f
        c = 3**f*c+(f << t)
        need(z << (t+1) == p*x+c)
        out.append((z, p, c))
    return out


def first_cross(P, t, q, j):
    for a in range(t):
        p = P[a][1]
        # h_1(a) >= h_2(t) + j, with q=3^Q_2(t)
        if (q << a) >= (p << (t+j)):
            need((q << a) < (p << (t+j+1)))
            return a
    raise ArithmeticError("crossing missing")


def part(P, a, b):
    _, p, c = P[a]
    _, q, d = P[b]
    num = d-(q//p)*c
    need(q % p == 0 and num % (1 << a) == 0)
    return num >> a


def matches():
    rng = Random(234)
    count = 0
    n = 512
    for _ in range(900):
        x = rng.getrandbits(n)
        left, right = path(x, n), path(x+1, n)
        for t in range(50, n):
            for P, Q, C in [(left, right, -1), (right, left, 1)]:
                y, p, c = P[t]
                z, q, d = Q[t]
                if q <= p or q >= (1 << t):
                    continue
                u = q//p
                for m in (5, 6, 7):
                    if (u-1) % (1 << m) or (y-z) % (1 << m):
                        continue
                    E = u*y-z
                    need(E % (1 << m) == 0 and (E << t) == q*C+u*c-d)
                    a = first_cross(P, t, q, 0)
                    b = first_cross(P, t, q, (m+1)//2)
                    need(0 <= a < b < t)
                    _, pa, ca = P[a]
                    _, pb, _ = P[b]
                    X, Z = part(P, a, b), part(P, b, t)
                    need((E << t) == (q//pb*X << a) + (u*Z << b)
                         + q//pa*ca + q*C-d)
                    count += 1
    need(count > 100)
    return count


def code():
    # Generate model instances of (10) at higher precision, scaling
    # by 2^(L-d_b) to do the entire decoder in integer arithmetic.
    rng = Random(235)
    count = 0
    for m in range(64, 129, 8):
        for _ in range(1000):
            b = rng.randrange(m//2, 5*m//8+1)
            length = rng.randrange(b, 7*m)
            scale = 1 << (length-b)
            eps = scale << (m//8+2)
            M = scale << m
            R = 13 << length
            P = 1 << (length-m//4)
            need(R+2*eps < M and 2*eps < P)
            # Simulate the sum of thirteen bounded nonnegative carries.
            X = sum(rng.randrange((1 << length)+1) for _ in range(13))
            k = rng.randrange(-M, M)
            Z = M*k-X+rng.randrange(-eps, eps+1)
            residue = X % P
            # Only the residue and known later contribution are read.
            low_k = -((eps-Z)//M)
            high_k = (R+Z+eps)//M
            need(low_k == high_k)
            lo = M*low_k-Z-eps
            recovered = lo+(residue-lo) % P
            need(recovered == X)
            count += 1
    return count


if __name__ == "__main__":
    print("clock matches", matches())
    print("code recoveries", code())
