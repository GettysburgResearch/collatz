"""Exact multiplicative overlap and dyadic restriction checks. Python 3.10+."""


def primitive_characters(level):
    q = 1 << level
    N = q // 4
    logs = {}
    for j in range(N):
        v = pow(3, j, q)
        logs[v] = j, 0
        logs[-v % q] = j, 1
    assert len(logs) == q//2
    # Record exponents of exp(2 pi i / N), including the sign at -1.
    return [(d, tuple((a*d+b*(N//2)*s) % N for a, b in
                      (logs[x] for x in range(1, q, 2))))
            for d in range(1, N, 2) for s in range(2)]


def squared_numerator(u, v, shift, N):
    # Cross-correlation sum as polynomial in the primitive Nth root,
    # reduced by z^(N/2) = -1. Multiply by its conjugate exactly.
    half = N//2
    counts = [0]*half
    for j, a in enumerate(u):
        k = (v[(j+shift//2) % len(v)]-a) % N
        counts[k % half] += 1 if k < half else -1
    nonzero = [(i, a) for i, a in enumerate(counts) if a]
    norm = [0]*half
    for i, a in nonzero:
        for j, b in nonzero:
            norm[(i-j) % half] += a*b if i >= j else -a*b
    assert not any(norm[1:])
    return norm[0]


def overlaps(l):
    q = 1 << l
    N = q//4
    chars = primitive_characters(l)
    total = nz = 0
    for i in range(2, l-1):
        step = 1 << (i-1)
        m = l-i+1
        for a, u in chars:
            power = 0
            for b, v in chars:
                mag = squared_numerator(u, v, step, N)
                total += 1
                power += mag
                if mag:
                    nz += 1
                    assert mag << (m-2) == (q//2)**2
                    if m >= 4:
                        assert (a-b) % (2*step) == step
                    # Direct primitivity test on the ratio.
                    delta = tuple((x-y) % N for x, y in zip(u, v))
                    assert all(delta[j] == delta[j % (1 << (m-1))]
                               for j in range(len(delta)))
                    assert delta[0] != delta[1 << (m-2)]
            assert power == (q//2)**2
    print('level', l, 'overlaps', total, 'nonzero', nz)


def residues(l):
    N = 1 << (l-2)
    least = None
    for d in range(1, N, 2):
        p = 1
        for i in range(2, l-2):
            a = (d+(1 << (i-1))) % (1 << i)
            p *= min(a, (1 << i)-a)
        least = p if least is None else min(least, p)
    assert least >= 1 << ((l-6)*(l-5)//2)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    for l in range(6, 9):
        overlaps(l)
    for l in range(6, 20):
        residues(l)
    print('residue product verified through 19')
