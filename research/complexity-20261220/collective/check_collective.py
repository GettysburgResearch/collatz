"""Exact finite checks for the proposed results in this directory. Standard library."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from functools import lru_cache
from math import prod


def step(n, k):
    q = 0
    for _ in range(k):
        p = n % 2
        n = (3**p * n + p) // 2
        q += p
    return n, q


def sign(i, r):
    return (-1)**(r - i.bit_count())


def mixed(xs):
    r = len(xs).bit_length() - 1
    assert 1 << r == len(xs)
    return sum(sign(i, r)*x for i, x in enumerate(xs))


@lru_cache(None)
def alphabet(k, q):
    C = tuple(sum(2**t * 3**(q-i-1) for i, t in enumerate(ts))
              for ts in combinations(range(k), q))
    assert len(set(c % 2**k for c in C)) == len(C)
    for c in C:
        y = -c * pow(3**q, -1, 2**k) % 2**k
        assert step(y, k) == ((y * 3**q + c) // 2**k, q)
    return C


@lru_cache(None)
def four(k, q):
    C = alphabet(k, q)
    pair = {a-b: (a, b) for a in C for b in C}
    return {x+y: (a, b, c, d) for x, (a, b) in pair.items()
            for y, (d, c) in pair.items()}


OFFSETS = tuple(range(-2, 3))


def bands(u):
    D = four(10, 8)
    rows = {i: {j for j in OFFSETS if u + 1024*j - 6561*i in D}
            for i in OFFSETS}
    good_rows = {i for i in OFFSETS if len(rows[i]) >= 3}
    good_cols = {j for j in OFFSETS if sum(j in rows[i] for i in OFFSETS) >= 3}
    return rows, good_rows, good_cols


def check_large_alphabet():
    # Cover C+C-(C+C) modulo M. Start with cyclic rotations, then check
    # the last few unmarked residues directly against the complete pair set.
    B, M = 2**17, 3**14
    C = alphabet(17, 14)
    assert len(C) == 680
    assert 2*(max(C)-min(C)) < 15*(M-B)
    assert 16*1024+37830 < 10*6561
    S = {(a+b) % M for a in C for b in C}
    assert len(S) == 64907
    packed = bytearray((M+7)//8)
    for x in S:
        packed[x >> 3] |= 1 << (x & 7)
    bits = int.from_bytes(packed, 'little')
    doubled = bits | (bits << M)
    remaining = (1 << M)-1
    for i, x in enumerate(S):
        remaining &= ~(doubled >> x)
        if not remaining:
            return
        if i % 100 == 0 and remaining.bit_count() <= 1000:
            while remaining:
                low = remaining & -remaining
                j = low.bit_length()-1
                assert any((y+j) % M in S for y in S)
                remaining ^= low
            return
    assert remaining == 0


def check_alphabets():
    for k, q, expected in [(10, 8, 42321), (8, 6, 5663)]:
        D = four(k, q)
        assert len(D) == expected
        assert all(mixed(w) == u for u, w in D.items())
        assert len(set(u % 3**q for u in D)) == 3**q
    D = four(10, 8)
    assert max(D) == 37830 and 6561**3 > 2**8 * 1024**3
    assert all(1024*i in D for i in range(-10, 11))
    assert min(min(len(s) for s in bands(u)[1:]) for u in range(-1023, 6561)) == 3
    assert min(sum(v-729*i in four(8, 6) for i in OFFSETS) for v in range(729)) == 4


def binary_blocks(h, d, parallel=False):
    """Choose columns in order 00,10,01,11. Return (k, q, C) blocks."""
    assert abs(d) <= 2**h
    n = (3*h+7)//8
    B, M = 1024, 6561
    D = four(10, 8)
    if not parallel:
        # Equivalent bounded table for every choice of the backward digit.
        index = inverse_index()
        out = []
        for _ in range(n):
            u = index[B*d % M]
            out.append((10, 8, D[u]))
            d = (B*d-u)//M
        assert abs(d) <= 10
        out.append((10, 8, D[B*d]))
        return out[::-1]
    n = max(2, n + n % 2)
    y_n, v = divmod(256*d, 729)
    y = [y_n * B**(n-j) // M**(n-j) for j in range(n+1)]
    E = [None] + [bands(B*y[j]-M*y[j-1]) for j in range(1, n+1)]
    choices = [None]*(n+1)
    choices[0] = min(E[1][1])
    for j in range(2, n, 2):
        choices[j] = min(E[j][2] & E[j+1][1])
    last = four(8, 6)
    choices[n] = min(i for i in E[n][2] if v-729*i in last)
    for j in range(1, n, 2):
        choices[j] = min(i for i in E[j][0][choices[j-1]]
                         if choices[j+1] in E[j+1][0][i])
    e = [a+b for a, b in zip(y, choices)]
    out = [(10, 8, D[B*e[0]])]
    out.extend((10, 8, D[B*e[j]-M*e[j-1]]) for j in range(1, n+1))
    out.append((8, 6, last[v-729*choices[n]]))
    return out


@lru_cache(None)
def inverse_index():
    return {u % 6561: u for u in four(10, 8)}


def encode(h, target, blocks):
    """Solve for all inputs modulo total precision via a single odd inverse."""
    B = M = 1
    C = [0]*len(target)
    for k, q, constants in blocks:
        C = [3**q*x+B*y for x, y in zip(C, constants)]
        B *= 2**k
        M *= 3**q
    modulus = B << h
    inv = pow(M, -1, modulus)
    seed = [inv*(B*y-c) % modulus for y, c in zip(target, C)]
    assert mixed(seed) % modulus == 0
    K, S = sum(k for k, q, _ in blocks), sum(q for k, q, _ in blocks)
    for lift in (1, 3):
        for start, y in zip(seed, target):
            out, count = step(start+lift*modulus, K)
            assert count == S and (out-y) % (1 << h) == 0
    return K, S, seed


@lru_cache(None)
def large_pairs():
    C = alphabet(17, 14)
    return {(a+b) % 3**14: (a,b) for a in C for b in C}


def fast_blocks(h, d):
    B, M = 2**17, 3**14
    pairs = large_pairs()
    n = 0
    out = []
    while M**n < (1 << h)*B**n:
        u = B*d % M
        j = next(x for x in pairs if (x+u) % M in pairs)
        a, f = pairs[(j+u) % M]
        b, c = pairs[j]
        delta = a-b-c+f
        assert (B*d-delta) % M == 0
        d = (B*d-delta)//M
        out.append((17, 14, (a,b,c,f)))
        n += 1
    assert abs(d) <= 16
    delta = inverse_index()[1024*d % 6561]
    d = (1024*d-delta)//6561
    D = four(10, 8)
    return [(10, 8, D[1024*d]), (10, 8, D[delta])] + out[::-1]


def high_block(k, r, delta):
    """Columns for one block with one even departure and a prescribed mixed value."""
    C = sorted(alphabet(k, k-1))
    M = 3**(k-1)
    c = []
    s = 0
    for j in range(k-1):
        u = 2**(k-2-j) * 3**j
        assert C[j+1]-C[j] == u and (delta-s) % 3**j == 0
        digit = ((delta-s)//3**j * (-1)**(k-2-j) + 1) % 3 - 1
        s += digit*u
        if digit:
            c.append((j, digit))
    assert (delta-s) % M == 0
    m = (delta-s)//M
    c.extend([(k-2, 1 if m > 0 else -1)] * (3*abs(m)))
    assert len(c) <= 2**(r-1)
    plus = [i for i in range(2**r) if sign(i, r) == 1]
    minus = [i for i in range(2**r) if sign(i, r) == -1]
    out = [C[0]] * 2**r
    for a, b, (j, v) in zip(plus, minus, c):
        out[a], out[b] = (C[j+1], C[j]) if v == 1 else (C[j], C[j+1])
    assert mixed(out) == delta
    return k, k-1, tuple(out)


def high_blocks(h, r, d):
    k = 2**(r-1)-2
    B, M = 2**k, 3**(k-1)
    n = 1
    while M**n <= 2**(h+1)*B**n:
        n += 1
    e = [(2*d*B**(n-i)+M**(n-i))//(2*M**(n-i)) for i in range(n+1)]
    assert e[0] == 0 and e[-1] == d
    return [high_block(k, r, B*y-M*x) for x, y in zip(e, e[1:])]


def check_writers():
    for h in (1, 3, 9, 17, 32, 68):
        for d in (-2**h, -1, 0, 1, 2**h-1, 2**h):
            target = [19, 3, 8, d-8]
            assert mixed(target) == d
            encode(h, target, fast_blocks(h, d))
            for parallel in (False, True):
                encode(h, target, binary_blocks(h, d, parallel))
    for r in (4, 5, 6):
        for h in (3, 10, 31):
            target = [(i**3*7+5*i*i+3) % 2**h for i in range(2**r)]
            target[-1] += 1 << (h-1)
            d = mixed(target) % 2**h
            encode(h, target, high_blocks(h, r, d))
    for h, r in [(4, 6), (10, 7), (20, 8)]:
        k = 2
        while 2**(h-r+4)*2**k > 3**(k-1):
            k += 1
        assert 2**(r-1) >= 2*k+6
        for d in (-(1 << h), 1 << h):
            encode(h, [0]*(2**r-1)+[d], [high_block(k, r, (1 << k)*d)])


def check_tiny():
    assert [step(73+431*s, 9) for s in range(3)] == [(107, 6), (728, 6), (1333, 6)]
    assert [step(1+5*s, 3) for s in range(3)] == [(2, 2), (8, 2), (13, 2)]
    for x, y, z, t in product((0, 1), repeat=4):
        start = 11337+6063*(x+y)-1536*(z+t)
        assert start > 0
        out, q = step(start, 12)
        assert q == 8 and out % 4 == (2*x*y-z*t) % 4


def check_layer(w=3):
    """Every raw input is read before and after all writes. All 4**w inputs."""
    # Keys: -1 is the constant, 2j and 2j+1 are bits, 2w+j is their product.
    coeff = {-1: 0, **{2*w+j: 2**j for j in range(w)}}
    h = w
    literal = [('read', i) for i in range(2*w)]
    schedule = literal + [('write', j) for j in range(w)] + literal[::-1]
    lengths = []
    for kind, i in reversed(schedule):
        if kind == 'read':
            K, S = 2, 1
            template = alphabet(K, S)
            assert template == (1, 2)
            extra = {-1: -1, i: -1}
        else:
            d = coeff.pop(2*w+i)
            blocks = binary_blocks(h, d)
            K, S, v = encode(h, [0, 0, 0, d], blocks)
            extra = {-1: v[0], 2*i: v[1]-v[0], 2*i+1: v[2]-v[0]}
        mod = 1 << (h+K)
        inv = pow(3**S, -1, mod)
        coeff = {j: (a << K)*inv % mod for j, a in coeff.items()}
        for j, a in extra.items():
            coeff[j] = (coeff.get(j, 0)+a*(inv if kind == 'read' else 1)) % mod
        h += K
        lengths.append((K, S))
    lengths.reverse()
    assert max(coeff) < 2*w
    for x in range(1 << (2*w)):
        seed = coeff[-1]+sum(coeff[j]*(x >> j & 1) for j in range(2*w))
        start = seed % (1 << h) + (1 << h)
        for (kind, i), (k, q) in zip(schedule, lengths):
            if kind == 'read':
                assert start % 4 == -(1+((x >> i) & 1))*3 % 4
            start, odd = step(start, k)
            assert odd == q
        target = sum((1 << j) for j in range(w) if x >> (2*j) & 3 == 3)
        assert start % (1 << w) == target
    print(f"{w} simultaneous ANDs, {4**w} starts of {h+1} bits, {h-w} steps, all assignments")


def conditional_test():
    """Exact basis check for the conditional product identity, w = 1,2,3."""
    for w, p in product((1, 2, 3), (F(1, 2), F(2, 3))):
        n = 1 << w
        a = p/(1+p)
        var = a*(1-a)
        assert -a*a/var == -p
        assert (p*p*(1-p))**2/(p*(1-p)*p*p*(1-p*p)) == p/(1+p)
        for z in range(n):
            free = [i for i in range(w) if not (z >> i & 1)]
            basis = [s for s in range(n) if s & z == 0]
            def feature(x, s):
                m = prod(a if x >> i & 1 else 1-a for i in free)
                if z & ~x:
                    return 0
                return m*prod(((x >> i & 1)-a) for i in free if s >> i & 1)
            for x, y in product(range(n), repeat=2):
                rhs = sum((-p/var)**s.bit_count()*feature(x, s)*feature(y, s)
                          for s in basis)
                lhs = (prod(p if x >> i & 1 else 1-p for i in range(w))
                       * prod(p if y >> i & 1 else 1-p for i in range(w))
                       / prod(p*p if z >> i & 1 else 1-p*p for i in range(w))
                       if x & y == z else 0)
                assert lhs == rhs


def check_rectangles():
    for Fmap in permutations(range(4)):
        zero = sum((Fmap[x & y]+Fmap[X & Y]-Fmap[x & Y]-Fmap[X & y]) % 4 == 0
                   for x, X, y, Y in product(range(4), repeat=4))
        assert zero*8**2 <= 7**2 * 4**4


# Rational interval arithmetic for the decimal comparisons in SPEED.md.
def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def sub(x, y):
    return x[0]-y[1], x[1]-y[0]


def mul(x, y):
    terms = [a*b for a in x for b in y]
    return min(terms), max(terms)


def div(x, y):
    assert y[0] > 0
    return mul(x, (F(1)/y[1], F(1)/y[0]))


def exact(a):
    return F(a), F(a)


def ln_unit(x):
    assert 1 <= x <= 2
    t = (x-1)/(x+1)
    value = 2*sum(t**j/j for j in range(1, 40, 2))
    return value, value+2*t**41/(41*(1-t**2))


def lg(x):
    x, m = F(x), 0
    while x >= 2:
        x, m = x/2, m+1
    while x < 1:
        x, m = x*2, m-1
    return add(exact(m), div(ln_unit(x), ln_unit(F(2))))


def entropy(x):
    return add(mul(exact(-x), lg(x)), mul(exact(x-1), lg(1-x)))


def check_speed():
    r, p = F(33988, 10**6), F(13, 20)
    a = div(exact(1-2*r), lg((1-r)/r))
    b = sub(mul(a, entropy(r)), exact(r*(1-r)))
    G = add(sub(lg(3), exact(1)), mul(lg(9), b))
    factor = mul(lg(9), a)
    assert sub(G, factor)[0] > 0
    assert div(exact(17), sub(mul(exact(14), lg(3)), exact(17)))[1] < F(328, 100)
    assert div(add(entropy(p*p), mul(factor, entropy(p))), G)[0] > F(254, 100)
    assert div(add(exact(1), factor), G)[0] > F(2634, 1000)


if __name__ == '__main__':
    check_speed()
    conditional_test()
    check_rectangles()
    check_alphabets()
    check_large_alphabet()
    check_writers()
    check_tiny()
    check_layer()
    print('All finite checks passed.')
