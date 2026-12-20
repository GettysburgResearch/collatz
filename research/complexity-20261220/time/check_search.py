"""Check the finite-horizon algorithms in SEARCH.md against raw iteration."""

from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from random import Random


def require(ok, witness):
    if not ok:
        raise ArithmeticError(witness)


def advance(x, t):
    """Return exact endpoint, odd count, parity word in chronological low bits."""
    if t == 0:
        return x, 0, 0
    if t == 1:
        b = x & 1
        return ((3*x+1) if b else x) >> 1, b, b
    a = t//2
    b = t-a
    v, q, w = advance(x % (1 << a), a)
    z = v + 3**q*(x >> a)
    u, p, h = advance(z % (1 << b), b)
    return u + 3**p*(z >> b), q+p, w | (h << a)


def log_interval(v, h):
    w = Fraction(v-1, v+1)
    lo = 2*sum(w**(2*j+1)/(2*j+1) for j in range(h))
    hi = lo + 2*w**(2*h+1)/((2*h+1)*(1-w*w))
    return lo, hi


@lru_cache(maxsize=256)
def approx(m):
    """Return numerator, denominator and the possibly ambiguous denominator."""
    M = 8*m*m
    h = 2
    while True:
        a, b = log_interval(3, h)
        c, d = log_interval(2, h)
        if M*(b/c - a/d) < 1:
            break
        h *= 2
    K = int(M*a/d)
    for q in range(1, m+1):
        p = (q*K+M-1)//M
        if p*M <= q*(K+2):
            side = K+2 if 3**q > 1 << p else K
            return side*q+p*M, 2*M*q, q
    return K+1, M, None


def sorted_dates(m, word):
    A, D, _ = approx(m)
    tape = word.to_bytes((m+7)//8, "little")
    q = 0
    scores = []
    for k in range(m):
        q += (tape[k//8] >> (k % 8)) & 1
        scores.append((A*q-D*(k+1), k+1))
    scores.sort()
    return [j for _, j in scores]


def lower(z, dates, bound):
    left, right = 0, len(dates)
    while left < right:
        mid = (left+right)//2
        if advance(z, dates[mid])[0] < bound:
            left = mid + 1
        else:
            right = mid
    return left


def blocks(x, t):
    i = 0
    while i < t:
        m = min(t-i, max(1, (x.bit_length()-1)//2))
        y, _, w = advance(x, m)
        yield i, x, sorted_dates(m, w)
        x, i = y, i+m


def visits(x, t, lo, hi):
    """List all dates through t at heights in [lo,hi)."""
    found = [0] if lo <= x < hi else []
    for i, z, dates in blocks(x, t):
        a = lower(z, dates, lo)
        b = lower(z, dates, hi)
        found.extend(i+j for j in sorted(dates[a:b]))
    return found


def first_descent(x, t):
    return next(iter(visits(x, t, 1, x)), None)


def member(x, t, h):
    return visits(x, t, h, h+1)


def meet(x, t, y, u):
    last = advance(y, u)[0]

    def exists(v):
        return member(y, u, advance(x, v)[0]) or member(x, v, last)

    if not exists(t):
        return None
    left, right = 0, t
    while left < right:
        v = (left+right)//2
        if exists(v):
            right = v
        else:
            left = v+1
    return left, member(y, u, advance(x, left)[0])[0]


def cycle(x, t):
    def earlier(v):
        return member(x, v-1, advance(x, v)[0])

    if t == 0 or not earlier(t):
        return None
    lo, hi = 1, t
    while lo < hi:
        v = (lo+hi)//2
        if earlier(v):
            hi = v
        else:
            lo = v+1
    pre = earlier(lo)[0]
    return pre, lo-pre


def direct(x, t):
    values = [x]
    for _ in range(t):
        x = (3*x+1)//2 if x % 2 else x//2
        values.append(x)
    return values


def first_repeat(values):
    pos = {}
    for j, h in enumerate(values):
        if h in pos:
            return pos[h], j-pos[h]
        pos[h] = j
    return None


def direct_meet(X, Y):
    lookup = defaultdict(list)
    for j, y in enumerate(Y):
        lookup[y].append(j)
    return next(((i, lookup[x][0]) for i, x in enumerate(X) if x in lookup), None)


def check():
    rng = Random(248249)
    checked = near = 0
    for m in [*range(1, 201), 257, 1023, 4096]:
        A, D, q0 = approx(m)
        near += q0 is not None
        power = 1
        for q in range(1, m+1):
            power *= 3
            f = power.bit_length()-1
            require(f*D < q*A < (f+1)*D, (m, q, f, A, D))
            checked += 1
    print("Exact power comparisons:", checked, "blocks with an ambiguous rational:", near)
    require(near > 0, near)

    cases = [(x, x % 35) for x in range(1, 501)]
    cases.extend((x, t) for x in (1, 2, 3, 5, 7, 27, 871, 6171)
                 for t in (0, 1, 2, 8, 30, 80, 150))
    cases.extend((rng.getrandbits(2*k) | (1 << (2*k)), k+31)
                 for k in (32, 47, 119, 240, 512, 1200, 4000))
    tests = 0
    for x, t in cases:
        xs = direct(x, t)
        y, q, w = advance(x, t)
        require(y == xs[-1] and q == sum(z & 1 for z in xs[:-1]), (x, t, y, q))
        require(w == sum((z & 1) << i for i, z in enumerate(xs[:-1])), (x, t, w))
        for start, z, order in blocks(x, t):
            require(order == sorted(range(1, len(order)+1), key=lambda i: xs[start+i]),
                    ("ordering", start, z, order))
            tests += 1
        a, b = sorted((rng.choice(xs), rng.choice(xs)))
        expected = [i for i, z in enumerate(xs) if a <= z <= b]
        require(visits(x, t, a, b+1) == expected, (x, t, a, b))
        down = next((i for i, z in enumerate(xs) if z < x), None)
        require(first_descent(x, t) == down, ("descent", x, t))
        require(cycle(x, t) == first_repeat(xs), ("repeat", x, t))
    print("Direct trajectory comparisons:", len(cases), "sorted blocks:", tests)

    counts = [0, 0]
    for _ in range(400):
        x, y = rng.randrange(1, 1024), rng.randrange(1, 1024)
        t, u = rng.randrange(45), rng.randrange(45)
        X, Y = direct(x, t), direct(y, u)
        expected = direct_meet(X, Y)
        require(meet(x, t, y, u) == expected, ("meeting", x, y, t, u, expected))
        counts[expected is not None] += 1
    print("Separate / meeting pairs:", counts)
    require(min(counts) > 0, counts)


if __name__ == "__main__":
    check()
