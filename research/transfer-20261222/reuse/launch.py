"""Build and test integer-affine Collatz launches. Python 3.10+, no packages."""
from dataclasses import dataclass
from functools import cache
from itertools import combinations, product


def tr(x, k):
    q = 0
    for _ in range(k):
        if x & 1:
            x = (3*x+1)//2
            q += 1
        else:
            x //= 2
    return x, q


@cache
def alphabet(k, q):
    return tuple(sum((1 << i)*3**(q-j-1) for j, i in enumerate(w))
                 for w in combinations(range(k), q))


@dataclass(frozen=True)
class Row:
    k: int
    q: int
    c: int
    shift: int = 0


@dataclass(frozen=True)
class Leaf:
    variable: int
    k: int
    q: int


def sum_clock(seq):
    return sum(z.k for z in seq), sum(z.q for z in seq)


def pair(k, q, a, b, old, new, shift=0):
    assert a in alphabet(k, q) and b in alphabet(k, q)
    assert (1 << k)*new == 3**q*old+b-a
    return Row(k, q, a, shift)


def small(d):
    """Return d -> 1 with 2/1 and 3/1 rows."""
    out = []
    while d > 1:
        if d % 4 == 2:
            v = (3*d+4)//8
            a, b = (2, 4) if 8*v > 3*d else (4, 2)
            out.append(pair(3, 1, a, b, d, v))
        else:
            v = (3*d+2)//4
            z = 4*v-3*d
            out.append(pair(2, 1, 1+max(-z, 0), 1+max(z, 0), d, v))
        assert 1 <= v <= 4*d//5
        d = v
    return out


def leaf_schedule(H):
    clocks = [sum_clock(small(d)) for d in range(1, H+1)]
    R = max(q for k, q in clocks)
    S = max(k-2*q for k, q in clocks)
    Q = R+2*S
    return 2*Q+S+8, Q+3


def normalize(d, K, Q):
    K, Q = K-8, Q-3
    rows = small(abs(d))
    k, q = sum_clock(rows)
    e = K-2*Q-k+2*q
    f = Q-q-2*e
    assert min(e, f) >= 0
    rows += [pair(5, 2, 5, 28, 1, 1)]*e + [pair(2, 1, 1, 2, 1, 1)]*f
    assert sum_clock(rows) == (K, Q)
    if d > 0:
        return rows + [pair(8, 3, 19, 248, 1, 1)]
    # Reverse each pair, then change -1 back into +1.
    rev = []
    diff = -d
    for row in rows:
        B, M = 1 << row.k, 3**row.q
        c = next(z for z in alphabet(row.k, row.q) if (M*diff+z-row.c) % B == 0)
        diff = (M*diff+c-row.c)//B
        rev.append(Row(row.k, row.q, c))
    assert diff == 1
    return rev + [pair(8, 3, 46, 329, -1, 1)]


