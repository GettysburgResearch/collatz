"""Exact tables and ordinary integer replays for Defect.md."""
from itertools import combinations, product
from random import Random


def alphabet(k):
    return {sum((1 << i) * 3 ** (3 - h) for h, i in enumerate(bits))
            for bits in combinations(range(k), 4)}


def step_table():
    terms = {x+y-2*z: (x, y, z) for x, y, z in product(sorted(alphabet(6)), repeat=3)}
    assert len(terms) == 514
    choices = {}
    for u, v in product(range(-81, 82), repeat=2):
        choices[u, v] = next(i for i in range(-2, 3)
                             if u + 64*i in terms and v - 81*i in terms)
    return terms, choices


def entrance():
    C = alphabet(8)
    caps = [(x, 2*z-x, z) for z in sorted(C) for x in sorted(C) if 2*z-x in C]
    pairs = {(z % 81, (x-z) % 81) for x, y, z in caps}
    assert len(pairs) == 156
    gaps = []
    for w in range(81):
        s = sorted({d for z, d in pairs if (z-w) % 81 < 8})
        assert s
        gaps += [b-a for a, b in zip(s, s[1:]+[s[0]+81])]
    assert max(gaps) == 27
    return caps


def at(x, n):
    q = 0
    for _ in range(n):
        q += x & 1
        x = (3*x+1)//2 if x & 1 else x//2
    return x, q


def check(t, m, extra=0):
    d = [abs(t) * 64**i // 81**i for i in range(m+1)][::-1]
    if t < 0:
        d = [-y for y in d]
    assert d[0] == 0
    for j in range(1, m, 2):
        u = 64*d[j]-81*d[j-1]
        v = 64*d[j+1]-81*d[j]
        d[j] += choices[u, v]
    cells = [terms[64*b-81*a] for a, b in zip(d, d[1:])]
    tails = [0]*3
    bits = 0
    for row in reversed(cells):
        bits += 6
        tails = [(64*r-c)*pow(81, -1, 1 << bits) % (1 << bits)
                 for r, c in zip(tails, row)]
    pad = (-(8+bits)) % 54 + 54*extra
    tails = [r << pad for r in tails]
    n = bits + pad + 8
    M = 1 << n
    inv = pow(81, -1, M)
    for cap in caps:
        x, y, z = [(256*r-c)*inv % M for r, c in zip(tails, cap)]
        if min(x, y, z) >= M//2:
            break
    else:
        raise AssertionError((t, m))
    assert x+y == 2*z
    (a, q), (b, r), (c, s) = [at(u, u.bit_length()) for u in (x, y, x+y)]
    assert (c, s) == at(z, n)
    assert q == r == s == 4*(m+1) and a+b-2*c == t
    return n


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    terms, choices = step_table()
    caps = entrance()
    rng = Random(664)
    tests = list(range(-128, 129))
    tests += [rng.randrange(-2**l, 2**l) for l in (16, 32, 64) for _ in range(4)]
    sizes = [check(t, 6*max(1, t.bit_length()), i % 2) for i, t in enumerate(tests)]
    print('Defect:', len(choices), 'local cases,', len(tests), 'triples through', max(sizes), 'bits')
