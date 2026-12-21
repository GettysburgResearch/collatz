"""Replay finite switch postprocessing and the first-hit readout.

Three instruction rows from Tristan Stérin's table as used in ../descent/
https://tristan.st/computing_with_collatz/a5-constants.txt
Python 3.10+, standard library. Run without -O.
"""

from itertools import product

D = (0, 1, 3, 7, 10)
R = (481830689072578523, 186625194282217882, 183098079513016552)
G = ((0, 1, 2, 3, 4), (1, 2, 0, 3, 4), (1, 2, 3, 4, 0))


def step(x):
    return (3*x+1) >> 1 if x & 1 else x >> 1


def advance(x, t):
    odd = 0
    for _ in range(t):
        odd += x & 1
        x = step(x)
    return x, odd


def hit(x, limit):
    odd = 0
    for t in range(limit + 1):
        if x == 1:
            return t, t + odd
        odd += x & 1
        x = step(x)
    raise AssertionError("first-hit fixture timed out")


def normalize(d, delta):
    """Choose low bits of x to send (x,3**d*x+delta) to a unit tie."""
    family = [(0, 0), (d, delta)]
    length, low = 0, 0

    def force(index, residue, bits=1):
        nonlocal family, length, low
        a, c = family[index]
        modulus = 1 << bits
        digits = (residue-c) * pow(3**a, -1, modulus) % modulus
        result = []
        for power, const in family:
            z, odd = advance(3**power * digits + const, bits)
            result.append((power + odd, z))
        family = result
        low += digits << length
        length += bits
        assert length <= 20 * (d + abs(delta).bit_length() + 2)**2

    def gap():
        (a, c), (b, f) = family
        assert b >= a
        return b-a, f - 3**(b-a) * c

    while True:
        h, c = gap()
        if h == 0:
            assert c
            break
        if (h, c) == (1, 1):
            for parity in (0, 0, 1, 1):
                force(0, parity)
            assert gap() == (0, -1)
        else:
            force(0, int(c == 0 or c % 2 == 1))

    while True:
        h, c = gap()
        g = abs(c)
        assert h == 0 and g > 0
        if g == 1:
            break
        lower = int(c < 0)
        if g % 2 == 0:
            force(lower, 0)
        else:
            force(lower, 1 if g % 4 == 1 else 2, 2)
        assert abs(gap()[1]) < g

    for high in (1000, 1001):
        x = low + (high << length)
        y = 3**d * x + delta
        assert x > 0 and y > 0
        X, s = advance(x, length)
        Y, t = advance(y, length)
        assert s == d+t and abs(X-Y) == 1
        assert (X, Y) == tuple(3**a * high + b for a, b in family)
    return length


def check_normalization():
    cases = [(d, c) for d in range(11) for c in range(-128, 129)
             if d or c]
    cases += [(d, c) for d in (15, 33, 67) for c in (3**d, 1-3**d, 0, 1)]
    lengths = [normalize(*case) for case in cases]
    print(f"Consecutive normalization: {len(cases)} pairs, "
          f"maximum extension {max(lengths)} steps")


