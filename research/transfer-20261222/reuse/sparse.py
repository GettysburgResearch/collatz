"""Check finite identities and an example readout from SPARSE.md."""
from itertools import product
from random import Random


def bit(x, i):
    return (x >> i) & 1


def changes(x):
    return [i for i in range(1, x.bit_length()+1) if bit(x, i) != bit(x, i-1)]


def unroll(x, N):
    y = x & ((1 << (8*N))-1)
    high = (x >> (8*N)) & ((1 << (8*N))-1)
    a, q = y, 0
    ys, qs = [], []
    for t in range(8*N):
        mask = (1 << (8*N))-1
        row = (x >> (8*N-t)) & mask
        fixed = a >> (8*N-t)
        tail = ((x - a) >> (8*N-t))
        assert (x-a) % (1 << (8*N-t)) == 0
        assert (tail-3**q*high) & mask == 0
        assert row == (fixed+3**q*high) & mask
        ys.append(row)
        qs.append(q)
        if x & 1:
            q += 1
            x = (3*x+1)//2
            a = (3*a+1)//2
        else:
            x //= 2
            a //= 2
    return ys, qs


def readout(x, N):
    assert N & (N-1) == 0 and x.bit_length() == 17*N+1
    sampler = (x >> (16*N)) % (1 << N)
    width = (8*N).bit_length()-1
    rows, _ = unroll(x, N)
    out = 0
    for _ in range(N//(5*width+5)):
        data = []
        for _ in range(5):
            data.append(sampler % (8*N))
            sampler >>= width
        pattern = sampler & 15
        on = bit(sampler, 4)
        sampler >>= 5
        out ^= on * all(bit(rows[data[0]], j) == bit(pattern, k)
                        for k, j in enumerate(data[1:]))
    return out


def isolate(words, width):
    active = list(range(16))
    for _ in range(4):
        if len(active) == 1:
            break
        a, b = active[:2]
        j = next(j for j in range(width) if bit(words[a] ^ words[b], j))
        both = [[i for i in active if bit(words[i], j) == side] for side in [0, 1]]
        active = min(both, key=len)
    assert len(active) == 1


if __name__ == "__main__":
    for x, y in product(range(128), repeat=2):
        for j in changes(abs(x-y)):
            assert bit(x ^ y, j) or bit(x ^ y, j-1)
    print("Borrow implication checked for all 16384 pairs")
    rng = Random(20261222)
    for N in [1, 2, 4, 8, 16]:
        X = (1 << (17*N)) + rng.getrandbits(17*N)
        shifts = [rng.randrange(1, 1 << N) << ((8+i)*N) for i in range(4)]
        states = []
        for assignment in product((0, 1), repeat=4):
            x = X
            for j, b in enumerate(assignment):
                x ^= shifts[j]*b
            rows, qs = unroll(x, N)
            states.append(rows)
        for t in range(8*N):
            words = [ys[t] for ys in states]
            isolate(words, 8*N)
        print(f"N={N}: {8*N} sixteen-point projections distinguishable")
    N = 256
    samples = [readout((1 << (17*N))+rng.getrandbits(17*N), N) for _ in range(8)]
    print("Eight sample readouts:", samples)
