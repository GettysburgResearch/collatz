"""Finite Fourier identities in SPACED, using floating-point arithmetic."""

from cmath import exp
from functools import lru_cache
from itertools import product
from math import comb, sin, pi, sqrt


def prefix(x, n, times):
    profile = []
    q = 0
    for step in range(1, n + 1):
        b = x % 2
        q += b
        x = (3**b * x + b) // 2
        if step in times:
            profile.append(q)
    return tuple(profile), q, x


@lru_cache(maxsize=None)
def components(j, m, sign=True):
    N = 2 ** (j + 1)
    times = range(j, 0, -m)
    rows = {}
    for x in range(N):
        v, _, z = prefix(x, j, times)
        rows.setdefault(v, []).append((x, (-1)**z if sign else 1))
    powers = [exp(-2j * pi * i / N) / N for i in range(N)]
    return [[sum(sign * powers[x * h % N] for x, sign in row)
             for h in range(N)] for row in rows.values()]


@lru_cache(maxsize=None)
def law(j, m, sign=True):
    return [sum(abs(z)**2 for z in col) for col in zip(*components(j, m, sign))]


def projection(n, m, sign):
    tested = 0
    for j in range(n):
        u = law(j, m, sign)
        v = law(j + 1, m, sign)
        if not sign:
            assert max(v[1::2]) < 1e-10
        N = len(u)
        assert abs(sum(u) - 1) < 1e-10
        for h in range(N):
            assert abs(v[h] + v[h + N]
                       - (u[h] + u[h * pow(3, -1, N) % N]) / 2) < 1e-10
            tested += 1
    return tested


def survival(k, d, m, c):
    """Filtered translated energy and its surviving unequal-grade part."""
    j = k + d
    u, v = law(k, m), law(j, m)
    N = len(u)
    # Compare every single projected residue. The remainder is nonnegative
    # energy of translated arms with equal grades but different intercepts.
    energy = [0.] * N
    for h, p in enumerate(v):
        energy[h % N] += p * sin(pi * c * h / len(v))**2
    equal = 0
    for x in range(2**d):
        _, a, z = prefix(x, d, ())
        _, b, w = prefix(x + c, d, ())
        if a == b:
            equal += int(z != w)
        else:
            for t in (a, b):
                for h, p in enumerate(u):
                    energy[h * 3**t % N] -= p / (4 * 2**d)
    assert min(energy) >= -1e-10
    assert sum(energy) <= equal / 2**d + 1e-10
    return N


def inner_cut(i, d, gap, c):
    """Check (13) on projecting d steps, with gap steps to the next mark."""
    N = 2 ** (i + 1)
    powers = [exp(-2j * pi * t / N) / N for t in range(N)]

    def arm(x):
        _, a, z = prefix(x, d, ())
        rows = {}
        for y in range(N):
            v, _, w = prefix(z + 3**a * y, i, (gap, i))
            rows.setdefault(tuple(t + a for t in v), []).append((y, (-1)**w))
        return a, {v: [sum(s * powers[h * y % N] for y, s in row)
                       for h in range(N)] for v, row in rows.items()}

    for x in range(2**d):
        a, left = arm(x)
        b, right = arm(x + c)
        common = set(left) & set(right)
        cross = sum(abs(sum(left[v][h] * right[v][h].conjugate()
                            for v in common)) for h in range(N))
        overlap = sum(sqrt(comb(gap, g) * comb(gap, g + a - b))
                      for g in range(gap + 1)
                      if 0 <= g + a - b <= gap) / 2**gap
        assert cross <= overlap + 1e-10
    return 2**d


def signs(n, m):
    rows = components(n, m)
    mean = [0.] * (2 ** (n + 1))
    fourth = mean.copy()
    for signs in product((-1, 1), repeat=len(rows)):
        for h, col in enumerate(zip(*rows)):
            p = abs(sum(s * z for s, z in zip(signs, col)))**2
            mean[h] += p / 2**len(rows)
            fourth[h] += p * p / 2**len(rows)
    for x, y, p in zip(mean, fourth, law(n, m)):
        assert abs(p - x) < 1e-10 and y <= 3 * p**2 + 1e-10
    return 2**len(rows)


if __name__ == "__main__":
    projections = sum(projection(n, m, sign) for sign in (True, False)
                      for m in range(1, 6)
                      for n in range(m, 10, m))
    energies = sum(survival(k, d, m, c) for m in range(2, 6)
                   for k in range(0, 9, m) for d in range(1, m + 1)
                   if k + d <= 9 for c in (1, 2, 3, 5, 9))
    inside = sum(inner_cut(i, d, gap, c) for i in range(1, 6)
                 for d in range(1, 4) for gap in range(1, i + 1)
                 for c in (1, 2, 3, 9))
    arrays = sum(signs(n, m) for n, m in [(3, 1), (4, 2), (6, 6)])
    print("Projected entries:", projections, "| filtered energies:", energies,
          "| sign arrays:", arrays, "| interior cuts:", inside)
