"""Finite integer checks for TOWER, MODES and RECTANGLE."""
from collections import Counter
from math import gcd, comb
from check_mixed import B, mixed, order, require, small_primes, table


def local_orders(rows, prime, cap):
    """Smith orders up to saturation mod prime**cap on a wide matrix."""
    n = len(rows)
    width = len(rows[0])
    modulus = prime**cap
    a = [[x % modulus for x in row] for row in rows]
    out = []
    for i in range(n):
        best, u, v = cap, i, i
        for j in range(i, n):
            for k in range(i, width):
                x = a[j][k]
                if x and order(x, prime) < best:
                    best, u, v = order(x, prime), j, k
                    if not best:
                        break
            if not best:
                break
        if best == cap:
            out.extend([cap]*(n-i))
            break
        out.append(best)
        a[i], a[u] = a[u], a[i]
        for row in a:
            row[i], row[v] = row[v], row[i]
        pivot = prime**best
        inv = pow(a[i][i]//pivot, -1, modulus)
        a[i] = [(x*inv) % modulus for x in a[i]]
        require(a[i][i] == pivot, 'local pivot')
        for j in range(i+1, n):
            factor, rem = divmod(a[j][i], pivot)
            require(not rem, 'divisibility')
            if factor:
                a[j] = [(x-factor*y) % modulus for x, y in zip(a[j], a[i])]
    return out


def project(q, col):
    # col is scaled by B_q. Output is scaled by B_(q+1) / 5.
    length = 3**q
    z = y = 0
    for _ in range(length):
        y = 16*y+col[z]
        z = (4*z+1) % length
    require(z == 0, 'one R circle')
    cycle = 16**length-1
    vals = [0]*length
    for _ in range(length):
        vals[z] = y
        y = 16*y-cycle*col[z]
        z = (4*z+1) % length
    require(z == 0 and y == vals[0], 'return')
    ans = []
    for z in range(length):
        x, rem = divmod(4*vals[z]+vals[(2*z+1) % length], 5*length*B(q))
        require(not rem, 'integral scaled matrix')
        ans.append(x)
    for z in range(length//3):
        require(not sum(ans[z::length//3]), 'zero primitive sums')
    return ans[:2*length//3]


def ternary(q, births):
    if q == 1:
        return [0, 2]
    # newest negative adjustment occurs at birth 1 when q=2.
    out = []
    for j, n in sorted(Counter(births).items()):
        w = [2*(q-j)+1]*n
        if j < q:
            w[-1] += 1
        if j == (1 if q == 2 else q):
            w[0] -= 1
        out.extend(w)
    return sorted(out)


def smith():
    old, births = [], []
    for q in range(1, 6):
        cols = mixed(q, old)
        births += [q]*(len(cols)-len(old))
        rows = [project(q, c) for c in cols]
        n = len(rows)
        scale = B(q+1)//5
        require(gcd(scale, *(gcd(*row) for row in rows)) == 1, 'actual denominator')
        req, got = ternary(q, births), local_orders(rows, 3, 2*q+3)
        print('depth', q, n, 'by', len(rows[0]), '3-orders', sorted(Counter(got).items()))
        require(req == got, ('3-orders', req, got))
        for p in (2, 5, *small_primes(scale)):
            a = order(scale, p)
            req = [0]+[a]*(n-1)
            if q > 1 and a and B(q-1) % p == 0:
                req[-1] = 2*a
            got = local_orders(rows, p, 2*a+1)
            require(req == got, (q, p, req, got))
        old = cols


def first_zero(x):
    r = order(x+1, 2)
    return (3**r*((x+1) >> r)-1)//2


def decompose(x):
    k = 0
    while x % 8 == 5:
        x = (x-1)//4
        k += 2
    if not first_zero(x) % 2:
        x = (x-1)//2
        k += 1
    require(x > 0 and x % 2 and first_zero(x) % 2, 'core')
    y = 2*x+1 if k % 2 else x
    for _ in range(k//2):
        y = 4*y+1
    return x, k, y


def ordinary():
    for x in range(1, 400000, 2):
        v, k, orig = decompose(x)
        require(orig == x, 'representation')
        z, a, orig = decompose(3*v+2)
        require(a and orig == 3*v+2, 'quotient digit')
        d = order(3*x+1, 2)
        w, l, check = decompose((3*x+1) >> d)
        require(z == w and d == a+k-l, 'clock transfer')
        require(l == (a if k % 2 else max(0, a-2)), 'new index')
        require((a-1) % 6 in [(2, 3), (1, 4), (0, 5)][z % 3], 'letter')
        require(9*v+7 == (3*z+1+a % 2) << a, 'affine rule')
    print('checked 200000 odd launches')


def small_expansion():
    log = {pow(2, i, 27): i for i in range(18)}
    z, coeff = 13, [0]*4
    for k in range(27):
        if z % 3:
            e = (2*k-log[z]) % 18
            for l in range(min(4, e+1)):
                coeff[l] = (coeff[l]+(-1)**(e-l)*comb(e, l)) % 3
        z = (4*z+1) % 27
        if k == 13:
            require(coeff == [0, 0, 0, 2], 'partial Taylor sum')
    require(coeff == [0]*4, 'full Taylor sum')


def rows(q, cap, quotient):
    old = [[1] + [0]*cap]
    for i in range(1, q+1):
        cols = [[0]*(cap+1) for _ in range(3**i)]
        if quotient:
            for z, col in enumerate(cols):
                for f in range(cap+1):
                    a = f+1
                    num = ((3*z+1+a % 2) << a)-7
                    x, rem = divmod(num, 9)
                    if rem:
                        continue
                    prev = old[x % len(old)]
                    for k in range(cap+1-f):
                        col[k+f] += prev[k]
        else:
            for k in range(cap+1):
                for z, col in enumerate(cols):
                    if z % 3 == 2:
                        col[k] += old[((2*z-1)//3) % len(old)][k]
                    if k:
                        col[k] += cols[2*z % len(cols)][k-1]
        old = cols
    return old


def rank_tests():
    h, den = table(1, [1]), 5
    for q in range(1, 6):
        n = 3**q
        h = table(q+1, h)
        g = []
        cn = B(q+1)
        for v in range(n):
            u, w = (3*v+1)*pow(2, -1, 3*n) % (3*n), 3*v+2
            num, rem = divmod(4*h[u]+h[w], 12)
            require(not rem, 'scaled quotient')
            g.append(num)
        new_den = cn//gcd(cn, *h)
        require(cn//gcd(cn, *g) == new_den//5, 'global denominator')
        for p in small_primes(new_den//den):
            a = order(new_den, p)
            for v, x in enumerate(g):
                loss = pow(4, n, p) != 1 and (2*v+1) % n == 0
                actual = cn//gcd(cn, x)
                require(order(actual, p) == (0 if loss else a), 'new prime support')
        den = new_den
        if q > 4:
            break
        cap = 2*n+q
        source, target = rows(q+1, cap, False), rows(q, cap, True)
        for v, terms in enumerate(target):
            u, w = (3*v+1)*pow(2, -1, 3*n) % (3*n), 3*v+2
            pair = [c+(source[w][i-1] if i else 0)
                    for i, c in enumerate(source[u])]
            req = [c-(pair[i-1] if i else 0) for i, c in enumerate(pair)]
            require(terms == req, 'two targets')
            y = terms[:]
            for _ in range(q-1):
                y = [y[0]]+[u0-u1 for u0, u1 in zip(y[1:], y)]
            for i in range(cap, 2*n-1, -1):
                y[i] -= y[i-2*n]
            require(not any(y[2*n:]), 'degree')
            require(sum(y) == 2 and sum(y[::2]) == sum(y[1::2]), 'real signs')
            exc = (2*v+1) % n == 0
            for sign in (1, -1):
                a = [sign**i*(y[i]+sign*y[n+i]) for i in range(n)]
                vanishes = a[:n//3] == a[n//3:2*n//3] == a[2*n//3:]
                require(vanishes == (exc and sign == -1), 'newest roots')
            h0 = order(2*v+1, 3)
            req = 3**h0 if h0 < q else {1: 3, 2: 10}.get(q, 2*n//3+3)
            z = [c % 3 for c in y]
            for i in range(req+1):
                for j in range(len(z)-2, -1, -1):
                    z[j] = (z[j]-z[j+1]) % 3
                require(bool(z[0]) == (i == req), 'order at -1')
                z = z[1:]
        print('two targets and exact rank, all', n, 'rows at depth', q)
    print('denominators and small prime support through 5')


if __name__ == '__main__':
    ordinary()
    small_expansion()
    rank_tests()
    smith()
