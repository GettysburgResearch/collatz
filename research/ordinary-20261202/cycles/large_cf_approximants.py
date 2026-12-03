"""Find bounded-denominator candidates using python-flint and Woods's HGCD.

Include the audit/ directory of jamescwoods/effective-diophantine-constants,
commit 8f245373ce2844e07093c05d4575e7faf99ef2eb, on PYTHONPATH.
The optional direct invocation cross-checks the candidates against Fraction.
"""
from flint import fmpz
from myhgcd import hgcd


def bounded_approximants(residue, modulus, limit):
    """Return (numerator, denominator) pairs including a best approximation."""
    r, D, cap = map(fmpz, (residue, modulus, limit))
    if not (0 <= r < D and 1 <= cap):
        raise ValueError("requires 0 <= residue < modulus and positive cap")
    if r == 0:
        return [(fmpz(0), fmpz(1))]
    if D <= cap:
        g = r.gcd(D)
        return [(r//g, D//g)]
    # D = P*a + Pprev*b, with a >= 2**s whenever a partial
    # descent takes place. This first convergent has P <= cap.
    s = int((D // cap).bit_length())
    M, _, _, a, b = hgcd(D, r, s)
    P, Pprev, Q, Qprev = M
    assert P <= cap
    while b:
        k, e = divmod(a, b)
        Pnext = k*P+Pprev
        if Pnext > cap:
            j = (cap-Pprev)//P
            return [(Q,P), (j*Q+Qprev, j*P+Pprev)]
        P,Pprev = Pnext,P
        Q,Qprev = k*Q+Qprev,Q
        a,b=b,e
    return [(Q,P)]


if __name__ == "__main__":
    from fractions import Fraction
    from random import Random

    random = Random(99442)
    for _ in range(100):
        bits = random.choice([64, 1024, 4096, 8192])
        modulus = 1 << bits
        residue = random.randrange(modulus)
        limit = random.randrange(1, modulus)
        if random.randrange(2):
            limit = 1 << random.randrange(1, bits)
        expected = Fraction(residue, modulus).limit_denominator(limit)
        result = bounded_approximants(residue, modulus, limit)
        assert all(1 <= denominator <= limit for _, denominator in result)
        assert (expected.numerator, expected.denominator) in result
    print("100 exact bounded-denominator cross-checks through 8192 bits")
