"""Exact checks and encoder for CRITICAL.md. Python 3.10+, no third-party packages."""
from itertools import product
from functools import cache

D = (0, 1, 3, 7, 10)
I = "01234"
PERM = "41023"
R = 227173386544968089795
V = 252657212304059462359
GAPS = (0, 10, 24, 17, 7)
# Stérin, tcosmo/computing_with_collatz b224f76c1746dd23dfc081a1c21a4e3a6c291e90
# NC1/a5-constants.csv, three rows. Entry format (length, odd count, r, w, images).
ORIGINAL = (
    (59, 34, 481830689072578523, 13939505713147609, I),
    (59, 34, 186625194282217882, 5399122598275177, "12034"),
    (59, 34, 183098079513016552, 5297082114779110, "12340"),
)


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def walk(x, k):
    s = 0
    for _ in range(k):
        s += x & 1
        x = step(x)
    return x, s


def compose(p, q):
    return "".join(q[int(i)] for i in p)


@cache
def return_block(l):
    assert l >= 0
    u = R * pow(3, -66-l, 2**68) % 2**68
    v = (3**(66+l) * u - R) // 2**68
    r = -90251439 + (u << (131+l))
    return 199+l, 109+l, r, V + 3**43 * v, PERM


def check_tables():
    for i, h in enumerate(GAPS):
        assert walk(-90251439 + D[i], 131) == (-1, 66+h)
        assert walk(3**h * R - 1, 68) == (V + D[int(PERM[i])], 43-h)
    for k, s, r, w, g in ORIGINAL + tuple(map(return_block, (0, 53, 54, 256))):
        assert 0 <= r < 2**k
        for i in range(5):
            assert walk(r + D[i], k) == (w + D[int(g[i])], s)
    # Check the prefix inequalities with integers, including the junction.
    for first, l, i in product(ORIGINAL, (53, 54), range(5)):
        # The first full letter already forces a large ordinary input (LIFETIME).
        k0, _, r0, w0, _ = first
        k1, _, r1, _, _ = return_block(l)
        z = r0 + ((((r1-w0)*pow(3, -34, 1 << k1)) % (1 << k1)) << k0)
        assert 2**307 <= (z+D[i]) % (1 << 311)
        a = b = 1
        for k, s, r, w, g in (first, return_block(l)):
            x = r + D[i]
            for _ in range(k):
                if x & 1:
                    a *= 3
                b *= 2
                assert a * 2**32 > b and a < b * 2**39
                x = step(x)
            i = int(g[i])
    print("Entry, exit, lift samples, 15 original transitions and 30 prefix tests passed.")


def dictionary():
    words = {I: ()}
    for k in range(1, 7):
        words = {compose(compose(g, row[4]), PERM): w + (j,)
                 for g, w in words.items() for j, row in enumerate(ORIGINAL)}
    assert len(words) == 60
    assert all(sum(a > b for i, a in enumerate(g) for b in g[i+1:]) % 2 == 0
               for g in words)
    return words


def blocks(word):
    # Track twice the total yes multiplier if we were to stop here.
    a, b = 2 * 3**60, 2**96
    assert b <= a and 2*a < 3*b
    for j in word:
        first = ORIGINAL[j]
        a *= 3**196
        b <<= 311
        long = int(a < b)
        if long:
            a *= 3
            b *= 2
        assert b <= a and 2*a < 3*b
        yield first
        yield return_block(53 + long)


def encode(word):
    """State 1 descends, state 0 rises. No use of the final state here."""
    assert word
    table = list(blocks(word))
    anchor, mod = -1, 2**36
    for k, s, r, w, _ in reversed(table):
        u = ((anchor-w) * pow(3, -s, mod)) % mod
        anchor = r + (u << k)
        mod <<= k
    u = ((anchor+1) * pow(3, -60, mod)) % mod
    assert u
    return ((mod+u) << 60) - 1


def check_program(word, result):
    x = encode(word)
    n = x.bit_length()
    t = n-1
    assert t == 96 + sum(row[0] for row in blocks(word))
    z = x
    for _ in range(t-1):
        z = step(z)
        assert x < z < x << 76
    z = step(z)
    if result:
        assert x < 2*z and 5*z < 4*x
    else:
        assert x << 56 < z < x << 76
    for _ in range(56):
        z = step(z)
        if not result:
            assert z > x
    return n


if __name__ == "__main__":
    assert __debug__, "Run without -O"
    check_tables()
    words = dictionary()
    print("Six-letter dictionary:", len(words), "even permutations.")
    lengths = set()
    runs = 0
    for count in range(1, 4):
        for u in product((I, "12034", "20134"), repeat=count):
            state = sum(int(g[0]) for g in u) % 3
            if state == 2:
                continue
            word = sum((words[g] for g in u), ())
            lengths.add(check_program(word, state))
            runs += 1
    print("First descent and height checks:", runs, "programs at bit lengths", sorted(lengths))
