"""Finite arithmetic controls for BINARY and INTERVALS.

Run with python3 -B check_scales.py. These checks exercise identities on
finite words, including positive-cycle and nonintegral template controls.
No asymptotic or external Diophantine theorem is certified.
"""

from fractions import Fraction as F
from itertools import product
from math import prod


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def v2(x):
    x = F(x)
    a, b = abs(x.numerator), x.denominator
    require(a, "finite valuation of zero")
    return (a & -a).bit_length() - (b & -b).bit_length()


def orbit(x, n):
    result = [x]
    for _ in range(n):
        x = (3*x + 1)//2 if x % 2 else x//2
        result.append(x)
    return result


def reference(bits, n):
    a, b = 1, 0
    for j, u in enumerate(bits):
        a *= 3**u
        b = 3**u*b + (u << j)
    den = (1 << len(bits)) - a
    period = len(bits)
    values = [b]
    for j in range(max(n, period)):
        u = bits[j % period]
        value = 3**u * values[-1] + den*u
        require(value % 2 == 0, "reference phase parity")
        values.append(value//2)
    require(values[period] == values[0], "reference cycle")
    require(den % 2 and max(abs(den), *values) <= 3**period, "reference size")
    return den, values


def counts(xs):
    cumulative = [0]
    for t in xs[:-1]:
        cumulative.append(cumulative[-1] + t % 2)
    return cumulative


def nondegenerate(base, terms, target, n):
    require(base + sum(terms) == target, "reference telescoping")
    exps = [v2(v) for v in terms]
    require(all(0 <= x < n for x in exps) and exps == sorted(set(exps)),
            "distinct binary orders")
    if target == 0:
        return False
    require(v2(target) >= n and base, "terminal divisibility")
    for mask in range(1 << len(terms)):
        value = sum(v for j, v in enumerate(terms) if mask >> j & 1)
        require(value + base and (not mask or value), "no zero subsum")
    return True


def clustered():
    n = 17
    tested = zeros = negative = 0
    for period in range(1, 7):
        for bits in product([0, 1], repeat=period):
            den, b = reference(bits, n)
            for y in range(1, 34):
                xs = orbit(y, n)
                q = counts(xs)
                groups = [(0, 3), (3, 7), (7, 12), (12, n)]
                terms = []
                for left, end in groups:
                    js = [j for j in range(left, end)
                          if xs[j] % 2 != bits[j % period]]
                    if not js:
                        continue
                    start = js[0]
                    num = sum((xs[j] % 2 - bits[j % period]) * (2*b[j] + den)
                              * 2**(j-start) * 3**(q[end]-q[j+1]) for j in js)
                    require(num % 2 and abs(num) <= 3**(period+end-start+2),
                            "grouped interval coefficient")
                    terms.append(F(num << start, 3**q[end]))
                    negative += int(num < 0)
                base = den*y - b[0]
                target = F((den*xs[n] - b[n]) << n, 3**q[n])
                zeros += int(not nondegenerate(base, terms, target, n))
                tested += 1
    require(zeros and negative, "cycle and sign controls")
    return tested, zeros, negative


def piecewise():
    n = 21
    tested = extensions = switches = 0
    for y in range(1, 129):
        xs = orbit(y, n)
        q = counts(xs)
        bits = [x % 2 for x in xs[:-1]]
        for lengths in [(3, 2, 9, 7), (5, 1, 6, 2, 7), (9, 4, 4, 4)]:
            start, picked = 0, []
            for width in lengths:
                end = start+width
                if not picked:
                    t = 0
                else:
                    prev = picked[-1][2]
                    t = next((j for j in range(start, end)
                              if prev[j] % 2 != bits[j]), end)
                    extensions += int(t > start)
                if t < end:
                    source = tuple(bits[start:end])
                    den, part = reference(source, n-start)
                    picked.append((t, den, [None]*start + part))
                start = end
            require(start == n, "complete partition")
            D = prod(den for _, den, _ in picked)
            P = sum(lengths)
            base = D*y - (D//picked[0][1])*picked[0][2][0]
            terms = []
            for (_, prev, b), (t, curr, c) in zip(picked, picked[1:]):
                coeff = (D//prev)*b[t] - (D//curr)*c[t]
                require(coeff % 2 and abs(coeff) <= 2 * 3**P, "odd switch")
                terms.append(F(coeff << t, 3**q[t]))
                switches += 1
            target = F((D*xs[n] - (D//picked[-1][1])*picked[-1][2][n]) << n,
                       3**q[n])
            nondegenerate(base, terms, target, n)
            tested += 1
    require(extensions and switches, "nontrivial reference changes")
    return tested, extensions, switches


def trit_depth(d):
    v, n = 1, 0
    while v < d:
        n += 1
        v *= 3
    return n


def division_budget(k):
    return sum(trit_depth(1 << j)-1 for j in range(1, k))


def histories():
    limit = 12
    depths = 0
    windows = 0
    latest = 0
    for z in range(1, 161):
        b = trit_depth(2*z+1)
        stack = [(2*z+1, 0, 0, [])]
        while stack:
            D, K, i, data = stack.pop()
            if i > b:
                require(0 < D < 1 << K and D % 2 == 0, "stable numerator")
                require(i-b <= division_budget(K), "finite floor sum")
                depths += 1
                latest = max(latest, i-b)
                first = data[0][0]
                rows = dict(data)
                for k in range(first, K+1):
                    A, r = rows[k]
                    require(v2(A) == v2(D), "constant binary order")
                    require(3**r < 1 << (k-1), "single division budget")
                    if k < K:
                        t, c = rows[k+1]
                        require(t*3**c == A+(1 << k), "numerator recursion")
                    for m in range(1, K-k+1):
                        current, s = A, 0
                        for j in range(m):
                            current += (1 << (k+j)) * 3**s
                            s += rows[k+j+1][1]
                        require(current == 3**s * rows[k+m][0], "block telescope")
                        windows += 1
            if i == b+5:
                continue
            for j in range(limit-K+1):
                k = K+j
                U = D + (1 << k) - (1 << K)
                if U % 3:
                    continue
                a = U//3
                if i < b:
                    new = []
                elif i == b:
                    if D >= (1 << K):
                        require(D != (1 << K), "no continuation from one")
                        raise AssertionError("upper bound by one")
                    new = [(K, (D, 0))]
                else:
                    new = data.copy()
                if i >= b:
                    for h in range(K+1, k+1):
                        new.append((h, (D + (1 << h) - (1 << K), 0)))
                    new[-1] = k, (a, new[-1][1][1] + 1)
                stack.append((a, k, i+1, new))
    require(latest == 5 and windows, "post-transient histories")
    return depths, windows


def table():
    # Independent finite period sum of MASS (1), without a doubling-cycle solver.
    old = [F(1)]
    tested = 0
    for q in range(1, 6):
        L, m = 3**q, 2 * 3**(q-1)
        current = [F(0)]*L
        for z in range(1, L):
            for a in range(1, m+1):
                t = ((z << a) - 1) % L
                if t % 3 == 0:
                    current[z] += old[t//3] * 9 * 4**(m-a)
            current[z] /= 4**m-1
            if not z % 3:
                require(current[z] == 0, "nonunit vanishing")
                continue
            b = trit_depth(2*z+1)
            c = next(k for k in range(2*q+3) if division_budget(k) >= q-b)
            require(v2(current[z]) >= 2*c, "binary table divisibility")
            delta = current[z] - old[z % len(old)]
            require(delta.denominator % 3 and delta.numerator % 9**(q-1) == 0,
                    "ternary table precision")
            tested += 1
        require(sum(current) == L, "mass consistency")
        old = current
    return tested


if __name__ == "__main__":
    print("clustered tests, exact cycle endpoints, negative coefficients", clustered())
    print("piecewise tests, extensions, switches", piecewise())
    print("table unit entries", table())
    print("dyadic histories after b, block telescopes", histories())
