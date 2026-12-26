"""Direct finite checks for TwoStarts.md, independent of other notes."""

from itertools import product
from random import Random


def word(s):
    return tuple(map(int, s))


TABLE = tuple(map(word, (
    "001111101010000", "100110000101011", "010010100101011",
    "011010000101110", "111001000011010", "001001101111000",
)))
TEMPLATE = word("010111111000000")
A = (10364, 9878)
P = (0, -31, -34)


def rule(a, b, c):
    return 110 >> (4 * a + 2 * b + c) & 1


def trace(x, n):
    w = []
    for _ in range(n):
        w.append(x & 1)
        x = (3 * x + 1) // 2 if x & 1 else x // 2
    return tuple(w), x


def launch(bits):
    z, m = 0, 1 << len(bits)
    for b in reversed(bits):
        z = (2 * z - b) % m
        if b:
            z = (z + (-z * (m % 3) % 3) * m) // 3
    return z


def table():
    for a, b, c in product(range(2), repeat=3):
        s = b * (1 + a)
        x = A[c] + P[s]
        v, y = trace(x, 15)
        assert v == TABLE[3 * c + s] and sum(v) == 7
        assert (v[13], v[8]) == (rule(a, b, c), 1 - rule(a, b, c))
        assert y == 692 + P[c * (1 + b)] and launch(v) == x
        assert trace(137 + 486 * (1 - c) + P[s], 15)[0][-1] == c


def layout(t):
    w = 2 * t + 1
    k = (t + 1) * (w + 1) + 1
    n = 15 * k * (t + 1)
    prefix = (1,) * (7 * k - 6) + (0,) * (8 * k + 6)
    blank = [[], []]
    for i in range((t + 1) * k):
        if 0 < i % k < k - w:
            for j, b in enumerate(TABLE[0]):
                blank[b].append(15 * i + j)
    sources = list(map(iter, blank))
    perm = []
    for i in range(t * k):
        for j, b in enumerate(TEMPLATE):
            if i % k >= k - w and j in (1, 2):
                src = 15 * i + (13 if j == 1 else 8)
            else:
                src = next(sources[b])
            assert src < len(prefix) + len(perm)
            perm.append(src)
    used = set(perm)
    perm.extend(i for i in range(n) if i not in used)
    assert sorted(perm) == list(range(n))
    return w, k, n, prefix, perm


def forward(v, layout):
    _, _, n, prefix, perm = layout
    u = prefix + tuple(v[j] for j in perm)
    return (launch(v) + launch(u)) % (1 << n)


def inverse(total, layout):
    # Clear the two odd denominators in the residual sum at each date.
    _, _, n, prefix, perm = layout
    d, a, b = total, 1, 1
    v = []
    for i in range(n):
        f = prefix[i] if i < len(prefix) else v[perm[i - len(prefix)]]
        e = (d ^ f) & 1
        v.append(e)
        a *= 3 ** e
        b *= 3 ** f
        d = (3 ** (e + f) * d + b * e + a * f) // 2
    return tuple(v)


def tape(row, n):
    m = 1 << n
    rho = 2 ** 15 * pow(3 ** 7, -1, m) % m
    x = 137 + 486 * (1 - row[-1])
    for c in reversed(row[:-1]):
        x = (A[c] + rho * (x - 692)) % m
    return x


def check(row, layout, second):
    w, k, n, prefix, perm = layout
    t = w // 2
    front = (0,) * (k - w)
    default = front + row + (front + (1,) * w) * t
    target = (tape(default, n) + second) % (1 << n)
    recovered = inverse(target, layout)
    stream = front + row
    cone = row
    for _ in range(t):
        cone = tuple(map(rule, cone, cone[1:], cone[2:]))
        r = stream[-w - 2:]
        stream += front + tuple(map(rule, r, r[1:], r[2:]))
    true = trace(tape(stream, n) + (1 << n), n)[0]
    assert recovered == true
    assert true[-1] == stream[-1] == cone[0]
    assert forward(true, layout) == target


if __name__ == "__main__":
    table()
    rng = Random(15)
    runs = rounds = 0
    for t in range(1, 6):
        data = layout(t)
        w, k, n, prefix, perm = data
        second = launch(prefix + TEMPLATE * (t * k))
        rows = product(range(2), repeat=w) if t <= 2 else (
            tuple(rng.randrange(2) for _ in range(w)) for _ in range(4)
        )
        for row in rows:
            check(row, data, second)
            runs += 1
        val = rng.getrandbits(n)
        assert forward(inverse(val, data), data) == val
        v = tuple(rng.randrange(2) for _ in range(n))
        assert inverse(forward(v, data), data) == v
        rounds += 2
    print(f"Two starts: certificate OK, {runs} reductions, {rounds} random round trips")
