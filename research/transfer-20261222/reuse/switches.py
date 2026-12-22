"""Check finite parts of SWITCH.md. No large-width Collatz switch assumed here."""
from itertools import permutations
from random import Random


def pair(d, c):
    """Run the two-record rules to a tie of absolute displacement 1."""
    steps = 0
    while d or abs(c) != 1:
        if d and (c == 0 or (d, c) == (1, 1)):
            x = int(c == 0)
        elif c % 2 == 0:
            x = 0
        else:
            if d == 0 and c < 0:
                c = -c
            x = 1
        y = (x+c) % 2
        D = d+y-x
        if D < 0:
            assert d == 0 and x == 1 and y == 0
            d, c = 1, (1-3*c)//2
        else:
            w = 3**y*c+y-3**D*x
            assert w % 2 == 0
            d, c = D, w//2
        assert (d, c) != (0, 0)
        steps += 1
    return steps


def run(p, word):
    for a, b in word:
        if p == a:
            p = b
        elif p == b:
            p = a
    return p


A, B = (0, 1), (1, 2)


def local_word(w, H, N):
    seen = {}
    for j, v in enumerate(w):
        cell = (v % N)*H//N
        if cell not in seen:
            seen[cell] = j
            continue
        i = seen[cell]
        u, v = w[i] % N, v % N
        larger_first = int(u >= v)
        return i, j, larger_first
    raise AssertionError("pigeonhole")


def test(w, H, N):
    i, j, order = local_word(w, H, N)
    assert i < j
    P = [[A, B] if x == order else [B, A] for x in range(2)]
    correction = P[0][::-1]
    actions = [tuple(run(i, p+correction) for i in range(3)) for p in P]
    assert actions[0] == (0, 1, 2)
    assert actions[1] in {(1, 2, 0), (2, 0, 1)}
    v = [w[i] if x == order else w[j] for x in range(2)]
    assert (v[1]-v[0]) % N * H <= N


if __name__ == "__main__":
    rng = Random(20261222)
    H = 128
    for e in range(1, 2001):
        N = 1 << e
        test([rng.getrandbits(e+4)-N for _ in range(H+1)], H, N)
    for i, j, a, b in permutations(range(4)):
        # Chronological application of (i a b) and then (i a j).
        for p in range(4):
            assert run(p, [(i, a), (i, b), (i, a), (i, j)]) == run(p, [(i, j), (a, b)])
    m = max(pair(d, c) for d in range(13) for c in range(-512, 513) if d or c)
    print("2000 sets of coefficients, 24 double transpositions, 13324 record pairs, max steps", m)
