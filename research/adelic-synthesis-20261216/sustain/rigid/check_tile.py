"""Check the finite volume, center, ordinary and Fourier formulas in TILE.md."""
from cmath import exp, pi
from fractions import Fraction as F
from itertools import product


def character(q, s, xi):
    z = q * xi
    den = z.denominator
    width = den & -den
    binary = F(z.numerator * pow(den // width, -1, width) % width, width)
    return exp(2j * pi * float((s * q - binary) % 1))


def check_clock(clock):
    n = len(clock)
    times = [0]
    for a in clock:
        times.append(times[-1] + a)
    # All real coordinates are scaled by the common 3**n.
    scale, mod = 3**n, 2**times[-1]
    v = [2**t * 3**(n-i) for i, t in enumerate(times)]
    prefixes = [sum(v[1:i+1]) for i in range(n+1)]
    inv = pow(scale, -1, mod)
    f = [None] * mod
    for b in product(*(range(2**a) for a in clock)):
        y = sum(x * z for x, z in zip(b, v))
        r = y * inv % mod
        assert f[r] is None
        f[r] = y
    assert all(y is not None for y in f)
    cells = [[] for _ in f]
    for d in product(range(3), repeat=n):
        a = sum(x * z for x, z in zip(d, v[1:]))
        cells[a * inv % mod].append(a)
    for z, col in enumerate(cells):
        assert f[z] + len(col) * mod == scale + f[z-1]
        assert sorted(col) == [f[z] + i * mod for i in range(len(col))]
    assert sum(map(len, cells)) == scale
    center = prefixes[-1] * inv % mod
    assert sorted(cells[center]) == [prefixes[-2] + i * mod for i in range(3)]
    for i in range(1, n+1):
        m = 2**times[i]
        assert sum(len(col) for col in cells[center % m::m]) == 3**(n-i+1)
    # The extra bit of the signed representative fixes the final oddness.
    r = prefixes[-1] * pow(scale, -1, 2*mod) % (2*mod)
    for lift in (r - 4*mod, r - 2*mod, r, r + 2*mod):
        prev = None
        for i in range(1, n+1):
            left = prefixes[i-1] - lift * scale
            x = F(left, 3 * v[i])
            assert x.denominator == 1 and x.numerator % 2
            assert (x > 0) == (lift < 0)
            if prev is not None:
                assert 2**clock[i-1] * x == 3 * prev + 1
            prev = x
    for s, xi in [(F(1), F(0)), (F(7, 4), F(3, 4)),
                  (F(1, 7), F(-1, 8)), (F(0), F(3, 4))]:
        chi = lambda y: character(F(y, scale), s, xi)
        lhs = (1 - chi(v[-1])) * scale / mod
        rhs = 1 - chi(scale)
        for i, a in enumerate(clock):
            lhs *= sum(chi(j * v[i+1]) for j in range(3)) / 3
            rhs *= sum(chi(j * v[i]) for j in range(2**a)) / 2**a
        assert abs(lhs-rhs) < 1e-11
    return mod, scale


if __name__ == '__main__':
    clocks = [a for n in range(1, 5) for a in product((1, 2, 3), repeat=n)]
    clocks.extend([(1,)*7, (2, 1, 2, 1, 1, 3), (5, 1, 4, 2)])
    checks = [check_clock(c) for c in clocks]
    print('Checked', len(clocks), 'clocks,', sum(x for x, y in checks),
          'binary columns,', sum(y for x, y in checks), 'trit words.')
