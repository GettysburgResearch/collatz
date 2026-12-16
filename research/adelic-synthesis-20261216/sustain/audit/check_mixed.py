"""Exact finite checks of MIXED through depth five.

Pure Python 3. Run as python3 -B check_mixed.py. Add --all-minors to
exhaust all nonempty minors through depth three. All columns are integers
after multiplication by B_q. Small square determinants use Bareiss division.
"""

import argparse
from itertools import combinations
from math import gcd


def require(ok, reason):
    if not ok:
        raise AssertionError(reason)


def B(q):
    return (4**(2*3**(q-1)) - 1)//3**q if q else 1


def order(value, p):
    require(value, "finite order of zero")
    out = 0
    while value % p == 0:
        value //= p
        out += 1
    return out


def triples(q):
    L = 3**q
    if q == 1:
        return [(0, 1, 2)]
    s = pow(2, 2*(L//9), L)
    return [(z, z*s % L, z*s**2 % L) for z in range(L//3) if z % 3]


def coords(q, column):
    require(q == 1 or not any(column[::3]), "unit support")
    result = []
    for x, y, z in triples(q):
        require(column[x]+column[y]+column[z] == 0, "primitive sums")
        result.extend((column[x], column[y] if q == 1 else -column[z]))
    return result


def complement(q):
    L = 3**q
    previous = [z for z in range(L//3) if q == 2 or z % 3]
    left = {(3*z+1)*pow(2, -1, L) % L for z in previous}
    for x, y, z in triples(q):
        require((x in left) == (y in left) == (z in left), "full triple support")
        if x not in left:
            for a, b in [(x, y), (y, z)]:
                col = [0]*L
                col[a], col[b] = 1, -1
                yield col


def invert(q, target):
    # (4-U)f = target/B_(q-1). Solve on the entire unit cycle,
    # returning B_q f. Integrality is part of the test.
    L = len(target)
    z, total = 1, 0
    for i in range(2*(L//3)):
        total = 4*total + target[z]
        z = 2*z % L
    value, rem = divmod(total, L * B(q-1))
    require(z == 1 and not rem, "full denominator")
    col = [0]*L
    scale = B(q)//B(q-1)
    for i in range(2*(L//3)):
        col[z] = value
        value = 4*value - scale * target[z]
        z = 2*z % L
    require(value == col[1] and z == 1, "doubling return")
    return col


def mixed(q, old):
    if q == 1:
        return [[-5, -2, 7], [10, 5, -15]]
    cols, L = [], 3**q
    for prev in old:
        rhs = [9*prev[(2*z-1)//3 % (L//3)] if z % 3 == 2 else 0
               for z in range(L)]
        cols.append(invert(q, rhs))
    g0, *others = complement(q)
    cols.append(invert(q, [3*B(q-1)*x for x in g0]))
    for g in others:
        cols.append(invert(q, [B(q-1)*(x-y) for x, y in zip(g, g0)]))
    return cols


def table(q, old):
    # Finite positive geometric period sum from MASS, independent of invert().
    L, m = 3**q, 2*3**(q-1)
    out = []
    for z in range(L):
        num = 0
        for a in range(1, m+1):
            t = ((z << a)-1) % L
            if t % 3 == 0:
                num += old[t//3] * 9 * 4**(m-a)
        value, rem = divmod(num, L*B(q-1))
        require(not rem, "table denominator")
        out.append(value)
    return out


def determinant(rows, scale=1):
    # The return value is det(rows)/scale**(n-1), tested by exact division
    # after every Bareiss pivot. This keeps the fifth-depth integers small.
    a = [row.copy() for row in rows]
    n = len(a)
    prev, sign = scale, 1
    for i in range(n-1):
        j = next((j for j in range(i, n) if a[j][i]), None)
        if j is None:
            return 0
        if i != j:
            a[i], a[j] = a[j], a[i]
            sign = -sign
        pivot = a[i][i]
        for j in range(i+1, n):
            first = a[j][i]
            for k in range(i+1, n):
                a[j][k], rem = divmod(a[j][k]*pivot-first*a[i][k], prev)
                require(not rem, "exact Bareiss division")
        prev = pivot
    return sign*a[-1][-1]


def valuations(rows, p, depth):
    modulus = p**depth
    a = [[x % modulus for x in row] for row in rows]
    n = len(a)
    result = []
    for i in range(n):
        best, u, v = depth, i, i
        for j in range(i, n):
            for k in range(i, n):
                x = a[j][k]
                if x and order(x, p) < best:
                    best, u, v = order(x, p), j, k
        if best == depth:
            result.extend([depth]*(n-i))
            break
        result.append(best)
        a[i], a[u] = a[u], a[i]
        for row in a:
            row[i], row[v] = row[v], row[i]
        pivot = p**best
        inv = pow(a[i][i]//pivot, -1, modulus)
        a[i] = [(x*inv) % modulus for x in a[i]]
        require(a[i][i] == pivot, "unit normalization")
        for j in range(i+1, n):
            factor, rem = divmod(a[j][i], pivot)
            require(not rem, "local pivot")
            a[j] = [(x-factor*y) % modulus for x, y in zip(a[j], a[i])]
    return result


def small_primes(n):
    for p in range(5, 2000, 2):
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p


def check(all_minors=False):
    old, h, birth = [], [1], []
    prime_checks = 0
    minors = 0
    for q in range(1, 6):
        columns = mixed(q, old)
        next_h = table(q, h)
        den = B(q)
        diff = [x - den//B(q-1)*h[i % len(h)] for i, x in enumerate(next_h)]
        require(columns[0] == diff, "first column equals h_q-h_(q-1)")
        m_prev = 2*len(h)//3 if q > 1 else 0
        dimension = 2*len(h) - m_prev
        require(len(columns) == dimension, "correct number of mixed columns")
        birth.extend([q]*(dimension-len(old)))
        for l, col in zip(birth, columns):
            require(all(x % 3**max(0, 2*(q-l)-1) == 0 for x in col),
                    "individual column order")
        # Use the transpose throughout. Smith orders and absolute determinant
        # are unchanged and the first row is then the primitive we just tested.
        rows = [coords(q, col) for col in columns]
        require(all(len(r) == dimension for r in rows), "square matrix")
        require(abs(determinant(rows, den)) == 9**m_prev, "determinant formula")
        if q <= 3:
            for k in range(1, dimension+1):
                if q == 3 and k > 2 and not all_minors:
                    continue
                for I in combinations(range(dimension), k):
                    for J in combinations(range(dimension), k):
                        d = determinant([[rows[i][j] for j in J] for i in I])
                        require(d % den**(k-1) == 0, "minor denominator")
                        minors += 1
        expected = sorted(2*(q-l) for l in birth)
        require(valuations(rows, 3, 2*q) == expected, "ternary orders")
        require(valuations(rows, 2, 1) == [0]*dimension, "binary unit")
        for p in small_primes(den):
            a = order(den, p)
            require(valuations(rows, p, a) == [0]+[a]*(dimension-1),
                    "single auxiliary coordinate")
            if q == 5 and p == 163:
                require(gcd(den, *next_h) == 163, "table missing the pole")
                require(all(x % 163 == 0 for x in rows[0]), "primitive missing pole")
                require(any(x % 163 for row in rows for x in row), "pole restored")
            prime_checks += 1
        print("depth, dimension, table cancellation", q, dimension, gcd(den, *next_h))
        h, old = next_h, columns
    print("minors, auxiliary prime-power checks", minors, prime_checks)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--all-minors", action="store_true")
    check(parser.parse_args().all_minors)
