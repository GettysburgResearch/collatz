"""Integer-only finite inputs for PEAK.md. Python 3.10 or later."""
from math import factorial


def constants(k, q, survive):
    def extend(i, j, d, c):
        if j > q or q-j > k-i or (survive and i and d <= 1 << i):
            return
        if i == k:
            yield c
            return
        yield from extend(i+1, j, d, c)
        yield from extend(i+1, j+1, d*3, 3*c+(1 << i))
    return list(extend(0, 0, 1, 0))


def covering():
    # Parity prefixes need no survival.
    for k in range(3, 10):
        q = 3
        m = 3**q
        c = constants(k, q, False)
        g = max(gap(c, a, m) for a in range(m) if a % 3)
        if 4*g < m:
            print("F width, ones, largest gap, modulus", k, q, g, m)
            break
    else:
        raise AssertionError
    # Descending optional search. Extend only multipliers whose preceding
    # prefixes do not already provide the required covering.
    remaining = [0]
    for q in range(1, 14):
        m = 3**q
        k = m.bit_length()-1
        c = constants(k, q, True)
        remaining = [a for t in remaining for a in (t, t+m//3, t+2*m//3)
                     if a % 3 and 100*gap(c, a, m) >= 49*m]
        print("G width, ones, prefixes, uncovered multipliers", k, q, len(c), len(remaining))
    assert not remaining


def gap(c, a, m):
    y = sorted(a*b % m for b in c)
    return max(v-u for u, v in zip(y, y[1:]+[m+y[0]]))


L = 320
S = 10**18
PI = 3141592653589793238  # floor(pi S)


def phases():
    # For allowed odd updates 3^q/2^k <= 2/3. Use a polynomial
    # in x = floor(PI 3^q / 2^k)/S. Round each term down separately.
    values = {}
    factorials = [factorial(j)*S**max(j-1, 0) for j in range(40)]
    assert 3**40*S < factorial(40)
    for k in range(1, L+1):
        v = 1
        q = 0
        while 3*v < 2 << k:
            y = (PI*v) >> k
            assert y < 3*S
            r, i, p = S, 0, 1
            for j in range(1, 40):
                p *= y
                t = p//factorials[j]
                if j % 4 >= 2:
                    t = -t
                if j % 2:
                    i += t
                else:
                    r += t
            values[k, q] = (r, i)
            v *= 3
            q += 1
    return values


def pi_check():
    # Machin's identity with alternating remainders, integer endpoints.
    from fractions import Fraction
    def bounds(n):
        def s(k):
            return sum(Fraction((-1)**j, (2*j+1)*n**(2*j+1)) for j in range(k))
        return s(20), s(21)
    a, b = bounds(5)
    c, d = bounds(239)
    assert PI < S*(16*a-4*d) <= S*(16*b-4*c) < PI+1


def moment(t, table, strict=False):
    # t is a rational cutoff in [1,2], in units of 1/32.
    path = [(S, 0, 1)]

    for k in range(1, L+1):
        nxt = [[0, 0, 0] for _ in range(len(path)+1)]
        u = 1
        for q, (r, i, count) in enumerate(path):
            nxt[q][0] += r
            nxt[q][1] += i
            nxt[q][2] += count
            u *= 3
            if 32*u <= (t << k) - strict:
                a, b = table[k, q]
                nxt[q+1][0] += (r*a-i*b)//S
                nxt[q+1][1] += (i*a+r*b)//S
                nxt[q+1][2] += count
        if not nxt[-1][2]:
            nxt.pop()
        path = nxt
    return sum(i for _, i, _ in path), sum(c for _, _, c in path)


def ballot():
    pi_check()
    table = phases()
    rows = [moment(t, table) for t in range(32, 64)]
    upper = [moment(t, table, True) for t in range(33, 65)]
    # Account for an arbitrary cutoff between successive mesh points.
    lower = min(i-S*(d-c) for (i, c), (_, d) in zip(rows, upper))
    print("lower bound for mesh imaginary part, units 1/10000", 10000*lower//(S << L))
    assert 20*lower > S << L
    # Geometric remainder in the text.
    assert 6 * 966**L * 1000 * 100 < 34 * 1000**L


if __name__ == "__main__":
    covering()
    ballot()
