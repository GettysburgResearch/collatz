"""Finite checks of the synchronized affine construction in Boundary §3."""

def meeting_words(k, t):
    """Return chronological bit lists for starts x and 3**k*x+t."""
    vx, uy = [], []
    while k:
        if not t:
            vx.append(1)
            uy.append(1)
            t = (1 - 3**k) // 2
        elif not (t & 1):
            vx.append(0)
            uy.append(0)
            t //= 2
        else:
            vx.append(1)
            uy.append(0)
            k -= 1
            t = (t - 3**k) // 2

    a, b = (vx, uy) if t >= 0 else (uy, vx)
    t = abs(t)
    while t:
        if not (t & 1):
            a.append(0)
            b.append(0)
            t //= 2
            continue
        a.append(0)
        b.append(1)
        d = (3 * t + 1) // 2
        while not (d & 1):
            a.append(0)
            b.append(0)
            d //= 2
        a.append(1)
        b.append(0)
        t = (d - 1) // 2
    return vx, uy


def affine(word):
    p, d, n = 1, 0, 1
    for bit in word:
        p, d, n = 3**bit * p, 3**bit * d + bit * n, n * 2
    return p, d, n


def evaluate(x, word):
    assert x > 0
    for bit in word:
        assert x % 2 == bit
        x = (3**bit * x + bit) // 2
    return x


def check(k, t):
    vx, uy = meeting_words(k, t)
    p, d, n = affine(vx)
    q, c, m = affine(uy)
    assert n == m and (p, d) == (3**k * q, q * t + c)
    assert (vx == uy) == (k == t == 0)
    x = (-d * pow(p, -1, n)) % n
    x += (1 + abs(t) // n) * n
    assert evaluate(x, vx) == evaluate(3**k * x + t, uy)
    return len(vx)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Please run with assertions enabled')
    lengths = [check(k, t) for k in range(17) for t in range(-1024, 1025)]
    print(len(lengths), 'affine pairs checked. Longest word:', max(lengths))
