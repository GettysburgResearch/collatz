"""Bounded checks for ORTHOGONAL.md. Run python3 -B check_orthogonal.py."""

from check_mixed import (
    B, coords, determinant, mixed, require, table, triples, valuations,
)


def paired(a, b):
    size = len(a)
    return [
        a[(2*z-1)//3 % size] if z % 3 == 2 else
        b[(z-1)//3] if z % 3 == 1 else 0
        for z in range(3*size)
    ]


def source_basis(q):
    size = 3**q
    for x, y, z in triples(q):
        for i, j in [(x, y), (y, z)]:
            a = [0]*size
            a[i], a[j] = 1, -1
            yield a, [4*v for v in a]
    if q >= 2:
        for x in range(0, size//3, 3):
            for y in [x+size//3, x+2*size//3]:
                a = [0]*size
                a[x], a[y] = 1, -1
                yield a, [0]*size
                yield [0]*size, a


def orthogonal(q, prev):
    if q == 1:
        return mixed(1, [])
    den = 5*17**(q-1)
    old = [paired([36*v for v in c], [-9*v for v in c]) for c in prev]
    fresh = [[den*v for v in paired(a, b)] for a, b in source_basis(q-1)]
    for i, col in enumerate(old):
        require(sum(v*v for v in col) == 81*17*sum(v*v for v in prev[i]),
                "norm of old lift")
        for c in fresh:
            require(not sum(x*y for x, y in zip(col, c)), "orthogonality")
    return old + fresh


def residual(q, h, g):
    # B(q-1)*h_(q-1) in h, B(q)*h_q in g.
    size, length = len(h), len(g)
    half = pow(2, -1, length)
    for y in range(size):
        p = y
        tail = 0
        for k in range(size):
            p = (4*p+1) % size
            tail = 16*tail+h[p]
        require(p == y, "P returns after one full period")
        denom = 16**size - 1
        b = 3*y+1
        a = b*half % length
        gb = 4*(g[(2*b) % length]+g[a])
        ga = 4*(g[b]+g[(a*half) % length])
        require(gb == 4*ga, "kernel pair")
        require(gb*denom*B(q-1) == 9*(h[y]*denom+17*tail)*B(q),
                "exact rational progression sum")
        require(g[b]*denom*B(q-1) == 9*tail*B(q), "off-diagonal term")


def check():
    cols, birth, h, dims = [], [], [1], [0]
    for q in range(1, 6):
        g = table(q, h)
        residual(q, h, g)
        h = g
        cols = orthogonal(q, cols)
        rows = [coords(q, col) for col in cols]
        n = len(rows)
        dims.append(n)
        birth.extend([q]*(n-len(birth)))
        den = 5*17**(q-1)
        m_prev = 0 if q == 1 else 2*3**(q-2)
        require(5*abs(determinant(rows)) == den**n*9**m_prev, "determinant")
        req17 = [1]*dims[-2]
        for l in range(1, q+1):
            count = dims[l]-2*dims[l-1]+(dims[l-2] if l > 1 else 0)
            req17.extend([l-q]*count)
        require(valuations(rows, 17, q+2) == sorted(e+q-1 for e in req17),
                "orders at 17")
        require(valuations(rows, 3, 2*q+1) == sorted(2*(q-l) for l in birth),
                "orders at 3")
        require(valuations(rows, 5, 2) == [0]+[1]*(n-1), "orders at 5")
        for col, l in zip(cols, birth):
            age = q-l
            for z in range(1, len(col)):
                if 3**age > (z+1)*2**age:
                    require(col[z] == 0, "old component vanishes")
        print("depth, dimension, negative order sum at 17", q, n,
              sum(e for e in req17 if e < 0))

    count = 0
    for start in range(1, 20001, 2):
        x, clock, total = start, 0, start+1
        for j in range(30):
            a = ((3*x+1) & -(3*x+1)).bit_length()-1
            total *= 3
            if a > 1:
                count += 1
                total += (2**a-2)*2**clock
                y = ((3*x+1)//4**(a//2)-1)//3
                require(y >= 0 and y % 4 != 1, "tail index")
                v = y
                for k in range(a//2):
                    v = 4*v+1
                require(v == x, "tail presentation")
            x = (3*x+1) >> a
            clock += a
            require(total == (x+1)*2**clock, "sparse clock identity")
    print("multiple-halving departures", count)


if __name__ == "__main__":
    check()

