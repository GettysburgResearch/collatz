"""Finite checks of Rings.md. Uses large integers, not a space simulation."""

from itertools import product
import random


def update(row):
    return tuple((110 >> (4*row[i-1]+2*b+row[(i+1) % len(row)])) & 1
                 for i, b in enumerate(row))


def codeword(table, row):
    return ''.join(table[b] for b in row)


def affine(word):
    m, c = 1, 0
    for i, e in enumerate(word):
        if e == '1':
            m *= 3
            c = 3*c+(1 << i)
    return m, c


def departures(x, length):
    out = []
    for _ in range(length):
        b = x & 1
        out.append(str(b))
        x = (x*(1+2*b)+b)//2
    return ''.join(out)


def samples(row, table, t, d0, number, rng):
    """Simulate the CA here only. Vary the lift independently on each call."""
    x = row
    k = max(map(len, table))
    words = []
    for _ in range(k*t+1):
        words.append(codeword(table, x))
        x = update(x)
    raw = ''.join(words)
    ans = []
    for d in range(d0, d0+number):
        # Compose repeated affine maps in reverse.
        precision = d*len(raw)
        end = rng.randrange(1, 1 << 20)
        for word in reversed(words):
            m, c = affine(word)
            b = 1 << len(word)
            md, bd = m**d, b**d
            intercept = c*((md-bd)//(m-b))
            end = ((bd*end-intercept)*pow(md, -1, 1 << precision)) % (1 << precision)
        launch = end+(rng.randrange(1, 1 << 12) << precision)
        if d in (d0, d0+number-1):
            assert departures(launch, precision) == ''.join(w*d for w in words)
        ans.append(launch)
    return ans, words


def decoder(row, table, t, xs):
    """Here the only observations are the supplied launch integers."""
    w, k = len(row), max(map(len, table))
    h = k*w*t
    p, r = 4*k*w+3, 4*k*w+3+2*h+3
    first = codeword(table, row)
    m, c = affine(first)
    den = m-(1 << len(first))
    base = -c*pow(den, -1, 1 << p) % (1 << p)
    coeffs = [1]
    j = 0
    hits = []
    total = base
    # The high bits protect the exact divisions in the difference filter.
    mod = 1 << (h*(r+1)+sum(a*(a+1) for a in range(1, h))+r)
    u = -c*pow(den, -1, mod) % mod
    values = [(x-u) % mod for x in xs]
    for l in range(1, h+1):
        pair = []
        for i in (0, 1):
            v = sum(b*x for b, x in zip(coeffs, values[i:]))
            shift = l*(r+i)+j
            assert v % (1 << shift) == 0
            pair.append((v >> shift) % (1 << r))
        if pair[0]:
            qs = [q for q in range(l+1) if (pair[1]*3**q-pair[0]) % (1 << r) == 0]
            assert len(qs) == 1
            q, = qs
            ring = 1 << p
            factor = pow(3, -r*q, ring)
            for a in range(1, l):
                for b in range(a+1):
                    factor = factor*((1 << (l-a))*pow(3, b-q, ring)-1) % ring
            delta = pair[0]*pow(factor, -1, ring) % ring
            hits.append((l, q, delta))
            if len(hits) <= t:
                total = (total+delta) % ring
        else:
            assert not pair[1]
        for b in range(l+1):
            coeffs = [3**b*x-(y << l) for x, y in zip([0]+coeffs, coeffs+[0])]
            j += l
    out = departures(total, k)
    bit, = [i for i, word in enumerate(table) if out.startswith(word)]
    return bit, hits


def check(row, table, t, rng):
    k, w = max(map(len, table)), len(row)
    h = k*w*t
    p = 4*k*w+3
    r = p+2*h+3
    xs, words = samples(row, table, t, r, 2+sum(a+1 for a in range(1, h)), rng)
    result, hits = decoder(row, table, t, xs)
    assert words[t].startswith(table[result])
    direct = []
    l = q = 0
    prev = 0
    for i, word in enumerate(words):
        m, c = affine(word)
        u = -c*pow(m-(1 << len(word)), -1, 1 << p) % (1 << p)
        if i and prev != u and l <= h:
            direct.append((l, q, (u-prev) % (1 << p)))
        l += len(word)
        q += word.count('1')
        prev = u
    assert direct == hits
    return len(xs), len(hits)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    rng = random.Random(110)
    examples = [(row, table, t) for table in [('0', '1'), ('11', '0'), ('01', '11')]
                for w in range(1, 4) for row in product(range(2), repeat=w)
                for t in (1, 2)]
    examples += [((1, 0, 1, 1, 0), ('111', '0'), 1),
                 ((1, 1, 0, 1, 1, 0, 0), ('0', '1'), 3)]
    checks = [check(*case, rng) for case in examples]
    print('cases', len(checks), 'launches', sum(x for x, _ in checks),
          'nonzero coefficients', sum(y for _, y in checks))
