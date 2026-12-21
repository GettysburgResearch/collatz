"""Exact finite checks for MANTISSA.md. No sampling or statistical thresholds."""
from fractions import Fraction
from math import comb


def odd_step(x):
    y = 3*x + 1
    g = (y & -y).bit_length() - 1
    assert g >= 1
    return y >> g, g


def departure_count(x, k):
    word = 0
    for j in range(k):
        if x & 1:
            word |= 1 << j
            x = 3*x + 1
        x >>= 1
    return word.bit_count(), x, word


def visible(x, p, m):
    # The m digits starting just after the first p fractional mantissa bits.
    length = x.bit_length() - 1
    y = ((x << (p+m)) >> length) % (1 << m)
    digits = bin(x)[3:] + '0'*(p+m)
    assert y == int(digits[p:p+m], 2)
    return y


def phases():
    steps = 0
    for start in range(1, 512, 2):
        x, gap_sum = start, 0
        correction = Fraction(1)
        for i in range(23):
            y, g = odd_step(x)
            assert Fraction(x << gap_sum, start*3**i) == correction
            for p, m in ((0, 1), (1, 5), (3, 7), (0, 20)):
                w = visible(x, p, m)
                r = x.bit_length() - 1 - p - m
                if r >= 0:
                    assert x % (1 << (m+r)) == w*(1 << r) + x % (1 << r)
            correction *= Fraction(3*x+1, 3*x)
            x = y
            gap_sum += g
            steps += 1

    # Rational rotation on a progression, with either direction of motion.
    for q, p in ((1, 2), (2, 3), (5, 8), (12, 19)):
        ratio = Fraction(3**q, 2**p)
        intercept = Fraction(19, 13)
        twist = Fraction(17, 23)
        samples = [intercept*ratio**t + t*twist for t in range(20)]
        multiplier = 1
        for d, h in enumerate((2, 1, 3, 5), 1):
            samples = [b-a for a, b in zip(samples, samples[h:])]
            multiplier *= ratio**h - 1
            if d >= 2:
                for t, z in enumerate(samples):
                    assert z == intercept*ratio**t*multiplier
    return steps


def ternary():
    trials = 0
    for start in range(1, 257):
        x = start
        correction = Fraction(1)
        count = 0
        for i in range(20):
            assert Fraction(x << i, start*3**count) == correction
            unit = 1
            while unit * 3 <= x:
                unit *= 3
            assert unit <= x < unit*3
            for p, m in ((0, 1), (1, 3), (0, 8), (2, 4)):
                actual = x*3**(p+m)//unit % (3**m)
                tail = x % unit
                digits = []
                for _ in range(p+m):
                    digit, tail = divmod(tail*3, unit)
                    digits.append(digit)
                assert actual == sum(d*3**r for r, d in enumerate(reversed(digits[p:])))
            if x & 1:
                count += 1
                correction *= Fraction(3*x+1, 3*x)
                x = 3*x + 1
            x >>= 1
            trials += 1
    return trials


def dates():
    checks = 0
    for n in range(2, 8):
        size = 1 << n
        x = (1 << size) - 1
        block = []
        for i in range(size):
            assert x == (3**i << (size-i)) - 1
            if (3**i).bit_length() > n+1:
                assert visible(x, 0, n) == visible(3**i, 0, n)
            block.append(x)
            x, _ = odd_step(x)
        for digit in range(n):
            signs = [1-2*visible(x, digit, 1) for x in block]
            transform = [sum(s*(-1)**((i & mask).bit_count())
                             for i, s in enumerate(signs)) for mask in range(size)]
            changes = sum(signs[i] != signs[i ^ (1 << j)]
                          for i in range(size) for j in range(n))
            assert size*changes == sum(mask.bit_count()*z*z
                                       for mask, z in enumerate(transform))
            for kept in range(size):
                # Conditional sums on subcubes with given surviving bits.
                sums = [0]*size
                for i, s in enumerate(signs):
                    sums[i & kept] += s
                assert (sum(s*s for s in sums) << kept.bit_count()) == sum(
                    z*z for mask, z in enumerate(transform) if mask & ~kept == 0)
                checks += 1
    return checks


def walsh_formula():
    # Work at a primitive 2^m-th root of unity z via z^(2^(m-1)) = -1.
    trials = 0
    for m in range(1, 7):
        size = 1 << m
        half = size // 2
        for mask in range(size):
            for k in range(size):
                direct = [0]*half
                for y in range(size):
                    j = k*y % size
                    direct[j % half] += (-1)**((mask & y).bit_count() + j//half)
                factors = [1] + [0]*(half-1)
                for r in range(1, m+1):
                    shift = 1 << (m-r)
                    result = factors.copy()
                    sign = -1 if shift & mask else 1
                    for a, v in enumerate(factors):
                        j = (a+k*shift) % size
                        result[j % half] += sign*v*(-1)**(j//half)
                    factors = result
                assert factors == direct
                trials += 1
    return trials


def passes(w, m, rmax):
    for r in range(rmax+1):
        for t in range(1 << r):
            if 5*departure_count((w << r)+t, m+r)[0] >= 3*(m+r):
                return True
    return False


def completions():
    # Bound h_2(3/5)*1.01 < .981, and h_2(rho) < h_2(5/8) < 1/1.03.
    assert 5**5050 < 3**3030 * 2**6925
    assert 3**5 < 2**8 and 8**824 < 2**800 * 5**515 * 3**309
    count = 0
    for k in range(1, 15):
        words = set()
        for y in range(1 << k):
            q, dest, word = departure_count(y, k)
            q2, dest2, word2 = departure_count(y+(1 << k), k)
            assert (q2, dest2, word2) == (q, dest+3**q, word)
            words.add(word)
        assert len(words) == 1 << k
    # Use a larger suffix allowance on small cubes to exercise nonzero r.
    for m in range(1, 11):
        for rmax in range(4):
            actual = {w for w in range(1 << m) if passes(w, m, rmax)}
            bound = 0
            via_words = set()
            for k in range(m, m+rmax+1):
                bound += sum(comb(k, q) for q in range(k+1) if 5*q >= 3*k)
                for z in range(1 << k):
                    if 5*departure_count(z, k)[0] >= 3*k:
                        via_words.add(z >> (k-m))
            assert actual == via_words and len(actual) <= bound
            count += 1

    # The exact allowance of (7), including examples requiring a suffix.
    suffix_needed = 0
    for m in (100, 200, 300):
        r = m//100
        for d in range(1, 401):
            for w in ((1 << m)-d, (1 << m)//d % (1 << m)):
                if passes(w, m, r) and not passes(w, m, 0):
                    suffix_needed += 1
        assert passes((1 << m)-1, m, r)
        assert not passes(0, m, r)
    assert suffix_needed
    return count, suffix_needed


if __name__ == '__main__':
    print('Exact odd phase updates', phases())
    print('Shortcut ternary phase updates', ternary())
    print('Date erasure identities', dates())
    print('Walsh coefficients in cyclotomic rings', walsh_formula())
    print('Small cube tests and large cases needing a suffix', completions())
