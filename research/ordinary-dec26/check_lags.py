"""Independent finite arithmetic checks for Lags.md. Run with assertions on."""

from itertools import product
from random import Random


def power_root(a, e, d):
    low, high = 0, a + 1
    while high > low + 1:
        mid = (low + high) // 2
        if mid**d <= a**e:
            low = mid
        else:
            high = mid
    return low


Z = tuple(map(int, '001111101010000'))
p = (0, -31, -34)
A = (10364, 9878)
# Copy columns 8,13 into 1,2. The other positions stay in their original order.
columns = (0, 8, 13, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 14)
U = tuple(Z[i] for i in columns)
marker = list(Z)
for j in [j for j in range(15) if Z[j] == 0 and j != 13][:6]:
    marker[j] = 1
marker = tuple(marker)


def wires(n, d):
    source = [-1] * n
    for i in range((n+14)//15):
        lag1 = 1 + power_root(i, 1, d)
        lag2 = 1 + power_root(i, 2, d)
        for j, old in enumerate(columns):
            k = 15*(i + (lag1 if j in (1, 2) else lag2)) + j
            if k < n:
                assert source[k] == -1 and 15*i+old < k
                source[k] = 15*i+old
    return source


def shift(v, source):
    return tuple(U[k % 15] if a < 0 else v[a] for k, a in enumerate(source))


def branch(x):
    return (3*x+1)//2 if x & 1 else x//2


def trace(x, n):
    v = []
    for _ in range(n):
        v.append(x & 1)
        x = branch(x)
    return tuple(v), x


def launch(v):
    # Unroll the exact inverse formula once, with one modular inversion.
    z, m = 0, 1
    for i, b in enumerate(v):
        if b:
            z = 3*z - (1 << i)
            m *= 3
    return z*pow(m, -1, 1 << len(v)) % (1 << len(v))


def solve(y, source):
    # Construct the two ordinary starts directly, never invoking the cell table.
    x, z, C, D = y, 0, 1, 1
    v = []
    for j, a in enumerate(source):
        b = v[a] if a >= 0 else U[j % 15]
        if z % 2 != b:
            z += D
            x += C
        assert z % 2 == b
        v.append(x % 2)
        if x % 2:
            C *= 3
        if z % 2:
            D *= 3
        x, z = branch(x), branch(z)
    return tuple(v)


def rule(a,b,c):
    return 110 >> (4*a+2*b+c) & 1


def target(row, t):
    for _ in range(t):
        row = [rule(*v) for v in zip(row, row[1:], row[2:])]
    return row[0]


def reduction(row, t, d):
    L = 2*t + 2
    W, H = L+1, L**d
    J = (t+1)*W - 1
    n = 15*(H+J+1)
    mod = 1 << n
    bits = (0, 0) + tuple(row) + (0,)*(J+1-W)
    prefix = Z*(H-1) + marker
    q = sum(prefix)
    r = pow(3, -7, mod) * (1 << 15) % mod
    a = 11 + 486*(1-bits[J])
    for c in reversed(bits[:J]):
        a = (A[c]+r*(a-692)) % mod
    y = launch(prefix + (0,)*(n-len(prefix))) + ((pow(3,-q,mod)*a) << (15*H)) - launch(U*(H+J+1))
    return n, y % mod


def check(row, t, d):
    n, y = reduction(row, t, d)
    source = wires(n, d)
    v = solve(y, source)
    w = shift(v, source)
    assert (launch(v)-launch(w)) % (1 << n) == y
    # Check the single ordinary orbit, including the strict binary length.
    x = launch(w + v) + (1 << (2*n))
    a, z = trace(x, n)
    assert a == w and (z-x) % (1 << n) == y and x.bit_length() == 2*n+1
    b, _ = trace(z, n)
    assert b == v and v[-1] == target(row, t)


def main():
    assert sum(marker) == 13 and (marker[8], marker[13]) == (1, 0)
    assert U[0:3] == (0, 1, 0) and sum(U) == 7
    for a, b, c in product(range(2), repeat=3):
        s, u = b*(1+a), c*(1+b)
        v, y = trace(A[c]+p[s], 15)
        assert sum(v) == 7 and y == 692+p[u]
        assert (v[8],v[13]) == (1-rule(a,b,c),rule(a,b,c))
        assert trace(11+486*(1-c)+p[s],15)[0][-1] == c
    rng = Random(3590)
    tests = 0
    for t in [1, 2]:
        for row in product(range(2), repeat=2*t+1):
            check(row, t, 3)
            tests += 1
    for t,d in [(3,3), (4,3), (1,4)]:
        for _ in range(2):
            check([rng.randrange(2) for _ in range(2*t+1)], t, d)
            tests += 1
    for n in range(1, 401):
        y = rng.getrandbits(n)
        source = wires(n, 3)
        v = solve(y, source)
        assert (launch(v)-launch(shift(v,source))) % (1 << n) == y
    print(tests, "single-orbit reductions and 400 arbitrary lengths passed")


if __name__ == '__main__':
    main()
