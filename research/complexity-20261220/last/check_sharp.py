"""Small exact and numerical checks for SHARP, CUTOFF, KERNEL and TYPICAL.

Standard library only. Numerical Fourier tolerances are not certificates.
"""
from collections import Counter
from cmath import exp, pi
from fractions import Fraction
from itertools import product
from math import gcd


def T(x):
    return (3*x+1)//2 if x & 1 else x//2


def state(x, n):
    q = 0
    for _ in range(n):
        q += x & 1
        x = T(x)
    return q, x


def centered(k, m):
    return (k+m//2-1) % m-m//2+1 if m > 1 else 0


def root(a, b):
    return exp(-2j*pi*(a % b)/b)


def fourier(f):
    m = len(f)
    return [sum(v * root(k*x, m) for x, v in enumerate(f))/m for k in range(m)]


def check_operator():
    z = exp(0.734j)
    F = [1]
    for s in range(1, 9):
        m = 2**s
        f = [z**state(x, s)[0] for x in range(m)]
        G = fourier(f)
        assert abs(sum(abs(a)**2 for a in G)-1) < 1e-10
        for k in range(m):
            r = k * pow(3, -1, m) % m
            a = (F[k % (m//2)] + z*root(-r, m)*F[r % (m//2)])/2
            assert abs(a-G[k]) < 1e-11
        F = G


def check_paths():
    # All lifted paths in eight steps. Test exactness, telescoping and
    # block jump bounds for several block sizes. Not a large-K test.
    count = 0
    for path in product(range(4), repeat=8):
        k = [0]
        for i, e in enumerate(path):
            k.append(centered(3**(e & 1)*k[-1] + (e >> 1)*2**i, 2**(i+1)))
        for l in (1, 2, 4):
            total = 0
            for u in range(0, 8, l):
                d = sum(e & 1 for e in path[u:u+l])
                V, rem = divmod(k[u+l]-3**d*k[u], 2**u)
                assert rem == 0 and abs(V) <= 3**l
                if k[u+l] % 3**l == 0 and 2*abs(k[u+l]) < 2**u:
                    assert V == 0
                total = 3**d*total + V*2**u
            assert total == k[-1]
        count += 1
    return count


def check_coefficients():
    tests = 0
    for t, L, M, start in [(5, 3, 9, 1), (6, 2, 15, 3481), (5, 2, 7, 10**12)]:
        m0 = 2**t
        q = 2
        f = [int(q <= state(x, t)[0] < q+2) for x in range(m0)]
        F = fourier(f)
        for m in range(-m0//2+1, m0//2):
            k = m * pow(M, -1, m0) % m0
            if m % M:
                a = gcd(m, M)
                J = M//a
                r = m//a
                assert gcd(J, r) == 1 and (J*k-r) % m0 == 0
                assert gcd((J*k-r)//m0, J) == 1
            for b in range(start, start+M):
                # Before the independent noise. Averaging over a full block
                # leaves the character indexed by 2^L m on the circle.
                val = sum(f[x % m0]*root(m*x, M*m0)
                          for x in range(b, b+M*m0*2**L, M))/(m0*2**L)
                assert abs(val-F[k]*root((m-M*k)*b, M*m0)) < 1e-10
                if m % M == 0 and abs(m) < m0//2:
                    assert abs(val-F[k]) < 1e-10
                tests += 1
    return tests


def check_bins():
    count = 0
    for t, L, M, b in [(6, 5, 9, 1), (8, 4, 7, 2641), (5, 6, 15, 10**15)]:
        for low in range(2**t):
            q, y = state(b+M*low, t)
            g0 = q-q % 3
            n0 = M*3**g0
            x = ((b+M*low)*3**g0*7 + 3*2**t)//(7*2**t)
            d = y - 3**(q-g0)*x
            assert abs(d)*2**t <= 3**(q-g0)*2**t + y*2**t-3**q*(b+M*low)
            assert len({(x+n0*h) % 2**L for h in range(2**L)}) == 2**L
            for high in range(2**L):
                v = b+M*(low+2**t*high)
                r, a = state(v, t)
                u = x + n0*high
                assert r == q and a == 3**(q-g0)*u+d
                w, z = state(u, L)
                joint = state(v, t+L) == (w+g0, z)
                w1, z1 = state(u+2**L, L)
                w2, z2 = state(a+3**(q-g0)*2**L, L)
                assert joint == ((w1+g0, z1) == (q+w2, z2))
                count += 1
    return count


def check_tape_classes():
    tests = 0
    for t, a in [(3, 2), (5, 1), (6, 3)]:
        for x0 in range(1, 3**a * 2**t, 2):
            q0, y0 = state(x0, t)
            for i in range(6):
                x = x0 + 3**a * 2**t * i
                assert state(x, t) == (q0, y0 + 3**(q0+a)*i)
                tests += 1
    return tests


def stationary(r):
    if r == 0:
        return [Fraction(1)]
    p = stationary(r-1)
    m = 3**r
    out = [Fraction(0)]*m
    period = 2*3**(r-1)
    for i in range(1, period+1):
        w = Fraction(2**(period-i), 2**period-1)
        for j, mass in enumerate(p):
            out[(1+3*j)*pow(2, -i, m) % m] += w*mass
    assert sum(out) == 1
    nxt = [Fraction(0)]*m
    for x, mass in enumerate(out):
        for e in (0, 1):
            nxt[(3**e*x+e)*pow(2, -1, m) % m] += mass/2
    assert out == nxt
    return out


def sample_tv(n, M):
    # Fixed full block, no asymptotic inference.
    laws = [Counter(state(x, n) for x in range(b, M*2**n+1, M))
            for b in range(1, M+1)]
    avg = sum(laws, Counter())
    return max(Fraction(sum(abs(M*law[key]-avg[key]) for key in avg),
                        2*M*2**n) for law in laws)


if __name__ == "__main__":
    check_operator()
    print("lift paths", check_paths())
    print("coefficient identities", check_coefficients())
    print("bin transports", check_bins())
    print("tape transforms", check_tape_classes())
    print("stationary components", len(stationary(4)))
    for n, M in [(10, 3), (14, 3), (12, 9)]:
        print("n", n, "M", M, "max TV", sample_tv(n, M))

