"""Rational margin certificate and bounded replay for Ramp.md (no packages)."""
from fractions import Fraction as F
from itertools import product
from math import prod


def b(n):
    return n * (n - 1) // 2


def lines(h, m):
    """Each (a,c) gives a line L-Dt admissible in the cyclotomic estimate."""
    return {(a + c * m, (h + 1) * b(a + 1) + c * (c + 1) + a * c)
            for a, c in product(range(9), repeat=2)}


def area(h, m):
    """Integrate t times the upper envelope. Check each active interval."""
    choices = lines(h, m)
    total = F(0)
    for u, v in choices:
        if v == 0:
            continue
        if any(y == v and x > u for x, y in choices):
            continue
        lo = max([F(0)] + [F(x-u, y-v) for x, y in choices if y > v])
        hi = min(F(u-x, v-y) for x, y in choices if y < v)
        if hi > lo:
            total += u * (hi**2-lo**2) / 2 - v * (hi**3-lo**3) / 3
    return total


def margin(h, m, s, beta):
    k = 1 - m
    p = F(1, 6) - k / 2 + (h + 1) * m**3 / 6 + s * m**2 / 2
    t = k**2 / 2 - k**3 / 3
    t += k * m * (s + m + (h-1)*m/2) - k**2 * m/2
    a = min(m, k / h)
    t -= a * s**2 / 2
    # Simpson integration, exact on the quadratic interval [a,m].
    def extra(z):
        d = (h*z-k) / (h+1)
        return d * (s+m-k+(h-1)*z) - (h+1)*d*d/2
    t += (m-a)/6 * (extra(a) + 4*extra((m+a)/2) + extra(m))
    r = k**3/3 + ((s+k+(h+1)*m)**3 - (s+k)**3) / (6*(h+1))
    # pi^2 < (22/7)^2 < 9.88.
    bonus = 6*h*area(h, m)/F(988, 100)
    return p + beta * (t + bonus) - (beta - 1) * r


def certify():
    assert 3**200 < 2**317
    for h in range(1, 8):
        m = F(2, 5) if h > 1 else F(1, 2)
        s = F(7, 25) if h == 7 else F(1, 2)
        lower = min(margin(h, m, s, beta) for beta in (1, F(317, 200)))
        assert lower > F(1, 1250)
        print("period", h, "window", 1 + (1 + (h+1)*m)/s,
              "margin >", int(10**6*lower), "/ 1000000")


def v(x, p):
    assert x
    x = F(x)
    a, d, count = x.numerator, x.denominator, 0
    while a % p == 0:
        a //= p
        count += 1
    while d % p == 0:
        d //= p
        count -= 1
    return count


def det(rows):
    rows = [row.copy() for row in rows]
    size = len(rows)
    ans = F(1)
    for i in range(size):
        p = next(k for k in range(i, size) if rows[k][i])
        if i != p:
            rows[i], rows[p] = rows[p], rows[i]
            ans = -ans
        z = rows[i][i]
        ans *= z
        for k in range(i+1, size):
            q = rows[k][i] / z
            for j in range(i+1, size):
                rows[k][j] -= q * rows[i][j]
    return ans


def replay(bits):
    """Use a finite inverse launch. The initial value need not be integral."""
    h, M, K, tau = len(bits), 3, 4, 8
    N, Q = M + K, F(3, 2)
    s = tau
    while bits[(s+M-1) % h] > bits[(s+M) % h]:
        s += 1
    L = s + N + (h+1)*M
    B = [F(1)]
    for i in range(L):
        B.append(B[-1] * Q**bits[i % h] / 2)
    u = [1/(2*d) for d in B]
    lam = 1/B[h]
    W = [F(0)] * (L+1)
    W[L] = F(1) / B[L]
    for n in reversed(range(L)):
        W[n] = (W[n+1]-u[n+1]) / Q**n
    raw = [[Q**(i*r)*u[s+i-r] for r in range(K)]
           + [W[s+i+h*j] for j in range(M)] for i in range(N)]
    H = det(raw)
    val = sum(i*(M-i) for i in range(N)) + N*v(u[s+M], 2)
    val += sum((s+h*j)*(M-j) + b(M-j) + j*v(lam, 2) for j in range(M))
    assert v(H, 2) == val

    cut = [r[:K] for r in raw]
    for i in range(N):
        for j in range(M):
            n = s+i+h*j
            z = Q**(K*n-b(K+1))*W[n-K]
            terms = sum(Q**(r*(s+h*j)-b(r+1))*lam**j*raw[i][r]
                        for r in range(K))
            assert z + terms == raw[i][K+j]
            cut[i].append(z)
    assert det(cut) == H

    def op(n, l, rhs):
        indices = range(1, l+1) if rhs else range(l)
        coeffs = [F(1)]
        for r in indices:
            a, d = (Q**(h*r), -lam) if rhs else (1, -lam*Q**(h*r))
            coeffs = [a*x+d*y for x, y in zip(coeffs+[0], [0]+coeffs)]
        return sum(c*W[n-h*k] for k, c in enumerate(coeffs))

    for j in range(M):
        for l in range(j+1):
            n = s + h*j - K
            assert op(n, l, False) == Q**(l*n-(h+1)*b(l+1)) * op(n-l, l, True)
    return v(H, 2), v(H, 3)


if __name__ == "__main__":
    certify()
    for h in range(1, 8):
        for bits in product((0, 1), repeat=h):
            replay(bits)
        print("replayed", 2**h, "blocks of length", h)
