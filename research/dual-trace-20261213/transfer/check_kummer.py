"""Exact finite controls for KUMMER.md. Only the Python standard library."""

from collections import Counter
from itertools import permutations, product
from fractions import Fraction

from check_extension import check, tensor_trace
from check_prime_tensor import cycles


def skew(n):
    terms = [(0, 1)]
    for j in range(n):
        terms += [(2**j + 3*c, 3*w) for c, w in terms]
    return terms


def test_cartier():
    tests = 0
    for n in range(10):
        b = 2**n
        terms = skew(n)
        for x in range(-30, 61):
            y, grade = x, 0
            for _ in range(n):
                bit = y % 2
                y = (3**bit * y + bit) // 2
                grade += bit
            forward = [((c + x*w)//b, w) for c, w in terms if (c + x*w) % b == 0]
            check(forward == [(y, 3**grade)], "forward", x, n)
            tests += 1
        inverse = Counter()
        for x in range(1, 12*b + 1):
            y, grade = x, 0
            for _ in range(n):
                bit = y % 2
                y = (3**bit * y + bit) // 2
                grade += bit
            if y <= 12:
                inverse[y, grade, x] += 1
        found = Counter()
        for y in range(1, 13):
            # Simultaneous Cartier on the logarithmic x,u differential.
            current = [(c-b*y, w) for c, w in terms]
            for r in range(n + 1):
                for v, w in current:
                    if w == 1:
                        found[y, r, -v] += 1
                current = [(v//3, w//3) for v, w in current if v % 3 == w % 3 == 0]
                tests += 1
        check(found == inverse, "Cartier", n)
    print(f"PASS {tests} forward and inverse section tests")


# The reduction x^r = sum c_j x^j for a primitive generator of F_{3^r}.
# The complete power enumeration below verifies primitivity.
REDUCTIONS = {
    3: (2, 1, 0),
    4: (1, 1, 0, 0),
    6: (1, 1, 0, 0, 0, 0),
    8: (1, 0, 0, 1, 0, 0, 0, 0),
    9: (2, 1, 1, 1, 0, 0, 0, 0, 0),
}


class Field:
    """Field elements are generator exponents. The sentinel -1 means zero."""

    def __init__(self, r):
        self.relation = REDUCTIONS[r]
        self.r = r
        self.m = 3**r - 1
        one = (1,) + (0,)*(r-1)
        powers = []
        x = one
        for _ in range(self.m):
            powers.append(x)
            x = tuple((a + x[-1]*b) % 3
                      for a, b in zip((0,) + x[:-1], self.relation))
        logs = {x: i for i, x in enumerate(powers)}
        check(x == one and len(logs) == self.m and (0,)*r not in logs, "generator")
        self.zech = [logs.get(((x[0]+1) % 3,) + x[1:], -1) for x in powers]

    def add(self, x, y):
        if min(x, y) < 0:
            return max(x, y)
        z = self.zech[(y-x) % self.m]
        return -1 if z == -1 else (x+z) % self.m

    def scale(self, x, e):
        return -1 if x < 0 else (x+e) % self.m

    def multiply9(self, x, y):
        # In (Z/9)[x]/(the same polynomial), reducing coefficients modulo 3
        # gives the chosen residue field. This is used only on basis tuples.
        v = [0]*(2*self.r-1)
        for i, a in enumerate(x):
            for j, b in enumerate(y):
                v[i+j] += a*b
        for i in range(len(v)-1, self.r-1, -1):
            for j, a in enumerate(self.relation):
                v[i-self.r+j] += a*v[i]
        return tuple(a % 9 for a in v[:self.r])

    def teich_table(self, Q):
        # Raise the generator to |F| to remove its principal unit mod 9.
        one = (1,) + (0,)*(self.r-1)
        x = (0, 1) + (0,)*(self.r-2)
        for _ in range(self.r):
            x = self.multiply9(self.multiply9(x, x), x)
        z = one
        for _ in range(self.m // (Q-1)):
            z = self.multiply9(z, x)
        table = [one]
        for _ in range(1, Q-1):
            table.append(self.multiply9(table[-1], z))
        check(self.multiply9(table[-1], z) == one, "Teichmuller generator")
        return table


def norm_sum(F, table, n, q, zeta):
    counts = Counter()
    for u in range(F.m):
        v = u
        for j in range(n):
            if v < 0:
                break
            v = F.add(v, (3*v + 2**j * zeta) % F.m)
        if v >= 0:
            counts[(v - 3**q * u) % len(table)] += 1
    return tuple(sum(c * table[e][j] for e, c in counts.items()) % 9 for j in range(F.r))


def test_orbits(n, q, H, M, extension=1):
    # H=1 or 2. Reconstruct the actual orbit product using the reduced
    # local linear terms, and compare to the cycle polynomial.
    a, b, Q = 3**q, 2**n, 3**M
    F = Field(M*extension)
    table = F.teich_table(Q)
    digits = [c for c, w in skew(n) if w == a]
    R = Fraction(max(digits), b-a)
    unit = table[0]
    coeff = [unit] + [(0,)*F.r for _ in range(H)]
    for d in range(1, H+1):
        D = b**d - a**d
        check((Q-1) % D == 0, "field")
        pending = set(range(D))
        while pending:
            k = min(pending)
            orbit = []
            while k in pending:
                pending.remove(k)
                orbit.append(k)
                k = k*a*pow(b, -1, D) % D
            if len(orbit) != d:
                continue
            local = unit
            for k in orbit:
                sums = norm_sum(F, table, n, q, k*(F.m//D))
                P = tuple(sum(table[(c*k*((Q-1)//D)) % (Q-1)][j] for c in digits) % 9
                          for j in range(F.r))
                if extension == 3:
                    P = F.multiply9(F.multiply9(P, P), P)
                modulus = 9 if extension == 3 else 3
                check(all((u+v) % modulus == 0 for u, v in zip(sums, P)), "norm sum")
                local = F.multiply9(local, tuple(-u for u in sums))
            for i in range(H, d-1, -1):
                prod = F.multiply9(coeff[i-d], local)
                coeff[i] = tuple((u-v) % 9 for u, v in zip(coeff[i], prod))
    expected = [1] + [0]*H
    if extension == 1:
        for cycle in cycles(a, b, digits, 1, R):
            d = len(cycle)
            for i in range(H, d-1, -1):
                expected[i] -= b**d * expected[i-d]
        modulus = 3
    else:
        check(H == 1 and extension == 3)
        expected[1] = -(b-a)*tensor_trace(a, b, digits, 3, 1, False)
        modulus = 9
    for v, e in zip(coeff, expected):
        check((v[0]-e) % modulus == 0 and all(x % modulus == 0 for x in v[1:]),
              "orbit product", n, q, H, extension)
    print(f"PASS ({n},{q}) H={H} norms F_{Q**extension} to F_{Q}, modulus {modulus}")


def test_coefficients():
    # At (2,1), zeta=1, B(u)=1+2u^2+u^8. Compute Res(h,B)
    # as the determinant of multiplication by B in F_27[u]/h.
    F = Field(3)
    total = 0
    for d in (2, 3):
        perms = [
            (p, 13 * sum(p[i] > p[j] for i in range(d) for j in range(i+1, d)))
            for p in permutations(range(d))
        ]
        acc = -1
        for h in product(range(-1, F.m), repeat=d):
            if h[0] < 0:
                continue
            total += 1
            powers = [[0]+[-1]*(d-1)]
            for _ in range(d+7):
                v = powers[-1]
                w = [-1] + v[:-1]
                if v[-1] >= 0:
                    w = [F.add(a, F.scale(b, 13 + v[-1])) for a, b in zip(w, h)]
                powers.append(w)
            rows = []
            for j in range(d):
                rows.append([F.add(F.add(a, F.scale(b, 13)), c)
                             for a, b, c in zip(powers[j], powers[j+2], powers[j+8])])
            for perm, sign in perms:
                v = [row[i] for row, i in zip(rows, perm)]
                if min(v) >= 0:
                    acc = F.add(acc, (sign+sum(v)-2*h[0]) % F.m)
        check(acc == -1, "coefficient", d)
    print(f"PASS degree 2 and 3 reductions from {total} explicit monic resultants")


if __name__ == "__main__":
    test_cartier()
    test_coefficients()
    for args in ((2, 1, 2, 6), (3, 1, 1, 4), (4, 2, 1, 6),
                 (5, 3, 1, 8), (2, 1, 1, 3, 3)):
        test_orbits(*args)
