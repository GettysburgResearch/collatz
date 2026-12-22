"""Finite checks for BLOCKS.md, requiring only Python 3.10 or later."""
from collections import deque
from itertools import product

R = (481830689072578523, 186625194282217882, 183098079513016552)
W = (13939505713147609, 5399122598275177, 5297082114779110)
OFFSET = (0, 1, 3, 7, 10)
ID = (0, 1, 2, 3, 4)
C = (1, 2, 0, 3, 4)
GENERATORS = ID, C, (1, 2, 3, 4, 0)
TARGET = (1, 0, 3, 2, 4)


def run(x, n):
    q = 0
    for _ in range(n):
        q += x & 1
        x = (3*x + 1 if x & 1 else x) >> 1
    return x, q


def mul(a, b):
    return tuple(b[j] for j in a)


def perm(word):
    ans = ID
    for g in word:
        ans = mul(ans, GENERATORS[g])
    return ans


def base_words():
    words = {ID: ()}
    queue = deque([ID])
    while queue:
        p = queue.popleft()
        for letter in (1, 2):
            cell = mul(p, GENERATORS[letter])
            if cell not in words:
                words[cell] = words[p] + (letter,)
                queue.append(cell)
    assert len(words) == 60
    return words


WORDS = base_words()


def controls(r):
    for g, word in WORDS.items():
        if g[4] != 4 or g == ID or mul(g, g) != ID:
            continue
        result = [(0, j) for j in word]
        for i in range(1, r):
            result = result + [(i, 1)] + result + [(i, 1), (i, 1)]
        if perm([j for i, j in result]) == TARGET:
            return result
    raise AssertionError("Missing base element")


def word(r, assignment):
    return [letter if assignment[i] else 0 for i, letter in controls(r)]


def anchor(letters, a, p):
    precision = p + 59*len(letters)
    modulus = 1 << precision
    j = ((1 << 59)*pow(3**34, -1, modulus)) % modulus
    v = a
    for g in reversed(letters):
        v = (R[g] + j * (v-W[g])) % modulus
    return v


def lift(z, t):
    U = 1 << t
    y = 9*U//2 + (z-9*U//2) % (2*U)
    if y % 3 == 0:
        y += 2*U
    v, c = divmod(y, 9)
    x = 64*v + {1: 4, 2: 8, 4: 24, 5: 34, 7: 49, 8: 48}[c]
    assert x.bit_length() == t+6
    assert run(x, 6) == (y, 2)
    return x


def test_program():
    for g, p in enumerate(GENERATORS):
        for i, d in enumerate(OFFSET):
            assert run(R[g]+d, 59) == (W[g]+OFFSET[p[i]], 34)
    for r in range(2, 9):
        for assignment in product(range(2), repeat=r):
            assert perm(word(r, assignment)) == (TARGET if all(assignment) else ID)
    for r in (2, 3, 4):
        t = 59*len(controls(r))
        modulus = 2 << t
        values = {a: anchor(word(r, a), 0, 1)
                  for a in product(range(2), repeat=r)}
        base = values[(0,)*r]
        diffs = [values[tuple(int(i == j) for j in range(r))]-base
                 for i in range(r)]
        for a, z in values.items():
            assert (base + sum(b*d for b, d in zip(a, diffs))) % modulus == z
            x = lift(z, t)
            assert run(x, t+6)[0] & 1 == all(a)
    print("All 15 instruction rows, AND words through 8 parties, and parity lifts passed")


def balanced(length, ones=0, used=0, v=0):
    if used == length:
        yield v
        return
    if ones < length//2:
        yield from balanced(length, ones+1, used+1, v | (1 << used))
    if 2*ones > used:
        yield from balanced(length, ones, used+1, v)


def low_bits(parities, length, a, s):
    # Solve the lower triangular system one bit at a time.
    z, y, q = 0, a, s
    for j in range(length):
        e = (parities >> j) & 1
        if (y & 1) != e:
            y += 3**q
            z += 1 << j
        y = (3*y + 1 if e else y) >> 1
        q += e
    return z, y, q


def test_digits():
    # Small arithmetic samples for the recursion. The asymptotic
    # Diophantine lemma is neither required nor checked by this test.
    k0, s0, h = 105, 80, 6
    low = low_bits((1 << s0)-1, k0, 0, 0)[0]
    c, s = run(low, k0)
    assert s == s0
    lengths = (20, 10, 4)
    blocks = []
    for i, length in enumerate(lengths):
        later = sum(lengths[i+1:])
        chosen = {}
        for pat in balanced(length):
            z, y, q = low_bits(pat, length, c, s)
            key = y % (1 << later)
            if key in chosen:
                z0, y0 = chosen[key]
                v = (y-y0) >> later
                if v % (1 << h):
                    blocks.append(((z0, z), v * 3**(later//2)))
                    c, s = y0 % (1 << (h+later)), q
                    break
            chosen[key] = z, y
        else:
            raise AssertionError("No matched columns in finite sample")
    mask = (1 << h)-1
    words = []
    for bits in product((0, 1), repeat=4):
        x, k = low, k0
        for i, (words_i, delta) in enumerate(blocks):
            x += words_i[bits[i]] << k
            k += lengths[i]
        last = ((bits[3] - c) * pow(3, -s, mask+1)) & mask
        x += last << k
        y, q = run(x, k)
        expected = sum(bits[i] * col[1] for i, col in enumerate(blocks)) + bits[3]
        assert y & mask == expected & mask and q == s
        words.append(x)
    assert len(set(words)) == 16

    # Exercise carry locality of the six-step length adjustment.
    for top in range(4):
        table = {}
        for parts in product(range(2), repeat=4):
            z = (top << 20) + sum((2+9*b) << (5*i) for i, b in enumerate(parts))
            x = lift(z, 21)
            assert run(z, 21)[0] % 2 == run(x, 27)[0] % 2
            for i, b in enumerate(parts):
                chunk = (x >> (5*i+6)) & 31
                assert table.setdefault((i, b), chunk) == chunk
    print("Four consecutive independent blocks and quotient carries passed")


def test_descent():
    r = 3
    m = len(controls(r))
    p = 59*m
    h = 59*m+p
    # Fix the count first. Here we select a small positive fractional
    # part of log2(3^S) using exact integer comparisons.
    S = 6*h
    while True:
        t = (3**S).bit_length()
        if 2 * 3**(2*S) <= 1 << (2*t):
            break
        S += 1
    k, s = t-h, S-34*m
    assert 0 < s < k
    low, c, q = low_bits((1 << s)-1, k, 0, 0)
    assert q == s
    for a in product((0, 1), repeat=r):
        z = anchor(word(r, a), -1, p)
        high = ((z-c)*pow(3, -s, 1 << h)) % (1 << h)
        x = low + (high << k) + (1 << t)
        y = x
        assert x.bit_length() == t+1
        first = None
        for step in range(1, t+2):
            y = (3*y + 1 if y & 1 else y) >> 1
            if y < x and first is None:
                first = step
            if step == t:
                if all(a):
                    assert 2*y > x and 5*y < 4*x
                else:
                    assert 2*y > 3**p*x
        assert first == (t if all(a) else None)
    print("All eight three-input descent and gap checks passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    test_program()
    test_digits()
    test_descent()