@cache
def wire_data():
    # The 14/9 alphabet from PR 249. Keep direct witnesses in each class.
    B, M = 1 << 14, 3**9
    C = alphabet(14, 9)
    assert max(C)-min(C) < 200*(M-B)
    reps = {}
    modB = {a % B: a for a in C}
    for a in C:
        for b in C:
            reps.setdefault((b-a) % M, a)
        if len(reps) == M:
            break
    assert len(reps) == M
    short = {1: []}
    for _ in range(6):
        for d, path in tuple(short.items()):
            for a in C:
                b = modB.get((a-M*d) % B)
                if b is not None:
                    short.setdefault((M*d+b-a)//B, path + [Row(14, 9, a)])
    assert all(d in short for d in range(-200, 201))
    modM = {b % M: b for b in C}
    return reps, modM, short


def wire(d):
    reps, modM, short = wire_data()
    B, M = 1 << 14, 3**9
    rows = []
    while abs(d) > 200:
        a = reps[B*d % M]
        b = modM[(B*d+a) % M]
        e = (B*d+a-b)//M
        assert abs(e) < abs(d) and B*d == M*e+b-a
        rows.append(Row(14, 9, a))
        d = e
    return short[d] + rows[::-1]


@cache
def triple_data():
    # Move (0,d,d+1) -> (0,v,v+1), always keeping the adjacent labels.
    H, J = 12, 11
    cover = {}
    edges = []
    for k in range(2, J+1):
        B = 1 << k
        for q in range(1, k):
            M = 3**q
            if M >= B:
                break
            C = set(alphabet(k, q))
            inv = pow(M, -1, B)
            for a in sorted(C):
                if a+B-M not in C:
                    continue
                for b in sorted(C):
                    # b for zero, a and a+B-M for d and d+1.
                    r = ((b-a)*inv) % B
                    row = Row(k, q, b)
                    for d in range(r or B, H+1, B):
                        v = (M*d+a-b)//B
                        if 0 <= v <= H:
                            edges.append((d, v, row))
                    if abs(b-a) <= min((B-M)*H, M*(H+1)-1):
                        for z in range(r, 1 << J, B):
                            cover.setdefault(z, (row, a))
    paths = {0: []}
    for _ in range(H):
        for d, v, row in edges:
            if v in paths:
                paths.setdefault(d, [row]+paths[v])
    assert len(cover) == 1 << J and len(paths) == H+1
    return cover, paths


def triple(d):
    cover, paths = triple_data()
    rows = []
    while d > 12:
        row, a = cover[d % 2048]
        M, B = 3**row.q, 1 << row.k
        v = (M*d+a-row.c)//B
        assert B*v == M*d + a - row.c and 0 <= v < d
        d = v
        rows.append(row)
    return rows + paths[d]


def negate():
    return pair(6, 2, 80, 7, 1, -1, shift=1)


def and_program(left, right):
    k, q = sum_clock(right)
    z = 16 + (15*pow(3, -q, 16)) % 16
    p = 3**q*z
    assert p % 16 == 15
    # 4/2 row at anchor 2. Only the upper pair remains distinct.
    return (left + wire((1 << k)*z) + right
            + [Row(4, 2, 14)] + triple(8+9*((p-15)//16)))


def make(tree, clock):
    """A leaf is a variable index. Unary tuples negate, binary tuples AND."""
    if isinstance(tree, int):
        return [Leaf(tree, *clock)]
    if len(tree) == 1:
        return make(tree[0], clock)+[negate()]
    a, b = (make(t, clock) for t in tree)
    if sum_clock(a)[0] < sum_clock(b)[0]:
        a, b = b, a
    return and_program(a, b)


def evaluate(tree, x):
    if isinstance(tree, int):
        return x[tree]
    if len(tree) == 1:
        return 1-evaluate(tree[0], x)
    return evaluate(tree[0], x)*evaluate(tree[1], x)


def leaves(tree):
    return 1 if isinstance(tree, int) else sum(map(leaves, tree))


def starts():
    C = []
    for w in combinations(range(8), 6):
        if all(3**j >= 1 << i for j, i in enumerate(w)):
            C.append(sum((1 << i)*3**(5-j) for j, i in enumerate(w)))
    assert len(C) == 12
    return C


def check_starts():
    C = starts()
    gaps = []
    for j in (17, 18, 19):
        r = sorted(c*pow(2, -j, 729) % 729 for c in C)
        gaps.append(max(b-a for a, b in zip(r, r[1:]+[729+r[0]])))
    assert max(gaps) <= 118 and pow(2, 486, 729) == 1
    return gaps


def padding(k, q):
    p = 2*k+10
    r, t = 0, 3**(q+6)
    while True:
        while t < 1 << (8+r+k+p):
            t *= 3
            r += 1
        n = 8+r+k+p+1
        if (n+1) % 486 in (17, 18, 19):
            assert 2*t >= 1 << n and 4*t < 3*(1 << n)
            return p, r, n
        p += 1
        assert p <= 2*k+500


def shrink(alpha, N, H):
    z = 0
    for d in range(1, H+1):
        z = (z+alpha) % N
        y = z if 2*z <= N else z-N
        if abs(y)*H <= N:
            return (d, y) if y >= 0 else (-d, -y)
    raise AssertionError("pigeonhole")


def compile_launch(tree):
    H = 128*leaves(tree)
    seq = make(tree, leaf_schedule(H))
    k, q = sum_clock(seq)
    p, r, n = padding(k, q)
    N = 1 << (n+1)
    coef = {}
    K = Q = C = 0
    for node in seq:
        if isinstance(node, Leaf):
            alpha = ((1 << (8+r+K))*pow(3, -6-r-Q, N)) % N
            d, v = shrink(alpha, N, H)
            assert v > 0
            coef[node.variable] = coef.get(node.variable, 0)+v
            rows = normalize(d, node.k, node.q)
        else:
            rows = [node]
        for z in rows:
            C = C*3**z.q + ((z.c-(z.shift << z.k)) << K)
            K += z.k
            Q += z.q
    assert (k, q) == (K, Q)
    # Desired body state is 2**(p+1)-1 plus the answer bit.
    w = (((1 << (p+1))-1) << k)-C
    y = (((w + 3**q) << r)*pow(3, -q-r, N)-1) % N
    inv = pow(729, -1, N)
    for c in starts():
        a = (((y << 8)-c)*inv) % N
        if 9*N <= 32*a <= 15*N:
            assert sum(map(abs, coef.values()))*128 <= N
            return a, coef, (k, q, p, r, n)
    raise AssertionError("initial octave")


def replay(tree):
    a, coef, (k, q, p, r, n) = compile_launch(tree)
    assert set(coef) == set(range(len(coef)))
    for x in product((0, 1), repeat=len(coef)):
        value = evaluate(tree, x)
        X = a+sum(coef[i]*x[i] for i in coef)
        assert X.bit_length() == n
        y, count = tr(X, 8)
        assert count == 6
        assert (y+1) % (1 << r) == 0
        y = ((y+1) >> r)*3**r-1
        z, count = tr(y, k)
        assert count == q
        assert z % (1 << (p+2)) == (1 << (p+1))-1+value
        # Iterate the actual positive launch again one shortcut at a time.
        z = X
        for i in range(1, n+1):
            z = (3*z+1)//2 if z & 1 else z//2
            if i < n:
                assert z > X
        assert (z < X) == value == z % 2
    print(f"{tree}: {2**len(coef)} assignments, body {k}, binary length {n}", flush=True)


if __name__ == "__main__":
    for d in [1, -1]:
        for v in [1, -1]:
            a, b = (19, 248) if d == v else (329, 46)
            if d < 0:
                a, b = b, a
            pair(8, 3, a, b, d, v)
    print("prefix gaps over 729:", check_starts())
    assert tr(2, 4) == tr(3, 4) == (2, 2)
    assert tr(17, 4) == (10, 2) and tr(18, 4) == (11, 2)
    assert 16*2-9*2 == 14
    print("triple cover and base:", [len(v) for v in triple_data()])
    print("wire residue cover:", len(wire_data()[0]))
    for case in (0, (0,), (0, 1), ((0, 1), (0,)), (((0, 1),), 2)):
        replay(case)
