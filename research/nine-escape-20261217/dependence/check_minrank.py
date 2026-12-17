"""Finite checks for D2 and D3. Python 3.10+, standard library.

Rank, prime factorizations, slopes and common-divisor witnesses use integers
or fractions. The positive scaling checks use floating point with tolerance.
"""
from fractions import Fraction as F
from math import ceil, gcd, isclose, log2, sqrt
from random import Random


def check(value, message):
    if not value:
        raise ArithmeticError(message)


def exact_rank(matrix):
    rows = [list(map(F, row)) for row in matrix]
    pivot = 0
    for col in range(len(rows[0])):
        where = next((i for i in range(pivot, len(rows)) if rows[i][col]), None)
        if where is None:
            continue
        rows[pivot], rows[where] = rows[where], rows[pivot]
        first = rows[pivot]
        for i in range(pivot + 1, len(rows)):
            if rows[i][col]:
                scale = rows[i][col] / first[col]
                rows[i] = [x-scale*y for x, y in zip(rows[i], first)]
        pivot += 1
    return pivot


def verify_scaling(matrix, weights):
    rows, weights = zip(*[(r, w) for r, w in zip(matrix, weights) if any(r)])
    n = len(rows[0])
    heights = [sum(w*abs(row[i]) for w, row in zip(weights, rows)) for i in range(n)]
    check(min(heights) > 0, "zero column")
    d = [[w*e/h for e, h in zip(row, heights)] for w, row in zip(weights, rows)]
    eps = max((sum(min(abs(r[i]), abs(r[j])) for r in d)
               for i in range(n) for j in range(i)), default=0.)
    c = [1.]*n
    for _ in range(85):
        rho = [sqrt(sum((a*t)**2 for a, t in zip(row, c))) for row in d]
        c = [1/sqrt(sum(r[i]**2/s for r, s in zip(d, rho))) for i in range(n)]
    check(isclose(sum(rho), n, rel_tol=1e-10), "row sum")
    k = max(1, ceil(2*(n-1)*eps))
    check(sum(c) <= 2*sqrt(k)*n + 1e-8, "column scaling")
    good = [i for i in range(n) if c[i] <= 4*sqrt(k)]
    check(2*len(good) >= n, "too few columns")
    squares = 0.
    for i in good:
        for j in good:
            g = sum(c[i]*r[i]*c[j]*r[j]/s for r, s in zip(d, rho))
            if i == j:
                check(isclose(g, 1., rel_tol=1e-10), "Gram diagonal")
            else:
                squares += g*g
    check(squares <= 2*eps*sum(c[i]**2 for i in good) + 1e-8, "Gram off diagonal")
    rank = exact_rank(rows)
    check(rank+1e-8 >= len(good)**2/(len(good)+squares), "principal rank")
    check(rank+1e-8 >= n/2/(1+32*eps*k), "rank bound")
    return rank


def examples():
    rng = Random(23091)
    count = 0
    for n in range(2, 24):
        for shape in range(4):
            if shape == 0:
                matrix = [[(10**6 if i == j else 1) for i in range(n)]
                          for j in range(n)]
            elif shape == 1:
                matrix = [[1 for _ in range(n)]]
            elif shape == 2:
                matrix = [[int(i in (j, j+1)) for i in range(n)]
                          for j in range(n-1)]
            else:
                matrix = [[rng.choice([-7, -2, 0, 0, 1, 3, 83]) for _ in range(n)]
                          for _ in range(n//2+1)]
                matrix.append([1]*n)
            verify_scaling(matrix, [log2(i+2) for i in range(len(matrix))])
            count += 1
    return count


def trajectory(x, n):
    values, clocks, offsets, u = [x], [0], [0], [F(1)]
    for i in range(n):
        numerator = 3*values[-1]+1
        a = (numerator & -numerator).bit_length()-1
        values.append(numerator >> a)
        offsets.append(3*offsets[-1]+(1 << clocks[-1]))
        clocks.append(clocks[-1]+a)
        u.append(F(values[-1] << clocks[-1], 3**(i+1)*x))
        check(offsets[-1] == (values[-1] << clocks[-1])-3**(i+1)*x,
              "prefix transport")
    return values, clocks, offsets, u


def factor(n):
    factors = {}
    p = 2
    while p*p <= n:
        while n % p == 0:
            factors[p] = factors.get(p, 0)+1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        factors[n] = 1
    return factors


def strip(n, removed):
    while (g := gcd(n, removed)) > 1:
        n //= g
    return n


def orbit_checks():
    total = highs = collision = valid = 0
    for x in (1, 3, 7, 9, 27, 31, 97, 6171, 77031, 230631):
        values, a, offsets, u = trajectory(x, 60)
        labels = [factor(y) for y in offsets[2:19]]
        primes = sorted(set().union(*labels))
        matrix = [[entry.get(p, 0) for entry in labels] for p in primes]
        verify_scaling(matrix, list(map(log2, primes)))
        highs += sum(max(row) > 1 for row in matrix)
        c, z = 0, x
        while z % 3 == 0:
            z //= 3
            c += 1
        n = len(values)-1
        excluded = {i for i in range(1, n)
                    if any(u[i]**(j+c) <= u[j]**(i+c) for j in range(i+1, n+1))}
        q = 6
        for i in range(1, n):
            for j in range(i+1, n+1):
                total += 1
                d, b = j-i, a[j]-a[i]
                carry = (values[j] << b) - 3**d*values[i]
                check(0 < carry < 3**b, "carry size")
                check(carry % gcd(offsets[i], offsets[j]) == 0, "offset gcd")
                check(carry % gcd(values[i], values[j]) == 0, "state gcd")
                h, k = next((h, k) for h in range(1, q+1) for k in range(h+1)
                            if abs(h*i-k*j)*q <= j)
                v = u[i]**h/u[j]**k
                if v == 1:
                    check(i in excluded and h*(i+c) == k*(j+c), "exact relation")
                    collision += 1
                else:
                    common = strip(gcd(offsets[i], offsets[j]), 6*x)
                    check((v.numerator-v.denominator) % common == 0,
                          "full common powers")
                    valid += 1
    check(highs > 0 and collision > 0, "missing stress cases")
    return total, valid, collision, highs


def periodic_orders():
    verified = 0
    for r, s in ((4,3), (8,3), (16,9), (32,27)):
        earlier = 1
        for m in range(1, 90):
            gap = r**m - s**m
            part = strip(gap, earlier)
            if m > 6:
                check(part > 1, "missing primitive factor")
                check(gcd(part, earlier) == 1, "nonprimitive factor")
                verified += 1
            earlier *= gap
    return verified


if __name__ == "__main__":
    print("synthetic scaling examples", examples())
    pairs, nonexact, exact, high = orbit_checks()
    print("orbit pairs", pairs, "nonexact", nonexact, "exact", exact,
          "prime rows with higher order", high)
    print("primitive pivots", periodic_orders())
