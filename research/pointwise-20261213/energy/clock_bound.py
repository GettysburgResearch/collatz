"""Certify partial quotient bounds for log2(3) via integer interval arithmetic.

Use Python 3.10+ and gmpy2 2.3.x, python-flint 0.9.x. No floats enter a bound.
"""
import gmpy2 as g


def enclosure(bits):
    """Enclose log2(3) between consecutive dyadics using Arb."""
    from flint import arb, ctx, fmpz
    ctx.prec = bits + 256
    x = (arb(3).log() / arb(2).log()) * (fmpz(1) << bits)
    a = x.floor().unique_fmpz()
    assert a is not None
    lo = g.mpz(int(a))
    print("Logarithm bracket at", bits, "bits", flush=True)
    return lo, lo + 1, g.mpz(1) << bits


# Return four entries of a matrix (a b; c d) and two statistics.
# The matrix is the product of [[q,1],[1,0]] for the quotients q.
def block(x, y, stop):
    width = x.bit_length() - stop
    if width <= 768:
        a, b, c, d, size, largest = g.mpz(1), g.mpz(0), g.mpz(0), g.mpz(1), 0, 0
        while y.bit_length() > stop:
            q, r = divmod(x, y)
            q = int(q)
            assert q >= 1
            a, b, c, d = a*q + b, a, c*q + d, c
            size += 1
            largest = max(largest, q)
            x, y = y, r
        return a, b, c, d, size, largest

    # Guess an initial block from leading bits, then check its entire
    # quotient list by applying the inverse matrix to the full inputs.
    mid = stop + width // 2
    shift = max(0, mid - (width - width // 2) - 128)
    a, b, c, d, m, top = block(x >> shift, y >> shift, mid - shift)
    u, v = d*x - b*y, a*y - c*x
    if m % 2:
        u, v = -u, -v
    assert u > v > 0 and m > 0 and u.bit_length() < x.bit_length()
    e, f, h, j, n, high = block(u, v, stop)
    return a*e + b*h, a*f + b*j, c*e + d*h, c*f + d*j, m+n, max(top, high)


def global_test(bits):
    """Cover every denominator through 2**bits."""
    n = 2*bits + 512
    lo, hi, den = enclosure(n)
    a, b, c, d, m, top = block(lo, den, bits + 384)
    assert a*d - b*c == (-1)**m
    for x in lo, hi:
        u, v = d*x - b*den, a*den - c*x
        if m % 2:
            u, v = -u, -v
        assert u > v > 0
    assert c > 1 << bits
    print(f"{m} common quotients, max {top}, final denominator has {c.bit_length()} bits")
    return top


if __name__ == "__main__":
    import sys
    if not __debug__:
        raise SystemExit("Run without -O")
    for level in ((65536,) if sys.argv[1:] == ["--short"] else (65536, 50000000)):
        assert global_test(level) + 2 <= (1 << (16 if level == 65536 else 32))
