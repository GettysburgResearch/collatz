"""Exact toy checks for TILT.md. Run python3 -B tilt_check.py.

The finite parameters exercise the sampler identities, not the asymptotic bounds.
"""
from collections import Counter
from fractions import Fraction
from itertools import product


def residue(x, m):
    return (x.numerator * pow(x.denominator, -1, 1 << m)) % (1 << m)


def slope(a):
    return Fraction(3)**a


def orbit(x, m):
    x = Fraction(x)
    y = [x]
    bits = []
    for _ in range(m):
        e = residue(x, 1)
        bits.append(e)
        x = (3**e*x+e)/2
        y.append(x)
    return tuple(bits), y


def parity_inverse(p):
    q = 0
    x = Fraction(0)
    for i, e in enumerate(p):
        q += e
        x -= e*(1 << i)*slope(-q)
    return x


def check_lift(p, starts):
    b, a = starts[0]
    m = len(p)
    ideal = (parity_inverse(p)-b)*slope(-a)
    word = residue(ideal, m)
    assert orbit(b+slope(a)*ideal, m)[1][-1] == 0
    assert orbit(b+slope(a)*word, m)[0] == p
    for j in range(m+1):
        shorter = (parity_inverse(p[:j])-b)*slope(-a)
        assert residue(shorter, j) == word % (1 << j)
    for c, r in starts:
        x = c+slope(r)*ideal
        xhat = residue(x, m)
        parities, states = orbit(x, m)
        q = h = 0
        for j in range(m+1):
            base = (3**q*xhat) >> j
            y = base+h
            assert states[j] == y+3**q*(x-xhat)/(1 << j)
            if j == m:
                break
            e = y % 2
            assert e == parities[j]
            q += e
            h = (3**e*y+e)//2 - ((3**q*xhat) >> (j+1))
        assert orbit(c+slope(r)*word, m)[0] == parities
    return word


def verify(t, L, M, sigma, starts):
    # Gamma is the inverse of this integer.
    G = 1 << (1+(t+2)//2)
    parities = list(product([0, 1], repeat=L))

    def sign(x):
        return 2*orbit(x, t+1)[0][-1]-1

    def shifted(p, r, j):
        x = residue(parity_inverse(p[r-t:r+1]), t+1)
        return sign(x+j)

    counts = Counter()
    for p in parities:
        # Count all coin failures and the unused early dates in one term.
        counts[p] += ((G-1)*L+t)*M
        for r in range(t, L):
            for j in range(M):
                q = list(p)
                if shifted(q, r, j) != sigma:
                    q[r] ^= 1
                assert shifted(q, r, j) == sigma
                counts[tuple(q)] += 1

    seen = set()
    for p in parities:
        word = check_lift(p, starts)
        seen.add(word)
        b, a = starts[0]
        states = orbit(b+slope(a)*word, L)[1]
        total = sum(sign(states[r-t]+j) for r in range(t, L) for j in range(M))
        assert counts[p] == G*L*M+sigma*total
    assert len(seen) == 1 << L and sum(counts.values()) == (1 << L)*G*L*M
    print("Window, block, shifts, direction", t, L, M, sigma,
          "checked parity words", len(seen))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so that all checks are active.")
    pair = [(Fraction(11, 9), -2), (Fraction(-13, 27), 14)]
    for direction in (-1, 1):
        verify(3, 7, 2, direction, pair)
        verify(4, 8, 4, direction, pair[::-1])
