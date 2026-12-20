"""Exact finite tests for RENEW, ONEWAY and HORIZON. No asymptotic checks."""
from collections import Counter
from fractions import Fraction
from math import comb


def trajectory(x, n):
    q = 0
    word = 0
    for i in range(n):
        e = x & 1
        q += e
        word += e << i
        x = ((3 if e else 1)*x + e) // 2
    return x, q, word


def additive(word, length):
    d = 0
    for i in range(length):
        if (word >> i) & 1:
            d = 3*d + (1 << i)
    return d


def renewal_replay(p):
    counts = Counter()
    joint = {d: Counter() for d in [p//2, p-1]}
    full = 1 << p
    seen = set()
    for v in range(full):
        y, q, w = trajectory(v, p)
        seen.add(w)
        d = additive(w, p)
        assert full*y == 3**q*v + d
        assert (-d*pow(3**q, -1, full)) % full == v
        assert y % (3**q) == (d*pow(full, -1, 3**q)) % (3**q)
        s = p//2
        r = p-s
        w1 = w >> r
        assert d == (3**w1.bit_count() * additive(w, r)
                     + (1 << r)*additive(w1, s))
        counts[q] += 1
        if v >= full//2:
            for length in joint:
                mask = (1 << length)-1
                assert trajectory(y, length)[2] == trajectory(y & mask, length)[2]
                joint[length][(q, y & mask)] += 1
    assert len(seen) == full
    assert all(counts[q] == comb(p, q) for q in range(p+1))
    for length, freq in joint.items():
        # 1 - overlap mass with Binomial times independent uniform word.
        overlap = sum(min(c << (length+1), counts[q]) for (q, _), c in freq.items())
        distance = 1 - Fraction(overlap, 1 << (p+length))
        assert 0 <= distance <= 1
        print(f"p={p} d={length} leading slice joint TV={distance}")


def translate_replay(h):
    m = 2 << h
    signal = [1 - 2*(trajectory(v, h)[0] & 1) for v in range(m)]
    corr = [sum(signal[x]*signal[(x+t) % m] for x in range(m)) for t in range(m)]
    # ONEWAY (3) on a full period, including arbitrary odd multiplier.
    rows = [(3*k*k + k) % m for k in range(13)]
    lhs = sum(sum(signal[(b + 5*z) % m] for b in rows)**2 for z in range(m))
    rhs = sum(corr[(b2-b1) % m] for b1 in rows for b2 in rows)
    assert lhs == rhs
    # HORIZON (5), (9) with an exact rational phase and both gap signs.
    for e1, e2 in ((1, 4), (3, 1), (0, 0)):
        for theta in (Fraction(0), Fraction(13, 31), Fraction(100, 101)):
            for displacement in (-3**7 + 2, 0, 3**10 + 1):
                shift = Fraction(3**(4+e2)*displacement, 2**11)
                b1 = (3**e1 * theta) // 1
                b2 = (3**e2 * theta + shift) // 1
                direct = sum(signal[(3**e1*w+b1) % m] * signal[(3**e2*w+b2) % m]
                             for w in range(m))
                slope = pow(3, e2-e1, m)
                offset = (b2 - slope*b1) % m
                changed = sum(signal[y] * signal[(slope*y+offset) % m] for y in range(m))
                assert direct == changed


if __name__ == "__main__":
    for bits in (6, 10, 14):
        renewal_replay(bits)
    for bits in range(1, 9):
        translate_replay(bits)
    print("finite identities passed")
