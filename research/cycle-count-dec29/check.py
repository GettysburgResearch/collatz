"""Bounded exact checks for the December 29 cycle notes. Standard library only.

Run with assertions enabled. These checks do not test asymptotic constants,
the analytic inputs, or universal statements outside the listed finite ranges.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial, isqrt
from random import Random


def numerator(word):
    total = q = 0
    for bit in reversed(word):
        total = 2 * total + bit * 3**q
        q += bit
    return total


def divisors(m):
    for f in range(1, isqrt(m) + 1):
        if m % f == 0:
            yield f
            if f * f != m:
                yield m // f


def check_closing():
    count = cases = 0
    for n in range(1, 14):
        for k in range(n + 1):
            d = 2**n - 3**k
            q = max(2**n, 3**k)
            mods = list(divisors(abs(d)))
            values = set()
            codes = set()
            counts = Counter()
            for bits in combinations(range(n), k):
                word = tuple(int(i in bits) for i in range(n))
                a = numerator(word)
                assert a not in values
                values.add(a)
                i = min(range(n + 1), key=lambda h: 3**sum(word[:h]) * 2**(n-h))
                u, v = word[:i], word[i:]
                r = v + u
                b = numerator(r)
                assert 2 * b <= k * q
                assert 2**i * b == 3**sum(u) * a + d * numerator(u)
                assert all(2**n * 3**sum(r[j:]) <= q * 2**(n-j) for j in range(n + 1))
                if k and a < 3**k:
                    assert word in (
                        (1,) * k + (0,) * (n-k),
                        (1,) * (k-1) + (0, 1) + (0,) * (n-k-1),
                    )
                for m in mods:
                    residue = a % m
                    counts[m, residue] += 1
                    code = (m, residue, i, sum(u) if residue else 0, b // m)
                    assert code not in codes
                    codes.add(code)
                    cases += 1
                count += 1
            for (m, residue), size in counts.items():
                assert size <= (n + 1) * ((k if residue else 0) + 1) * (k * q // (2*m) + 1)
    print(f"Closing and small cuts: {count} words, {cases} word-divisor pairs")


def check_resonance():
    count = 0
    for b in range(4, 13):
        m = 3**b - 2**b
        for x in product((0, 1), repeat=4):
            for indices in combinations(range(6), 3):
                y = tuple(int(i in indices) for i in range(6))
                a = numerator(x) + 2**4
                w = a + 3 * (numerator(y) - 3**3)
                full = x + (1,) * (b-4) + y
                assert 3 * numerator(full) == m * a + 2**b * w
                if abs(w) < m and numerator(full) % m == 0:
                    assert not w
                count += 1
    print(f"Resonance identity: {count} (b, prefix, tail) choices")
    for b in range(80, 501):
        j = ((3**b).bit_length() - 1 - b - 1) // 6
        q = 3*j
        n0 = b + 6*j
        n1 = (3**b).bit_length()
        m = 3**b - 2**b
        assert 2**n0 < m < 128 * 2**n0
        assert 2**n1 < 3 * m < 3 * 2**n1
        assert (2**n1 - 3**b) % m
        assert 3**(b-5) < 2**n0
        assert 2*(b - 4*j) > b
        assert 3**q < 2**(2*q - 1)
        assert (2*q + 2) * 3**j * 2**(2*q) < m
        assert (4*j + 1) * comb(4*j, j) * 3**(3*j) >= 4**(4*j)
        assert comb(4*j, j-5) * 10**5 >= comb(4*j, j)
    print("Resonance parameters: b=80..500")


def det(columns):
    if not columns:
        return 1
    d = len(columns)
    return sum((-1)**i * columns[0][i] * det([v[:i] + v[i+1:] for v in columns[1:]])
               for i in range(d))


def minor(columns, rows, indices):
    return det([tuple(columns[j][i] for i in rows) for j in indices])


def combine(x, y, scalar):
    return tuple(a + b * scalar for a, b in zip(x, y))


def check_pivots():
    rng = Random(20261229)
    checked = 0
    for d in range(2, 7):
        for k in range(1, d):
            # Deliberately include ties on each side, and a gap of two.
            logs = tuple(4 if j < k else 6 for j in range(d))
            r = d-k
            ids = tuple(range(d))
            x = [tuple(rng.randint(-2**a, 2**a) for _ in ids) for a in logs]
            assert det(x)
            u = tuple(rng.randrange(5) for _ in ids)
            original = [tuple(t * 2**h for h, t in zip(u, v)) for v in x]
            # Keep the change of column coefficients exactly.
            f = [tuple(map(Fraction, v)) for v in x]
            mat = [tuple(Fraction(i == j) for i in ids) for j in ids]
            pivots = []
            for j in ids:
                pivot = max(ids, key=lambda i: abs(f[j][i]))
                assert pivot not in pivots
                pivots.append(pivot)
                for h in range(j+1, d):
                    a = f[h][pivot] / f[j][pivot]
                    f[h] = combine(f[h], f[j], -a)
                    # At this step only the coefficient of f[j] is added.
                    mat[h] = mat[h][:j] + (a,) + mat[h][j+1:]
            for j in ids:
                assert x[j] == tuple(sum(f[h][i] * mat[j][h] for h in ids) for i in ids)
            sizes = lambda v: sum(logs[i] for i in v)
            groups = sorted(combinations(ids, r), key=lambda v: (sizes(v), v))
            assert groups[-1] == ids[k:]
            piv = lambda js: tuple(sorted(pivots[j] for j in js))
            rows = list(combinations(ids, r))
            y = [tuple(minor(original, rset, js) for rset in rows) for js in groups]
            normal = []
            for row in rows:
                rest = tuple(i for i in ids if i not in row)
                sign = (-1)**sum(i > j for i in rest for j in row)
                normal.append(sign * minor(original, rest, ids[:k]))
            assert sum(a*b for a, b in zip(y[-1], normal)) == det(original)
            for idx, js in enumerate(groups[:-1]):
                coefficients = [minor(mat, a, js) for a in groups]
                assert coefficients[idx] == 1 and not any(coefficients[idx+1:])
                out = y[idx]
                for i in reversed(range(idx)):
                    c = round(coefficients[i])
                    if c:
                        out = combine(out, y[i], -c)
                        coefficients = combine(coefficients, [minor(mat, a, groups[i]) for a in groups], -c)
                assert all(abs(a) <= Fraction(1, 2) for a in coefficients[:idx])
                assert sum(a*b for a, b in zip(out, normal)) == 0
                for j, other in enumerate(groups):
                    row = piv(other)
                    val = out[rows.index(row)]
                    loss = 2 if other == groups[-1] else 0
                    assert val == 2**sum(u[i] for i in row) * sum(
                        a * minor(f, row, b) for a, b in zip(coefficients, groups) if a)
                    assert abs(val) <= len(groups) * factorial(r) * 2**(
                        d*r + sizes(other) + sum(u[i] for i in row) - loss)
                    for a in groups[j+1:]:
                        assert not minor(f, row, a)
                checked += 1
    print(f"Rational pivots, wedge transport and hyperplane normals: {checked} columns")


def action(mon, i, j):
    result = Counter()
    for a, subset in enumerate(mon):
        if j not in subset:
            continue
        if i == j:
            result[mon] += 1
        elif i not in subset:
            sgn = (-1)**sum(min(i, j) < k < max(i, j) for k in subset)
            new = tuple(sorted((set(subset) - {j}) | {i}))
            key = tuple(sorted(mon[:a] + (new,) + mon[a+1:]))
            result[key] += sgn
    return result


def check_traces():
    count = 0
    for d in range(2, 6):
        for r in range(1, d):
            letters = list(combinations(range(d), r))
            n = len(letters)
            for degree in range(1, 5):
                monomials = list(combinations_with_replacement(letters, degree))
                trace, variance = Fraction(), Fraction()
                for mon in monomials:
                    v = sum((0 in subset) - (1 in subset) for subset in mon)
                    variance += v*v
                    tr = -Fraction((r * degree)**2, d)
                    for i, j in product(range(d), repeat=2):
                        for other, multiplicity in action(mon, i, j).items():
                            tr += multiplicity * action(other, j, i)[mon]
                    trace += tr
                    count += 1
                assert 2 * trace == (d*d-1) * variance
                var_single = Fraction(2*r*(d-r), d*(d-1))
                assert variance / len(monomials) == Fraction(degree * (degree+n), n+1) * var_single
    print(f"Casimir and composition trace calculations: {count} monomials")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check_closing()
    check_resonance()
    check_pivots()
    check_traces()
