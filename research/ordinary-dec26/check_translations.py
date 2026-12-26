"""Finite checks for Translations §§2 and 4, using only integers."""


def word(x, n):
    q, d, m = 0, 0, 1
    for _ in range(n):
        e = x % 2
        q += e
        d = 3**e * d + e * m
        m *= 2
        x = (3**e * x + e) // 2
    return x, q, d


def cylinders(n, a, ell):
    starts = [word(x, n) for x in range(1 << n)]
    labels = {(q, d) for _, q, d in starts}
    assert len(labels) == (1 << n)
    h = ell * 3**a
    matched = meetings = 0
    for x, (y, q, d) in enumerate(starts):
        yes = (q, d + h) in labels
        matched += yes
        if q > a:
            continue
        z = x - ell * 3**(a-q)
        y2, q2, _ = word(z, n)
        same = (q2, y2) == (q, y)
        assert same == yes
        meetings += same
    assert meetings <= matched
    return len(starts)


def negative_grid(n, h):
    q = 3**h
    inv = pow(2**n, -1, q*q)
    outputs = set()
    for ell in range(q*q):
        t = ell * inv % (q*q)
        j = -t % q
        outputs.add((j, ((t+j)//q) % q))
    assert len(outputs) == q*q
    return len(outputs)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Please run with assertions enabled')
    count = sum(cylinders(n, a, ell)
                for n in range(1, 11) for a in range(n+1)
                for ell in (-5, -1, 1, 2))
    grids = sum(negative_grid(n, h) for h in range(1, 6)
                for n in (3*h, 7*h+1, 11*h+2))
    print(count, 'cylinder tests and', grids, 'negative grid points checked')
