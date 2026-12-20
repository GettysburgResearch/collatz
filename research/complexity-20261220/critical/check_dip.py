"""Finite checks for STRIP.md and DIP.md. Run with python3 -B check_dip.py.

The large runs test encoding and trajectory shape. Only the separate small
runs verify the unlimited smaller-ancestor condition. No analytic bounds
are tested computationally.
"""
from functools import cache
from itertools import product

# Stérin, tcosmo/computing_with_collatz b224f76c1746dd23dfc081a1c21a4e3a6c291e90,
# NC1/a5-constants.csv. Return constants from GettysburgResearch/collatz PR 249,
# 17b1d1406c5bc5d11a7b30b5a43cdf77fa536007, CRITICAL.md.
I, P = "01234", "41023"
D = (0, 1, 3, 7, 10)
ORIGINAL = (
    (59, 34, 481830689072578523, 13939505713147609, I),
    (59, 34, 186625194282217882, 5399122598275177, "12034"),
    (59, 34, 183098079513016552, 5297082114779110, "12340"),
)


@cache
def returning(length):
    r, v = 227173386544968089795, 252657212304059462359
    u = r * pow(3, -66-length, 1 << 68) % (1 << 68)
    z = (3**(66+length)*u-r) >> 68
    return (199+length, 109+length, (u << (131+length))-90251439,
            v+3**43*z, P)


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def scores(row, label):
    k, s, a, c, g = row
    z, q = a+D[label], 0
    assert 0 <= a < 1 << k
    for j in range(1, k+1):
        q += z & 1
        z = step(z)
        yield q, j
    assert (z, q) == (c+D[int(g[label])], s)


def compose(g, perm):
    return "".join(perm[int(i)] for i in g)


def inv(g):
    return "".join(str(g.index(i)) for i in I)


def checks():
    rows = ORIGINAL + tuple(map(returning, (53, 54, 63)))
    for row, label in product(rows, range(5)):
        for q, j in scores(row, label):
            if row == returning(63):
                if label == 0 and j == 131:
                    assert (1 << (1000*j-26393)) < 3**(1000*q) < (1 << (1000*j-26392))
                elif label == 0:
                    assert 3**q << 26 > 1 << j
                elif label == 1:
                    assert 3**(100*q) << 2634 > 1 << (100*j)
    for first, length, label in product(ORIGINAL, (53, 54), range(5)):
        q0, j0 = 0, 0
        for row in (first, returning(length)):
            for q, j in scores(row, label):
                assert 3**(q0+q) << 32 > 1 << (j0+j)
                assert 3**(q0+q) < 1 << (j0+j+44)
            q0 += row[1]
            j0 += row[0]
            label = int(row[-1][label])
    words = {I: ()}
    for _ in range(6):
        words = {compose(compose(g, row[-1]), P): w+(a,)
                 for g, w in words.items() for a, row in enumerate(ORIGINAL)}
    assert len(words) == 60
    assert all(sum(i > j for k, i in enumerate(g) for j in g[k+1:]) % 2 == 0
               for g in words)
    print("30 row transitions, 30 letters, dip inequalities and 60 permutations passed.")
    return words


def schedule(word):
    a = b = 1
    for j in word:
        a *= 3**196
        b <<= 311
        longer = int(a < b)
        if longer:
            a *= 3
            b *= 2
        assert b <= a and 2*a < 3*b
        yield ORIGINAL[j]
        yield returning(53+longer)


def encode_body(x, y, words):
    # Word 21122 from IP.md is (02)(13). The commutator moves 0 to 1 iff xy=1.
    g, f = ("12034" if x else I), ("23014" if y else I)
    inst = (g, f, inv(g), inv(f))
    first = tuple(schedule(sum((words[a] for a in inst), ())))
    undo = (0,) + words[inv(compose(P, P))] + sum(
        (words[inv(a)] for a in reversed(inst)), ())
    return first, tuple(schedule(undo))


def fixed(word):
    # Single-trajectory row, used only when the current label is zero.
    a = c = k = q = 0
    for b in word:
        fresh = b ^ (c & 1)
        a += fresh << k
        c = step(c + fresh*3**q)
        q += b
        k += 1
    return k, q, a, c, I