def check_first_hit():
    # Make the wider terminal displacement 1 be the accepting label.
    power = 3**34
    base = 1 << 59
    offsets = []
    for residue, perm in zip(R, G):
        targets = set()
        for i, displacement in enumerate(D):
            endpoint, odd = advance(residue + displacement, 59)
            assert odd == 34
            targets.add(endpoint - D[perm[i]])
        w, = targets
        offsets.append(base*w - power*residue)

    num = 3
    K = 59*num
    s = 34*num
    modulus = 3**s
    p = 524_288
    N = 512
    t = 2*K + 8
    # Fixed finite fixture for this orientation and these three instructions.
    # The test checks each v used. It does not enumerate the full 2**t block.
    A = 0x3f9f791ffb28fe53ddcbae4eb144402a9447e2 << t
    accepted = rejected = 0
    clocks, sizes = set(), set()
    programs = []
    for word in product(range(3), repeat=num):
        e = Ebase = 0
        for j, instruction in enumerate(word):
            e = G[instruction][e]
            Ebase = power * Ebase + offsets[instruction] * base**j
        if e not in (0, 1):
            continue
        E = Ebase + (1 << K)  # final displacement 1 on the YES record
        assert 0 <= E <= 16 * 3**K
        programs.append((e, E))
        v = A + (E * pow(2, -K-p, modulus) - A) % modulus
        assert v.bit_length() == N and A <= v < A + (1 << t)
        q, qu = hit(v, 9*N)
        clocks.add((q, qu))
        assert p >= 64*(K+N+q+qu+10)
        x, rem = divmod((v << (K+p)) - E, modulus)
        assert rem == 0
        n = x.bit_length()
        sizes.add(n)
        state, odds = advance(x, K)
        assert odds == s and state == (v << p) - (1-e)
        assert x >> K > 1 << (n//8 + 1)
        if e == 1:
            accepted += 1
            assert state >> p == v
            assert 8*(K+p+q) <= 9*n
            assert 8*(K+s+p+qu) <= 9*n
        else:
            rejected += 1
            # A long all-odd run follows exactly from state + 1 = 2**p * v.
            checkpoint = 3**p * v - 1
            assert state + 1 == v << p
            assert advance(state, 128) == ((3**128 * v << (p-128))-1, 128)
            for elapsed, deadline in ((K+p, 3*n//2), (K+s+2*p, 2*n)):
                assert (checkpoint >> max(0, deadline-elapsed)) > 1 << (n//8 + 1)
    assert accepted and rejected
    assert len(sizes) == len(clocks) == 1
    print(f"Three instructions: {accepted} YES, {rejected} NO, n={sizes.pop()}, "
          f"common selected v clocks={clocks.pop()}")
    simultaneous(programs, K, s)


def simultaneous(programs, K, s):
    """Section 7 with an odd ascent and the two deadlines on the same seed."""
    r = 2*K
    t = 2*(K+r) + 8
    p = 1 << 21
    N = 1280
    A = 0x33278bea79b11cd2563da72a0001b1d777f4b6f907cc7b2fc5fcf << t
    modulus = 3**(s+r)
    power = 3**p
    dstar = modulus.bit_length()
    sizes, clocks = set(), set()
    for e, E in programs:
        residue = (E-3**s)*pow(2, -K-p, modulus) % modulus
        v = A + (residue - A) % modulus
        q, qu = hit(v, 9*N)
        clocks.add((q, qu))
        assert v.bit_length() == N and A <= v < A + (1 << t)
        assert p >= 64*(K+r+N+q+qu+10)
        Y, remainder = divmod((v << (K+p)) - E, 3**s)
        assert remainder == 0
        top, remainder = divmod(Y+1, 3**r)
        assert remainder == 0
        x = (top << r)-1
        n = x.bit_length()
        sizes.add(n)
        value, odd = x, 0
        for i in range(r+K):
            odd += value & 1
            value = step(value)
            assert value > x
            if i+1 == r:
                assert value == Y
        assert odd == r+s
        # The n-bit checkpoint is slightly beyond the constant tail here.
        # Bound its odd count from the length of the unforced interval.
        rest = n - (r + K + p)
        assert rest >= 0
        if e:
            assert (2 * (odd + rest) + 1)**4 <= n**3
        else:
            assert (2 * (n - odd - p) + 1)**4 <= n**3
        assert value == (v << p) - (1-e)
        if e:
            for i in range(r+K+1, dstar+1):
                assert value % 2 == 0
                value >>= 1
                assert (value < x) == (i == dstar)
            assert dstar + odd < 1 << 15
            assert (dstar + odd)**4 <= n**3
            for clock in (r+K+p+q, r+K+p+odd+qu):
                assert 0 < clock-n and (clock-n)**4 <= n**3
        else:
            checkpoint = power*v - 1
            assert value+1 == v << p
            assert advance(value, 64) == ((3**64 * v << (p-64))-1, 64)
            # Check no earlier descent and no earlier first hit through
            # factors 1.45 / 2.45 and 2.45 / 3.45 respectively.
            for date, factor in ((r+K+p, 29), (r+K+odd+2*p, 49)):
                assert (checkpoint >> (factor*n//20-date)) > x
                assert (checkpoint >> ((factor+20)*n//20-date)) > 1
    assert len(sizes) == len(clocks) == 1
    print(f"Simultaneous: n={sizes.pop()}, common selected v clocks={clocks.pop()}, "
          f"YES descent={dstar} shortcuts or {dstar+r+s} ordinary steps")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check_normalization()
    check_first_hit()
