"""Finite verification for FINITE_RANK.md. Uses the Python standard library."""

from cmath import exp
from math import floor, log, log2, pi

from check_phase import first_arrivals


def e(t):
    return exp((2j * pi) * t)


def norm2(v):
    return sum(abs(a)**2 for a in v)


def first(x, y, steps):
    z, odds = x, 0
    for t in range(steps + 1):
        if z == y:
            return t, odds
        odds += z % 2
        z = (3 * z + 1) // 2 if z % 2 else z // 2
    return None


def test(X):
    Q = X**5
    Y = X**4
    r = floor(X / log(X))
    basis = [[e(i * j / X) / X**0.5 for j in range(X)] for i in range(r)]
    K = [(-1)**j * (X**3 - j) for j in range(X)]
    assert len(set(K)) == X and max(map(abs, K)) == X**3
    all_hits = 0
    for y in range(X, 3 * X // 2 + 1):
        captured, err, hits = 0.0, 0.0, 0
        for x in range(Y, 2 * Y):
            hit = first(x, y, 2 * X)
            if hit is None:
                continue
            t, q = hit
            theta = t - q * log2(3) - log2(x)
            value = (3**q * x)**Q
            s = value.bit_length() - 1
            assert 2**s <= value < 2**(s + 1)
            assert -1e-10 <= (t - s / Q) - theta <= 1 / Q + 1e-10
            v = [e(k * theta) for k in K]
            vq = [e((-k * s % Q) / Q) for k in K]
            assert max(abs(a - b) for a, b in zip(v, vq)) <= 2 * pi / X**2 + 1e-10
            coeffs = [sum(a.conjugate() * b for a, b in zip(u, v)) for u in basis]
            projection = [sum(c * u[j] for c, u in zip(coeffs, basis)) for j in range(X)]
            captured += norm2(coeffs)
            err += norm2([a - b for a, b in zip(v, projection)])
            hits += 1
        assert abs((captured + err) / (X * Y) - hits / Y) < 1e-10
        all_hits += hits
    print("scale", X, "targets", 3 * X // 2 + 1 - X, "nonzero columns", all_hits)


def advance(x, n):
    q = 0
    for _ in range(n):
        q += x % 2
        x = (3 * x + 1) // 2 if x % 2 else x // 2
    return x, q


def compare_arms():
    V = 2**13
    labels = first_arrivals(4 * V, 1)
    hits = [0] * 6
    h = 9
    for x in range(V, 2 * V):
        seen = set()
        for m in range(1, 6):
            a = (3**m).bit_length() - 1
            y = (3**m * x) >> a
            assert y not in seen
            seen.add(y)
            lx, gx = labels[x]
            ly, gy = labels[y]
            if lx < a + h or ly < h:
                continue
            v, q = advance(x, a + h)
            w, p = advance(y, h)
            if v != w or q != m + p:
                continue
            assert (lx - ly, gx - gy) == (a, m)
            assert abs(log2(y / x) + a - m * log2(3)) <= 2 / V
            hits[m] += 1
    assert min(hits[1:]) > 0
    print("counted matches before first arrival by arm:", hits[1:])


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    compare_arms()
    for X in range(4, 7):
        test(X)
