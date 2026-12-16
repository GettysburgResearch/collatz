"""Finite checks for OFFSETS.md using the Python standard library.

These cover Fourier normalization, projection, near-two differentiation,
arithmetic of exceptional slope classes, the killed determinant law and
the sign-moment recursion for an actual common input.
"""
from cmath import exp
from collections import Counter
from itertools import permutations, product
from math import comb, isclose, log, pi
from random import Random


def phase(x, n):
    return exp(2j*pi*(x % n)/n)


def trajectory(x, m):
    g = [0]
    for _ in range(m):
        bit = x % 2
        g.append(g[-1] + bit)
        x = (3**bit * x + bit) // 2
    return g, x


def words(m):
    out = []
    for x in range(1 << m):
        grades, y = trajectory(x, m)
        q = grades[-1]
        out.append((q, (y << m) - 3**q*x))
    return out


def operator(a, b, m, max_q):
    M = 1 << (m + b)
    B = 1 << b
    seq = words(m)
    out = {}
    for k in range(M):
        by_grade = [0j] * (m+1)
        for j, c in seq:
            by_grade[j] += phase(k * pow(3, -j, M) * c, M)/(1 << m)
        for q in range(max_q+m+1):
            out[q, k] = sum(by_grade[j] * a.get((q-j, k*pow(3, -j, B) % B), 0)
                            for j in range(m+1))
    return out


def direct(a, b, m, max_q):
    M = 1 << (m + b)
    B = 1 << b
    f = {(q, x): sum(a.get((q, h), 0) * phase(x*h, B) for h in range(B))
         for q in range(max_q+1) for x in range(B)}
    out = {}
    paths = [trajectory(x, m) for x in range(M)]
    for q in range(max_q+m+1):
        values = [f.get((q-g[-1], y % B), 0) for g, y in paths]
        for k in range(M):
            out[q, k] = sum(z*phase(-k*x, M) for x, z in enumerate(values))/M
    return out


def entropy(a):
    return -sum(abs(v)**2 * log(abs(v)**2) for v in a.values() if v)


def check_transforms(rng):
    ntests = 0
    for b in (1, 2, 3):
        for m in (1, 3, 5):
            B = 1 << b
            a = {(q, h): complex(rng.gauss(0, 1), rng.gauss(0, 1))
                 for q in range(3) for h in range(B)}
            scale = sum(abs(z)**2 for z in a.values())**0.5
            a = {k: z/scale for k, z in a.items()}
            va = operator(a, b, m, 2)
            vb = direct(a, b, m, 2)
            vc = operator(operator(a, b, 1, 2), b+1, m-1, 3)
            for k, value in va.items():
                assert abs(value-vb[k]) < 1e-11
                assert abs(value-vc[k]) < 1e-11
            ntests += 2 * len(va)
            for q in range(m+3):
                for c in range(B):
                    left = sum(abs(va[q, c+j*B])**2 for j in range(1 << m))
                    right = sum(comb(m,j) * abs(a.get((q-j, c*pow(3,-j,B) % B),0))**2
                                for j in range(m+1))/(1 << m)
                    assert abs(left-right) < 1e-11
                    ntests += 1
            def near(t):
                p = 2-t
                at = {k: v * abs(v)**(2/p-1) for k, v in a.items()}
                return sum(abs(z)**p for z in operator(at, b, m, 2).values())
            t = 1e-5
            derivative = (near(t)-near(-t))/(2*t)
            assert isclose(derivative, (entropy(va)-entropy(a))/2, abs_tol=1e-8)
            ntests += 1
    return ntests


def determinant(a):
    n = len(a)
    out = 0
    for perm in permutations(range(n)):
        sign = (-1)**sum(perm[i] > perm[j] for i in range(n) for j in range(i+1,n))
        term = sign
        for i, j in enumerate(perm):
            term *= a[i][j]
        out += term
    return out


def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def test_killed(h, n):
    states = Counter({h: 1})
    increments = list(product((0,1),repeat=len(h)))
    for _ in range(n):
        updated = Counter()
        for g, c in states.items():
            for bits in increments:
                k = tuple(x+b for x,b in zip(g,bits))
                if all(x<y for x,y in zip(k,k[1:])):
                    updated[k] += c
        states = updated
    total = 0
    for g in product(*(range(x,x+n+1) for x in h)):
        if all(x<y for x,y in zip(g,g[1:])):
            expected = determinant([[choose(n,x-y) for y in h] for x in g])
            assert states[g] == expected
            total += 1
    return total


def test_update(h, c, n):
    d = len(h)
    signs = list(product((0,1),repeat=d))
    ds = [Counter() for _ in signs]
    actual = Counter()
    for x in range(1 << (n+1)):
        traj = [trajectory((3**i*x+z) % (1 << (n+1)), n+1)[0] for i,z in zip(h,c)]
        grades = [tuple(y+t[j] for y,t in zip(h,traj)) for j in range(n+2)]
        if any(len(set(g))<d for g in grades[:-1]):
            continue
        g = grades[-2]
        k = grades[-1]
        if len(set(k)) == d:
            actual[k] += 1
        for subset, count in zip(signs, ds):
            count[g] += (-1)**sum(a*(z-y) for a,z,y in zip(subset,k,g))
    target = Counter()
    for subset, count in zip(signs, ds):
        if sum(subset) == 1:
            assert all(x == 0 for x in count.values())
        for g,mass in count.items():
            for bits in signs:
                k = tuple(y+b for y,b in zip(g,bits))
                if len(set(k)) < d:
                    continue
                target[k] += mass*(-1)**sum(i*b for i,b in zip(subset,bits))
    assert all(target[k] == (actual[k] << d) for k in set(target) | set(actual))
    return len(target)


def test_classes(rng):
    checks = 0
    for m in range(3,11):
        for b in (1,4):
            for _ in range(20):
                mod = 1 << (m+b)
                v = rng.randrange(b)
                k = rng.randrange(1, mod >> v, 2) << v
                g0 = rng.randrange(1 << m)
                target = pow(3,g0,mod)*k % mod
                for g in range(1 << m):
                    if pow(3,g,mod)*k % mod == target:
                        assert (g-g0) % (1 << (m-2)) == 0
                        checks += 1
    return checks


if __name__ == "__main__":
    rng = Random(714985)
    print("Fourier checks (floating comparison)", check_transforms(rng))
    print("exceptional class checks", test_classes(rng))
    hlist = [(0,2), (0,1,4), (1,2,4,5), (0,2,5,9), (0,4,6,10,12)]
    print("killed determinant cells", sum(test_killed(h,n) for h in hlist for n in (1,3,5)))
    print("actual killed update cells",
          sum(test_update(h, tuple(rng.randrange(-50,51) for _ in h), n)
              for h in hlist for n in (1,3,7,10)))
