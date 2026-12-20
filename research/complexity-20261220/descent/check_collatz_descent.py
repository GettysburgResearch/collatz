"""Replay the finite ingredients and sample the first-descent reduction.

Python 3.10+, standard library only. Run with python3 check_collatz_descent.py.
The three starting residues are from Tristan Stérin's A5 table (7 Dec 2026).
https://tristan.st/computing_with_collatz/a5-constants.txt
The other constants, encoder, decoder, and tests below are derived separately.
"""
from itertools import product
from random import Random

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")

D = (0, 1, 3, 7, 10)
B = 1 << 59
A = 3**34
R = (481830689072578523, 186625194282217882, 183098079513016552)
G = ((0, 1, 2, 3, 4), (1, 2, 0, 3, 4), (1, 2, 3, 4, 0))


def T(x):
    return (3*x+1)//2 if x & 1 else x//2


def check_blocks():
    ws = []
    for r, g in zip(R, G):
        targets = set()
        assert 0 <= r < B
        for i, delta in enumerate(D):
            y, odd = r + delta, 0
            for _ in range(59):
                odd += y & 1
                y = T(y)
            assert odd == 34
            targets.add(y - D[g[i]])
        assert len(targets) == 1 and min(targets) >= 0
        ws.append(targets.pop())
    # The identity, a 3-cycle and a 5-cycle generate all 60 even permutations.
    group = {G[0]}
    depth = 0
    while True:
        bigger = group | {tuple(g[i] for i in f) for g in G for f in group}
        if bigger == group:
            break
        depth += 1
        group = bigger
    assert len(group) == 60 and depth == 8
    assert ws == [13939505713147609, 5399122598275177, 5297082114779110]
    assert 3**34 * (1 << 25) < (1 << 20) * (B-A)
    assert all((u-v) % B > (1 << 22) for u in R for v in R if u != v)
    assert 3**154 > 2**243 and 3**32 > 2**50
    print("Targets", ws, "group", len(group), "maximum generator length", depth)
    return tuple(ws)


W = check_blocks()


def params(m):
    assert m >= 1
    p, r = 64*m, 0
    num, den = 3**(34*m), 1 << (59*m+p)
    while 2*num < den:
        num *= 3
        den *= 2
        r += 1
    assert 2*num >= den and 4*num < 3*den and r <= 120*m
    return r, p


def encode(word, ordinary=False):
    """Sequential reference implementation of the modular encoder."""
    m = len(word)
    r, p = params(m)
    a, mod = 0, 1 << p
    for j in reversed(word):
        h = ((a-W[j]) * pow(A, -1, mod)) % mod
        a = R[j] + B*h
        mod *= B
    u = ((a+1) * pow(3, -r, mod)) % mod
    assert 0 < u < mod == 1 << (59*m+p)
    extra = r+34*m if ordinary else 0
    x = (((mod << extra)+u) << r) - 1
    assert x.bit_length() == r + 59*m + p + 1 + extra
    return x


def decode(x, m):
    """Recover the generator list by independent block estimates."""
    r, _ = params(m)
    y = (x+1)//(1 << r) * 3**r - 1
    result = []
    for j in range(m):
        center = (y * A**j >> (59*j)) % B
        near = [a for a, residue in enumerate(R)
                if min((center-residue) % B, (residue-center) % B) < 1 << 21]
        assert len(near) == 1
        result.append(near[0])
    return tuple(result)


def run(word, ordinary=False):
    x = encode(word, ordinary)
    assert decode(x, len(word)) == word
    i = 0
    for g in word:
        i = G[g][i]
    if i not in (0, 1):
        return None
    L = x.bit_length()
    t = L-1
    y = x
    for _ in range(t-1):
        y = (3*y+1 if y & 1 else y//2) if ordinary else T(y)
        assert y > x
    y = (3*y+1 if y & 1 else y//2) if ordinary else T(y)
    if i == 0:
        assert x < 2*y and 5*y < 4*x
    else:
        if not ordinary:
            assert y**5 > x**5 << L
            for _ in range(L//5):
                y = T(y)
                assert y > x
        else:
            assert y > x
            y = 3*y+1 if y & 1 else y//2
            assert y > x
    return i


if __name__ == "__main__":
    rng = Random(20261220)
    words = [w for m in range(1, 8) for w in product(range(3), repeat=m)]
    for m in (8, 12, 20, 32, 50):
        words += [tuple(rng.randrange(3) for _ in range(m)) for _ in range(10)]
    print("Words", len(words), "longest", max(map(len, words)))
    for raw in (False, True):
        answers = [run(w, raw) for w in words]
        print("ordinary" if raw else "shortcut", "state 0", answers.count(0),
              "state 1", answers.count(1), "outside promise", answers.count(None))
    print("All checks passed.")
