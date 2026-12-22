"""Check the exact projection decoder of PROBES.md using only integers."""
from itertools import combinations, product
from random import Random


def run(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = (3*x+1 if x & 1 else x)//2
    return x, q


def slots(level):
    assert level >= 3
    yield from ((1, 1), (2, 2), (2, 3), (3, 4), (3, 5), (3, 6))
    for j in range(4, level+1):
        yield j, 1 << (j-1)
        yield j, (1 << (j-1))+1


def entry(z, q, j, v):
    return run((z + pow(3, q, 2 << j)*v) % (2 << j), j)[0] & 1


def signature(z, q, level):
    return tuple(entry(z, q, j, v) for j, v in slots(level))


small = {signature(z, q, 3): (z, q) for z in range(16) for q in range(4)}
assert len(small) == 64
five = {w[:4]+w[5:]: (z, q % 2) for w, (z, q) in small.items()}
assert len(five) == 32
assert all(five[w[:4]+w[5:]] == (z, q % 2) for w, (z, q) in small.items())
available = tuple(slots(3)) + ((3, 7),)
good = []
for group in combinations(available, 5):
    answers = {}
    if all(answers.setdefault(tuple(entry(z, q, *v) for v in group), z % 2) == z % 2
           for z in range(16) for q in range(4)):
        good.append(group)
assert good == [available[:4]+available[5:6]]


def decode(bits):
    z, q = small[tuple(bits[:6])]
    for j in range(4, len(bits)//2+1):
        for b, c in product(range(2), repeat=2):
            zz, qq = z+(b << j), q+(c << (j-2))
            v = 1 << (j-1)
            if tuple(entry(zz, qq, j, v+i) for i in range(2)) == tuple(bits[2*j-2:2*j]):
                z, q = zz, qq
                break
        else:
            raise AssertionError("missing lift")
    return z, q


def probes(x, t, n, level):
    a = x % (1 << t)
    assert n >= t + level
    out = []
    for j, v in slots(level):
        y = (a + (v << t)) << (n-t-j)
        assert y.bit_length() == n
        out.append(run(y, n)[0] & 1)
    return out


def check(x, t, n, level):
    bits = probes(x, t, n, level)
    z, q = decode(bits)
    state, count = run(x, t)
    assert (state-z-pow(3, q, 2 << level)*(x >> t)) % (2 << level) == 0
    assert q == count % (1 << (level-1))
    assert (small[tuple(bits[:6])][0] ^ (x >> t) ^ state) & 1 == 0


if __name__ == "__main__":
    print("base signatures for z=0..15, each with q=0..3, first probe low")
    print(" ".join("%02x" % sum(w << i for i, w in enumerate(signature(z, q, 3)))
                   for z in range(16) for q in range(4)))
    for level in range(3, 9):
        for z, q in product(range(2 << level), range(1 << (level-1))):
            assert decode(signature(z, q, level)) == (z, q)
        print(level, 1 << (2*level), "decoded pairs")
    for x, t in product(range(1, 2049), range(13)):
        check(x, t, 20, 5)
    rnd = Random(729)
    for _ in range(300):
        t = rnd.randrange(1, 1025)
        level = max(3, t.bit_length()+1)
        check(rnd.getrandbits(1200)+1, t, t+level+rnd.randrange(20), level)
    print("26624 small and 300 additional lifted trajectories passed")
