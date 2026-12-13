"""Finite identities in ALL_FREQUENCIES, JETS and SYSTEMS.

Run with python -OB. The small primes are for exact checks only.
"""
from itertools import product
from math import prod


def require(ok, witness):
    if not ok:
        raise ArithmeticError(witness)


def local():
    # Fourier identity in Q[z]/(1+...+z^(q-1)), times (q-1)^2.
    count = 0
    for p in (3, 5, 7, 11, 13, 17):
        for h, a in product(range(p), repeat=2):
            coeff = [0] * p
            for b in range(p):
                c = (a-b) % p
                coeff[c*h % p] += (p*(b == 0)-1)*(p*(c == 0)-1)
            for x in range(1, p):
                if (x+h) % p:
                    coeff[-a*x % p] -= p
            require(len(set(coeff)) == 1, (p, h, a, coeff))
            count += 1
    print(count, "local character convolutions")


def jets():
    count = 0
    for p in (3, 5, 7):
        for e in range(1, 16):
            for v, c in product(range(p), repeat=2):
                # Clear the denominator 1+c v^e in (7) of JETS.
                # v (1+c v^e) (1-U/v')/(1-U/v) * (1-U/v)
                # has coefficients (v (1+c v^e), -1, 0, ...).
                row = [1+c*v**e] + [c*v**(e-k) for k in range(1, e+1)]
                coeff = [(v*row[k]-row[k-1]) % p for k in range(1, e+1)]
                require(coeff == [p-1]+[0]*(e-1), (p, v, c, e))
                if v == 0:
                    require(row == [1]+[0]*(e-1)+[c], (p, c, e, row))
                count += 1
    print(count, "cleared leading-jet identities")


def cube():
    # At q=3 the linear primes are T-a for a=0,1,2.
    # Use R=1, m=3, n=5. The three distinct primes together fit
    # in the low space even though there are eight cube vertices.
    vertices = list(product(range(2), repeat=3))
    def cube_at(x):
        return tuple(x[0] + sum(u*v for u, v in zip(x[1:], e)) for e in vertices)

    def local_at(a):
        return [tuple(1-3*((t+a**5) % 3 == 0) for t in cube_at(x))
                for x in product(range(3), repeat=4)]

    # Local disjoint subsets, with denominators cleared by 2^8.
    table = {0: 1}
    for a in range(3):
        local_rows = local_at(a)
        sums = [sum(prod(v for i, v in enumerate(row) if (mask >> i) & 1)
                    for row in local_rows) for mask in range(256)]
        nxt = {}
        for mask, s in table.items():
            sub = mask ^ 255
            while True:
                t = mask | sub
                nxt[t] = nxt.get(t, 0) + s*sums[sub]
                if not sub:
                    break
                sub = (sub-1) & (mask ^ 255)
        table = nxt
    expected = sum(t*2**(8-mask.bit_count()) for mask, t in table.items())

    # Each polynomial variable here has three free coefficients.
    table = {}
    for f in product(range(3), repeat=3):
        roots = sum((a**5+f[0]+a*f[1]+a*a*f[2]) % 3 == 0 for a in range(3))
        table[f] = 5-3*roots
    rows = list(table)
    add = [[rows.index(tuple((a+b) % 3 for a, b in zip(x, y))) for y in rows]
           for x in rows]
    w = [table[f] for f in rows]
    actual = 0
    for x, a, b in product(range(27), repeat=3):
        base = [x, add[x][a], add[x][b], add[add[x][a]][b]]
        t = prod(w[y] for y in base)
        actual += t * sum(prod(w[add[y][c]] for y in base) for c in range(27))
    require(expected == actual, (expected, actual))
    print(27**4, "cube inputs, cleared sum", actual)


if __name__ == "__main__":
    local()
    jets()
    cube()
