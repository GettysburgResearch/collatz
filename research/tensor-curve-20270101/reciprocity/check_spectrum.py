"""Finite exact checks of clock orbits and norms in Spectrum.md."""
from fractions import Fraction as F
from itertools import combinations, islice
from math import gcd


def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def division(a, b):
    rem = list(map(F, a))
    out = [F(0)] * max(0, len(a) - len(b) + 1)
    while len(rem) >= len(b):
        j = len(rem) - len(b)
        out[j] = rem[-1] / b[-1]
        for k, c in enumerate(b):
            rem[j + k] -= c * out[j]
        trim(rem)
    return trim(out), rem


def exact(a, b):
    q, rem = division(a, b)
    assert not rem
    return q


def common(a, b):
    while b:
        a, b = b, division(a, b)[1]
    return [x / F(a[-1]) for x in a]


def norm(poly, modulus):
    """Product over roots of a squarefree monic rational polynomial."""
    d = len(modulus) - 1
    matrix = []
    for i in range(d):
        z = division([0]*i + poly, modulus)[1]
        matrix.append(z + [F(0)] * (d - len(z)))
    result = F(1)
    for j in range(d):
        a = next(k for k in range(j, d) if matrix[k][j])
        if a != j:
            matrix[a], matrix[j] = matrix[j], matrix[a]
            result *= -1
        result *= matrix[j][j]
        for k in range(j+1, d):
            c = matrix[k][j] / matrix[j][j]
            if c:
                for l in range(j, d):
                    matrix[k][l] -= c * matrix[j][l]
    return result


def phi(n):
    return sum(gcd(j, n) == 1 for j in range(n))


def check(word):
    n, total = len(word), sum(word)
    g = gcd(n, total)
    m, b = n//g, total//g
    den = (1 << total) - 3**n
    assert 0 < den < 3**n
    clock = 0
    offset = 0
    for a in word:
        offset = 3 * offset + (1 << clock)
        clock += a
    states = [F(offset, den)]
    for a in word:
        states.append((3*states[-1]+1)/(1 << a))
    assert states.pop() == states[0]
    shift = states.index(min(states))
    word = word[shift:] + word[:shift]
    spread = max(states) / min(states)
    d = 2
    while d < 2 * spread:
        d *= 2
    poly = []
    clock = 0
    for i, a in enumerate(word):
        poly.append(1 << clock)
        assert (d << clock)**n >= 1 << (total*i)
        clock += a

    factors = {}
    active = []
    count = 0
    for e in range(1, g+1):
        if g % e:
            continue
        q = [F(-1, 1 << (b*e))] + [F(0)]*(m*e-1) + [F(1)]
        for h, factor in factors.items():
            if e % h == 0:
                q = exact(q, factor)
        assert len(q) == 1 + m * phi(e)
        factors[e] = q
        nonzero = exact(q, common(q, poly))
        size = len(nonzero)-1
        if e == 1:
            assert size == m
        if size:
            active.append(e)
            assert size * gcd(m, 2) >= m * phi(e)
            product = d**size * norm(poly, nonzero)
            assert product.denominator == 1 and product
        count += size

    primitive = all(word[i:] + word[:i] != word for i in range(1, n))
    if primitive:
        assert all(any(e * t % g for e in active) for t in range(1, g))
    return primitive, count


if __name__ == "__main__":
    checked = primitive = missing = 0
    groups = set()
    for n in range(1, 20):
        total = (3**n).bit_length()
        for positions in islice(combinations(range(n), total-n), 16):
            word = tuple(1 + int(i in positions) for i in range(n))
            is_primitive, count = check(word)
            checked += 1
            primitive += is_primitive
            missing += count < n
            groups.add(gcd(n, total))
    print(f"{checked} rational words, {primitive} primitive, "
          f"{missing} with clock zeros, gcds {sorted(groups)}")
    pairs = ((1, 2), (2, 1))
    word = sum((pairs[t % 2] + pairs[int(t % 3 == 0)] + (2,)
                for t in range(6)), ())
    assert check(word) == (True, 20)
    print("primitive rational word of length 30, 20 active clock modes")
