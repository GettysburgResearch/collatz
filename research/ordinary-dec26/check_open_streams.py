"""Finite arithmetic checks for OpenStreams.md (run without -O)."""

from fractions import Fraction as Q
from itertools import product
from math import prod
from random import Random


def residue(x, mod):
    return x.numerator * pow(x.denominator, -1, mod) % mod


def order2(n):
    return (n & -n).bit_length() - 1


def cell(bits):
    # Return the inverse affine operation a + z*y.
    a, z = Q(0), Q(1)
    for s in bits:
        e = int(s)
        a -= z * Q(e, 3**e)
        z *= Q(2, 3**e)
    return a, z


def step(a, b, c):
    return (110 >> (4*a + 2*b + c)) & 1


def simulate_launch(seed, cells, t, rng):
    width = len(seed)
    seq = [0, 0] + list(seed)
    for i in range(t * width):
        seq.append(step(*seq[i:i+3]))
    departures = ''.join(cells[b] for b in seq[2:])
    # Invert the required finite parity word. Unknown high lift is arbitrary.
    a, q = 0, 1
    for i, c in enumerate(departures):
        if c == '1':
            a = 3*a + (1 << i)
            q *= 3
    modulus = 1 << len(departures)
    launch = -a*pow(q, -1, modulus) % modulus + rng.randrange(1, 50)*modulus
    y = launch
    for pos in range(0, len(departures), 256):
        block = departures[pos:pos+256]
        high, low = divmod(y, 1 << len(block))
        odds = 0
        for c in block:
            assert low & 1 == int(c)
            odds += low & 1
            low = (3*low+1)//2 if low & 1 else low//2
        y = low + high * 3**odds
    return launch


def interpolate(data, copies, t, H):
    # Keep the dyadic divisions exact until after summation.
    recover = []
    for h in range(t+1):
        observations = data[copies][:h+1]
        val = sum(x / prod(u - v for v, _ in observations if v != u)
                  for u, x in observations)
        prec = 1 << (4*H + 4)
        scaled = residue(val * 3**H, prec)
        assert scaled <= H * 6**H
        recover.append(Q(scaled, 3**H))
    return recover


def unpack(V, L, z, size, K):
    if max(z) < 1:
        V = z[1]*V/L
        Z, p = tuple(1/x for x in z), 3
    elif min(z) > 1:
        Z, p = z, 2
    else:
        return None
    den = p**(size*K)
    v0 = residue(V, den)
    J = Q(1)
    c = []
    err = 0
    for _ in range(size):
        value = v0 // J - err
        bit = value % p
        assert bit in (0, 1)
        c.append(bit)
        new = (value - bit) / Z[bit]
        assert new.denominator == 1
        J *= Z[bit]
        err = v0 // J - int(new)
        assert 0 <= err <= 1/(min(Z)-1)
    return c if p == 2 else c[::-1]


def test(seed, cells, rng):
    t = (len(seed)-1)//2
    S = 4*t + 3
    init = list(seed) + [0]*(S-len(seed))
    K = max(map(len, cells))
    H = 2*K*S*(t+1)
    (a0, z0), (a1, z1) = map(cell, cells)
    a = a0/(1-z0)
    d = a1 + z1*a - a
    assert d and d.denominator % 2
    z = (z0, z1)
    data = {}
    for copies in (1, 2):
        m = 4*H + order2(d.numerator) + 4
        m += (copies*S + m + 1) % 2
        data[copies] = []
        for i in range(t+1):
            length = m + 2*i
            source = init*copies + [0]*length
            assert len(source) % 2 == 1
            X = simulate_launch(source, cells, t, rng)
            data[copies].append((z0**length, (X-a)/d))
    C, E = [interpolate(data, copies, t, H)
            for copies in (1, 2)]
    P = Q(1)
    row = init
    for h in range(t+1):
        D = C[h]/P
        next_P = E[h]/C[h] - P
        L = next_P/P
        P = next_P
        # Independent oracle for the mathematical checks, after decoding.
        q, r = Q(0), Q(1)
        for bit in row:
            q += bit*r
            r *= z[bit]
        assert (D, L) == (q, r)
        decoded = unpack(D, L, z, S, K)
        if decoded is not None:
            assert decoded == row
        u = [0, 0] + row
        row = [step(*u[i:i+3]) for i in range(S)]
    return t+1, decoded is not None


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Assertions required')
    rng = Random(7618)
    samples = [s for t in (1, 2) for s in product(range(2), repeat=2*t+1)
               if any(s)]
    samples += [(1,) + tuple(rng.randrange(2) for _ in range(2*t))
                for t in (3,) for _ in range(2)]
    for cells in [('0', '10'), ('11', '0111'), ('0', '1')]:
        rows = decoded_rows = 0
        for s in samples:
            n, ok = test(s, cells, rng)
            rows += n
            decoded_rows += n*ok
        print(cells, len(samples), 'cones', rows*2, 'launches',
              rows, 'affine maps', decoded_rows, 'decoded rows')
