"""Finite identities in MATCHES.md and MOVING.md. Uses exact fractions."""

from fractions import Fraction as F
from itertools import combinations, product
from random import Random


def valuation(n, p):
    assert n
    e = 0
    while n % p == 0:
        e += 1
        n //= p
    return e


def order(x, p):
    return valuation(x.numerator, p) - valuation(x.denominator, p)


def trajectory(bits, pad):
    m = 2**len(bits)
    a, c = 1, 0
    for j, u in enumerate(bits):
        a *= 3**u
        c = 3**u * c + u * 2**j
    z = [(-c * pow(a, -1, m)) % m + pad * m]
    for u in bits:
        assert z[-1] % 2 == u
        z.append((3**u * z[-1] + u) // 2)
    return z


def prefix(bits):
    out = [0]
    for u in bits:
        out.append(out[-1] + u)
    return out


def matching_runs(u, v):
    start = None
    for t, (a, b) in enumerate(zip(u + (0,), v + (1,))):
        if a == b and start is None:
            start = t
        if a != b and start is not None:
            yield start, t
            start = None


def dot(b, z):
    return sum(x * y for x, y in zip(b, z))


def check(u, v, exhaustive):
    n = len(u)
    x = trajectory(u, 1)
    y = trajectory(v, 3**(n+1))
    assert x[n] != y[n]
    P, Q = prefix(u), prefix(v)
    h = [s - t for s, t in zip(Q, P)]
    H = max(map(abs, h))
    A = [F(2**t, 3**P[t]) for t in range(n + 1)]
    Z = [(A[t] * x[t], F(2**t, 3**Q[t]) * y[t]) for t in range(n + 1)]
    for t in range(n):
        inc = [Z[t+1][k] - Z[t][k] for k in range(2)]
        assert inc == [A[t] * u[t] / 3, A[t] * F(3)**(-h[t]) * v[t] / 3]
    runs = tuple(matching_runs(u, v))
    if exhaustive:
        choices = (r for k in range(len(runs) + 1) for r in combinations(runs, k))
    else:
        choices = [runs, runs[::2], runs[1::3]]
    cases = 0
    for selected in choices:
        cases += 1
        p = [F(3)**h[s] for s, _ in selected]
        b = [(1, -q) for q in p]
        w = [A[s] * (x[s] - y[s]) for s, _ in selected]
        cover = [0] * n
        inside = [0] * n
        nr = 0
        for j, (s, e) in enumerate(selected):
            for t in range(s, e + 1):
                assert dot(b[j], Z[t]) == w[j]
            for t in range(s, e):
                inside[t] = 1
            k2, k3 = order(w[j], 2), order(w[j], 3)
            assert k2 >= e and (e == n or k2 == e)
            if j:
                assert k2 - order(w[j-1], 2) >= e - s
            assert F(2)**(-k2) * F(3)**(-k3) <= F(2)**(s-e) / A[s]

            if j == 0 or len(set(p[:j])) == 1 and p[j] != p[0]:
                coeffs = {j: F(1)}
                m = 0
                independent = 1
                nr += 1
            else:
                independent = 0
                k = j - 1
                if p[k] == p[j]:
                    i = k
                    coeffs = {j: F(1), k: F(-1)}
                else:
                    i = max(i for i in range(k) if p[i] != p[k])
                    coeffs = {j: p[i] - p[k], i: p[k] - p[j], k: p[j] - p[i]}
                m = selected[i][1]
                for coordinate in range(2):
                    assert sum(c * b[l][coordinate] for l, c in coeffs.items()) == 0
            linear = sum(c * w[l] for l, c in coeffs.items())
            maxA = max(A[m:s+1])
            for t in range(m, s):
                cover[t] += 1
            assert maxA / A[s] <= F(3, 2)**(P[s] - P[m])
            # A loose explicit bound valid for these cleared moving forms.
            assert abs(linear) <= 12 * 3**(3*H) * (n+1) * max(x[0], y[0])**independent * maxA
        assert nr <= 2
        assert all(c <= 2 - b for c, b in zip(cover, inside))
        U = sum(a for a, b in zip(u, inside) if not b)
        assert dot(u, cover) <= P[n] + U
    return cases


if __name__ == "__main__":
    cases = 0
    for u, v in product(product((0, 1), repeat=4), repeat=2):
        cases += check(u, v, True)
    rng = Random(244)
    for n in (9, 16, 32, 53):
        for _ in range(20):
            u = tuple(rng.randrange(2) for _ in range(n))
            v = tuple(a ^ (rng.randrange(4) == 0) for a in u)
            cases += check(u, v, False)
    print(cases, "exact run selections passed")
