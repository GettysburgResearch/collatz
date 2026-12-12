"""Exact finite checks for the signed comparison. No third-party packages."""

from fractions import Fraction

DEPTH = 20
LIMIT = 1 << DEPTH
LAST_OCTAVE = 750


def negative_step(d):
    """Return the magnitude after a shortcut step from -d."""
    return (3 * d - 1) // 2 if d & 1 else d // 2


def negative_clocks():
    """First arrivals at -1 from all odd magnitudes below LIMIT."""
    for seed, period in [(5, 3), (17, 11)]:
        value = seed
        for _ in range(period):
            value = negative_step(value)
            assert value != 1
        assert value == seed
    # Index d//2 stores counts for d odd, or None for arrival at
    # one of the two verified cycles avoiding -1.
    clocks = [None] * (LIMIT // 2)
    clocks[0] = (0, 0)
    best = {}
    for d in range(3, LIMIT, 2):
        x, odd, even = d, 0, 0
        while x >= d and x not in (5, 17):
            m = 3 * x - 1
            v = (m & -m).bit_length() - 1
            x = m >> v
            odd += 1
            even += v - 1
            assert odd + even <= 2048
        if x in (5, 17):
            continue
        assert x < d and x & 1
        tail = clocks[x // 2]
        if tail is None:
            continue
        odd += tail[0]
        even += tail[1]
        clocks[d // 2] = (odd, even)
        assert odd <= 160
        assert 8 * d * 3**odd <= 9 * 2 ** (odd + even)
        if odd not in best or even < best[odd][0]:
            best[odd] = (even, d)
    return best


def reciprocal_bound():
    """Dyadic cumulative counts and the weighted sum in FINITE.md."""
    bounds = [0]
    weighted = 0
    for level in range(1, LAST_OCTAVE + 1):
        bound = 1 << (level - 1)
        if level <= DEPTH:
            bound = min(bound, 160)
        # remaining = number of length-(level-1) strings with >= j ones
        remaining, coefficient, power = 1 << (level - 1), 1, 1
        for j in range(1, level):
            power *= 3
            bucket = power.bit_length()
            if bucket >= level:
                break
            remaining -= coefficient
            bound = min(bound, j + remaining + bounds[bucket])
            coefficient = coefficient * (level - j) // j
        bounds.append(bound)
        if level > DEPTH:
            weighted += bound << (LAST_OCTAVE - level)
    assert 2 * weighted < 9 * (1 << LAST_OCTAVE)
    # The remaining infinite tail and exponential comparison use
    # exact inequalities, including H_2(3/5)<49/50.
    assert 5**50 < 2**49 * 3**30 * 2**20
    assert 3**30 < 2**49
    # Sum of l 2^-l for l>750 is 752/2^750. Round the
    # 2^(-l/50) tail up in consecutive blocks of 50.
    tail = Fraction(752, 2**750) + Fraction(200, 2**15)
    assert tail < Fraction(1, 100)
    assert (Fraction(9, 2) + tail) / (3 - Fraction(1, LIMIT)) < Fraction(31, 20)
    assert 2 * sum(Fraction(2, 3)**i / i for i in (1, 3, 5)) > Fraction(31, 20)
    print("odd reciprocal tail above 2^20 is below 4.51; signed constant < 6")


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def example(i, even, d):
    """Realize both minimal clocks with the specified native valuation."""
    r = 1
    while 2 ** (even + r) >= 3**r:
        r += 1
    assert 2 ** (even + r - 1) > 3 ** (r - 1)
    # x+1 = 2^i (1+2u), with 2^even (x+1) = d-1 modulo 3^r.
    modulus = 3**r
    u = ((d - 1) * pow(2 ** (i + even), -1, modulus) - 1) * pow(2, -1, modulus)
    x = (1 << i) * (1 + 2 * (u % modulus)) - 1
    w = (x + 1) * 2**even - d
    assert (w + 1) % modulus == 0
    z = 2**r * ((w + 1) // modulus) - 1
    assert 0 < z < x and x & 1 and z & 1
    a, b, parity = x, z, 0
    for _ in range(i):
        assert a & 1
        a = shortcut(a)
    assert a % 2 == 0
    for tick in range(i + even + r):
        if tick == r:
            assert b == w
        if tick == i + even + r - 1:
            assert b % 2 == 0
        parity += b % 2
        b = shortcut(b)
    assert a == b and parity == i + r
    return r


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable all certificate assertions.")
    best = negative_clocks()
    reciprocal_bound()
    print("date even signed extra visitor_odd visitor_total")
    for i in range(1, 118):
        even, d = best[i]
        # With one fewer even instruction a competing start would
        # already have occurred in the finite list.
        assert 6 * 2 ** (even - 1 + i) < LIMIT * 3**i
        r = example(i, even, d)
        if i in (1, 12, 41, 52, 53, 65, 82, 94, 106, 117):
            print(i, even, d, r, i + r, i + even + r)
    assert all(2 ** (even + i) > (1 << 16) * 3**i
               for i, (even, d) in best.items() if i >= 118)
    assert max(best) < 150
    print("exact paired clocks and physical examples checked for every date 1..117")


if __name__ == "__main__":
    main()
