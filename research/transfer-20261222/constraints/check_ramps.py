"""Finite checks for RAMPS.md, with exact rational arithmetic and no dependencies."""
from fractions import Fraction as F
from math import prod, lcm


def val(z, p):
    assert z != 0
    z = F(z)
    a, b = abs(z.numerator), z.denominator
    k = 0
    while a % p == 0:
        a //= p
        k += 1
    while b % p == 0:
        b //= p
        k -= 1
    return k


def choose2(n):
    return n * (n - 1) // 2


def offset(u):
    a = 0
    for j, e in enumerate(map(int, u)):
        a = 3**e * a + e * 2**j
    return a


def slope(u):
    return F(2**len(u), 3**u.count("1"))


def inv(u, y):
    return (2**len(u) * F(y) - offset(u)) / 3**u.count("1")


def pin(u):
    return F(offset(u), 2**len(u) - 3**u.count("1"))


def determinant(mat):
    # Clear denominators once, then use fraction-free elimination.
    denominator = lcm(*(z.denominator for row in mat for z in row))
    a = [[int(z * denominator) for z in row] for row in mat]
    sign, prev = 1, 1
    for j in range(len(a)-1):
        k = next((k for k in range(j, len(a)) if a[k][j]), None)
        if k is None:
            return F(0)
        a[j], a[k] = a[k], a[j]
        if k != j:
            sign = -sign
        for i in range(j+1, len(a)):
            for col in range(j+1, len(a)):
                a[i][col], rem = divmod(a[j][j] * a[i][col] - a[i][j] * a[j][col], prev)
                assert rem == 0
        prev = a[j][j]
    return F(sign * a[-1][-1], denominator**len(a))


def apply_factors(seq, t, factors):
    # Apply the product of (a + b E) over all pairs in factors.
    terms = [seq[t - j] for j in range(len(factors) + 1)]
    for a, b in factors:
        terms = [a * x + b * y for x, y in zip(terms, terms[1:])]
    return terms[0]


def check(us, js, n):
    assert us and len(us) == len(js)
    c, q = prod(map(slope, js)), prod(map(slope, us))
    Q = 1 / q
    S = sum(map(len, us))
    A = sum(u.count("1") for u in us)
    p = pin(us[0])
    modes = []
    for i, (u, j) in enumerate(zip(us, js)):
        v = us[(i + 1) % len(us)]
        mismatch = inv(j, pin(v)) - pin(u)
        # Two periodic words can be compared over a full common period.
        length = len(j) + len(u) * len(v)
        assert bool(mismatch) == (
            (u * length)[:length] != (j + v * length)[:length]
        )
        if mismatch:
            modes.append((c * prod(map(slope, us[: i+1])),
                          mismatch / prod(map(slope, js[i:]))))
    d = len(modes)
    if d == 0:
        assert all(inv("".join(u*k + j for u, j in zip(us, js)), p) == p
                   for k in range(1, 8))
        return (0, 0, 0, 0)
    K = 4 * n
    rounds = ["".join(u*k + j for u, j in zip(us, js))
              for k in range(1, K+1)]
    word = "".join(rounds)
    P = len(word)
    x = -offset(word) * pow(3**word.count("1"), -1, 2**P) % 2**P
    x = x or 2**P
    y, w, partial = x, [F(x) - p], F(x) - p
    for k, word in enumerate(rounds, 1):
        for e in map(int, word):
            assert y % 2 == e
            y = (3**e * y + e) // 2
        partial -= sum(a * z**k * q**choose2(k) for z, a in modes)
        w.append(c**k * (y - p))
        assert w[-1] == partial * Q**choose2(k+1)
    v = {j: w[j] - sum(a * z**(j+1) for z, a in modes)
         for j in range(2*n+1)}
    for j in range(0, -3*n, -1):
        v[j-1] = Q**(-j) * (v[j] + sum(a * z**(j+1) for z, a in modes))
    orig = [[w[i+j+1] for j in range(n)] for i in range(n)]
    mat = [[v[i+j] for j in range(n)] for i in range(n)]
    new = []
    E = 0
    for i in range(n):
        l = min(i//d, n//(d+1))
        e = lambda t: l*t - choose2(l) - d*choose2(l+1)
        E += e(n-1)
        left = [(1, -z * Q**k) for k in range(l) for z, _ in modes]
        right = [(Q**k, -z) for k in range(1, l+1) for z, _ in modes]
        row = [apply_factors(v, i+j, left) for j in range(n)]
        assert row == [Q**e(i+j) * apply_factors(v, i+j-l, right)
                       for j in range(n)]
        new.append(row)
    det = determinant(orig)
    assert det == Q**(n*n) * determinant(mat) == Q**(n*n) * determinant(new)
    nodes = [(val(z, 2) + S*h, val(a, 2) + (h+2)*val(z, 2)
              + S*(choose2(h+1)+h)) for h in range(n+1) for z, a in modes]
    assert max(k for _, k in nodes[:n]) < min(k for _, k in nodes[n:])
    V = sum(k + 2*(n-1-i)*l for i, (l, k) in enumerate(nodes[:n]))
    assert val(det, 2) == V
    assert val(det, 3) >= A*(n*n+E) - n * (5*n+9)*(S+sum(map(len,js)))
    return (P, n*n, V, val(det, 3))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    for us, js, n in [
        (["1", "11"], ["", ""], 4),
        (["01", "10"], ["0", "1"], 4),
        (["1"], ["0"], 7),
        (["1", "0"], ["", ""], 8),
        (["000", "1"], ["10", "01"], 10),
        (["11111", "10"], ["", ""], 10),
        (["10", "111111111"], ["1", "00"], 9),
        (["1", "001", "01"], ["00", "", "011"], 9),
        (["0", "1", "00", "11"], ["1", "1", "01", "00"], 12),
    ]:
        print(us, js, n, check(us, js, n))
    assert 3**17 < 2**27
    assert F(3, 136) / F(5, 2)**2 > F(1, 300)