def adjust(k, q):
    # Integer certificate for the narrow score interval, using small
    # enclosing rationals for log_2(3) certified below.
    for u in range(1000):
        Q = q+u
        v = (15849625*Q)//10**7-k-u-26
        if v < 0:
            continue
        lo, hi = 15849625*Q, 15849626*Q
        z = (k+u+v)*10**7
        if z+263600000 < lo < hi < z+263700000:
            return (1,)*u+(0,)*v
    raise AssertionError("adjustment failed")


def large_example(x, y, words):
    prefix = fixed((1,)*7)
    first, second = encode_body(x, y, words)
    before = first+(ORIGINAL[0], ORIGINAL[0])
    t0 = sum(r[0] for r in (prefix,)+before)
    q0 = sum(r[1] for r in (prefix,)+before)
    extra = fixed(adjust(t0, q0))
    t = t0+extra[0]+131
    # The toy plateau deliberately uses a shorter scale than the proof.
    tail = fixed((1,)*64+(1, 1, 0, 1, 0)*44)
    rows = (prefix, extra)+before+(returning(63),)+second+(tail,)
    residue = k = 0
    for length, count, a, c, _ in reversed(rows):
        u = ((residue-c) * pow(3, -count, 1 << k)) % (1 << k)
        residue = a+(u << length)
        k += length
    b, trits = 12, 27
    n = k+b
    mod = trits << k
    start = 1 << (n-1)
    X = start+((residue*trits*pow(trits, -1, 1 << k)-start) % mod)
    assert X % trits == 0 and X.bit_length() == n and X % (1 << k) == residue
    z, odds, dip = X, 0, []
    for j in range(1, n+1):
        odds += z & 1
        z = step(z)
        if j == k:
            assert odds == sum(r[1] for r in rows)
        if z <= X:
            dip.append(j)
            assert 96*X < 100*z < 99*X
    assert dip == ([] if x*y else [t])
    return n, t, X-start, mod


def small_examples():
    r, K = 7, 3
    endpoint_mod = 3**(r+K)
    y = (3**r-2**r)*pow(2, -r, endpoint_mod) % endpoint_mod
    # No length j >= 12 can beat the word 1^7 with at most 10 ones.
    assert 3**K < 2**(12-r)
    for j in range(12):
        for w in product((0, 1), repeat=j):
            q = sum(w)
            if q > r+K:
                continue
            num = 0
            for i, bit in enumerate(w):
                if bit:
                    num = 3*num + (1 << i)
            if ((y << j)-num) % 3**q == 0:
                assert 3**q << r < 3**r << j or w == (1,)*7
    # Every smaller ordinary start is followed until its whole future
    # has been seen, with the cycle 1 <-> 2 checked explicitly.
    least = {1: 1, 2: 1}
    assert step(1) == 2 and step(2) == 1
    checked = 0
    for x in range(1, 1 << 16):
        z = x
        while z not in least:
            least[z] = x
            z = step(z)
        assert x == 1 or least[z] < x
        if x % 128 == 127 and x % 27 == 0:
            z = x
            for _ in range(r):
                z = step(z)
                assert z > x and least[z] == x
            checked += 1
    assert checked == 19
    print("Restricted trit test and all-depth small examples:", checked)


if __name__ == "__main__":
    assert __debug__
    # The closer small denominators certify 1.5849625 < log2(3) < 1.5849626.
    # Use rational certificates with comfortably small integer powers.
    from fractions import Fraction
    lo = Fraction(15849625, 10**7)
    hi = Fraction(15849626, 10**7)
    left = Fraction(50508, 31867)
    right = Fraction(16295, 10281)
    assert lo < left < right < hi
    assert 1 << left.numerator < 3**left.denominator
    assert 1 << right.numerator > 3**right.denominator
    words = checks()
    small_examples()
    a, b, c, d = [large_example(x, y, words) for x, y in product(range(2), repeat=2)]
    assert all(z[:2] == a[:2] and z[3] == a[3] for z in (b, c, d))
    assert (a[2]+d[2]-b[2]-c[2]) % a[3] == 0
    print("Four additive programs passed at bit length and exceptional date:", a[:2])
