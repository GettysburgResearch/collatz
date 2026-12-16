"""Checks of the even-departure polynomial and TRANSPOSE.md (10)."""


def lower_bound():
    m, depth, budget = 3**5, 38, 95
    entries = [int(x % 3 != 0) for x in range(m)]
    table = [entries] * (budget + 1)
    # A nonlegal term is replaced by zero, the nonunit row.
    pred = [((2*z-1)//3) % m if z % 3 == 2 else 0 for z in range(3*m)]
    double = [(2*z) % (3*m) for z in range(3*m)]
    for _ in range(depth):
        w = [0] * (3*m)
        for b, row in enumerate(table):
            w = [row[x] + w[j] for x, j in zip(pred, double)]
            table[b] = [min(a, b0, c) for a, b0, c in
                        zip(w[:m], w[m:2*m], w[2*m:])]
            assert not any(table[b][::3])
    bound = min(x for i, x in enumerate(table[-1]) if i % 3)
    assert bound == 289409237731525
    assert bound**200 > 2**(101*budget)
    print("depth", depth, "budget", budget, "unit lower bound", bound)


def inverse_zero(z):
    y, r = 2*z+1, 0
    while True:
        yield (y << r)-1, r
        if y % 3:
            return
        y //= 3
        r += 1


def excess(z, r, k):
    if not r:
        return int(not k)
    total = 0
    for i in range(k+1):
        y, rem = divmod((z << (i+1))-1, 3)
        if not rem:
            total += excess(y, r-1, k-i)
    return total


def check_histories():
    count = 0
    for z in range(1, 257):
        words = [(z, 0)]
        for n in range(1, 8):
            words = [(x, r+c) for y, c in words for x, r in inverse_zero(y)]
            assert len({x for x, _ in words}) == len(words)
            counts = {}
            for x, r in words:
                counts[r] = counts.get(r, 0) + 1
                ones, zeros, y = 0, 0, x
                while zeros < n:
                    if y & 1:
                        y = (3*y+1)//2
                        ones += 1
                    else:
                        y //= 2
                        zeros += 1
                assert y == z and ones == r
                assert 3**r <= z << (n+r)
            count += len(words)
            assert set(counts) == set(range(max(counts)+1))
            assert counts[0] == 1
            for r in range(1, max(counts)+3):
                assert counts.get(r, 0) == sum(excess(2*z, r, k) for k in range(n))
    print("checked", count, "preimages over 256 targets through 7 zeros")


if __name__ == "__main__":
    lower_bound()
    check_histories()
