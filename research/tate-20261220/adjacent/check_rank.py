"""Finite checks only. No assertion about whether the limiting gap vanishes."""
from itertools import product
from random import Random


def rank(rows, m, p):
    basis = {}
    for b in rows:
        row = [(b >> j) & 1 for j in range(m)]
        for j in range(m):
            x = row[j]
            if x == 0:
                continue
            if j in basis:
                row = [(y-x*z) % p for y, z in zip(row, basis[j])]
            else:
                basis[j] = [(y*pow(x, -1, p)) % p for y in row]
                break
    return len(basis)


def verify(rows, m):
    counts = [int(1 << i in rows) for i in range(m)]
    k = sum(counts)
    err = sum(t.bit_count() for t in rows if t.bit_count() >= 2)
    ranks = [rank(rows, m, p) for p in (2, 3)]
    assert all(k <= x <= k + err for x in ranks)
    losses = []
    for z in range(m):
        loss = [int(any((t >> i) & 1 and not (t >> ((i+z) % m)) & 1
                        for t in rows)) for i in range(m)]
        if z:
            assert all(x <= y for x, y in zip(counts, loss))
            assert k <= sum(loss) <= k + err
            losses.append(sum(loss))
        else:
            assert not any(loss)
    return k, err, *ranks, min(losses), max(losses)


def hit(x, target, deadline):
    for _ in range(deadline+1):
        if x == target:
            return True
        if x == 1:
            return False
        x = (3*x+1)//2 if x & 1 else x//2
    return False


def sample(n, r, m, q, target, rng):
    assert target in (1, 5)
    base = 1 << (2*n)
    rows = []
    for _ in range(q):
        while True:
            j = rng.randrange(base, 2*base)
            if rng.randrange(j) < base:
                break
        bits = []
        for i in range(m+1):
            h = j.bit_length()-1-2*n
            x = j >> (n+h)
            assert x.bit_length() == n+1 and h < n
            bits.append(hit(x, target, 5*n-h))
            j *= 3**r
        rows.append(sum((a != b) << i for i, (a, b) in enumerate(zip(bits, bits[1:]))))
    return rows


if __name__ == "__main__":
    for rows in product(range(16), repeat=3):
        verify(rows, 4)
    print("exhaustive 3 x 4:", 16**3)
    for target in (1, 5):
        rows = sample(1024, 2, 9, 160, target, Random(20261220))
        print(target, *verify(rows, 9))
