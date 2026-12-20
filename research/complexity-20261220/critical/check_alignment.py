"""Finite exact replay of the alignment and bias identities in DOUBLE.md.

This does not test asymptotic existence or unrestricted ordinary ancestry.
"""
from fractions import Fraction as F
from functools import cache
from itertools import product


@cache
def data(word):
    q, D = 0, 0
    for i, e in enumerate(word):
        if e:
            D = 3*D + (1 << i)
            q += 1
    return q, D, F(D, 3**q)


def positive(w):
    return all(3**data(w[:j])[0] > 1 << j for j in range(1, len(w)+1))


def low(w):
    q, D, _ = data(w)
    mod = 1 << len(w)
    return (-D * pow(3, -q, mod)) % mod


def mod2(r, l):
    return r.numerator * pow(r.denominator, -1, 1 << l) % (1 << l)


def aligned(u, v):
    assert len(u) == len(v)
    g = data(v)[0]-data(u)[0]
    c = 3**g*data(v)[2]-data(u)[2] if g >= 0 else data(v)[2]/3**(-g)-data(u)[2]
    assert (3**max(0, -g)*c).denominator == 1
    assert mod2(F(3)**g*low(v)+c, len(u)) == low(u)
    first = None
    for i in range(len(u)+1):
        a, _, R = data(u[:i])
        b, _, S = data(v[:i])
        m = g+a-b
        C = F(3**a, 1 << i)*(c+R-F(3)**g*S)
        assert C.denominator % 2 == 1
        if m == 0:
            assert C.denominator == 1
            if C == 0 and first is None:
                first = i
        if first is not None:
            assert m == C == 0
            assert u[first:] == v[first:]
    assert first is not None
    return first


def check_histories(limit):
    words = [w for l in range(limit+1)
             for w in product((0, 1), repeat=l) if positive(w)]
    count = shorter = longer = early = 0
    for w, v in product(words, repeat=2):
        q, D, R = data(w)
        b, E, S = data(v)
        d = len(v)-len(w)
        if (2**len(w)*E-2**len(v)*D) % 3**min(q, b):
            continue
        # Only compare histories that can win on the target's cylinder.
        if 3**b << len(w) < 3**q << len(v):
            continue
        if d == 0 and q == b and E <= D:
            continue
        count += 1
        if d <= 0:
            shorter += int(d < 0)
            u = w[-d:]
            g = b-data(u)[0]
            assert g >= 0
            first = aligned(u, v)
            assert (3**g*S-data(u)[2]).denominator == 1
        else:
            longer += 1
            z = v[:d]
            e = b-q
            c0 = F(3)**e*S-2**d*R
            qz, Dz, _ = data(z)
            assert c0.denominator == 1
            assert mod2(c0, d) == mod2(F(3)**(e-qz)*Dz, d)
            assert mod2(-F(3)**(-e)*c0, d) == low(z)
            first = aligned(w, v[d:])
            assert c0 == F(3)**e*data(v[:d+first])[2]-2**d*data(w[:first])[2]
        early += int(first < min(len(w), len(v)))
    assert shorter and longer and early
    print("Eligible improvements, shorter, longer, early affine joins:",
          count, shorter, longer, early)


def check_moment(l):
    # Bernoulli 5/8, exp(theta) = 5/4, exp(gamma) = 32/31.
    # Thus the conditional mismatch factor is exactly one.
    word_of = {low(w): w for w in product((0, 1), repeat=l)}
    checked = 0
    for g, k in product(range(-2, 3), range(-8, 9)):
        c = F(k, 3**max(0, -g))
        total = F(0)
        for U, u in word_of.items():
            V = mod2((U-c)*F(3)**(-g), l)
            v = word_of[V]
            delta = sum(v)-sum(u)
            mismatches = sum(i != j for i, j in zip(u, v))
            total += F(5**sum(u)*3**(l-sum(u)), 8**l) * (
                F(5, 4)**delta * F(32, 31)**mismatches)
        assert total == 1
        checked += 1
    print("Exact biased moments:", checked)


if __name__ == "__main__":
    assert __debug__
    check_histories(12)
    check_moment(8)
