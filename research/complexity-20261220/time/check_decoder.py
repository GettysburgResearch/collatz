"""Exact floor-sum and delayed observation tests for DECODER.md."""

from random import Random


def require(ok, info):
    if not ok:
        raise ArithmeticError(info)


def floor_sum(length, m, a, b):
    total, sign = 0, 1
    while length:
        u, a = divmod(a, m)
        v, b = divmod(b, m)
        total += sign*(u*length*(length-1)//2+v*length)
        level = (a*(length-1)+b)//m
        if not level:
            break
        total += sign*length*level
        length, m, a, b = level, a, m, m-b+a-1
        sign = -sign
    return total


def test_count(lo, hi, m, a, b, R):
    if R >= m-1:
        return hi-lo
    B = b+a*lo
    return floor_sum(hi-lo, m, a, B)-floor_sum(hi-lo, m, a, B-R-1)


def digits(x, m):
    word = []
    for _ in range(m):
        word.append(x % 2)
        x = (3*x+1)//2 if x % 2 else x//2
    return word


def invert(word):
    C, Q = 0, 0
    for j, bit in enumerate(word):
        if bit:
            C = 3*C+(1 << j)
            Q += 1
    m = 1 << len(word)
    return (-C * pow(3, -Q, m)) % m


def decode(n, t, first, later, E, band):
    k, H = len(first), len(later)
    W, Z = invert(first), invert(later)
    low = int(W == 0)
    high = 1 << (n-k)
    m, R = 1 << (t+H), 1 << (t+E)
    answer = None
    for q in band:
        a, b = -(3**q << k), (Z << t)-3**q*W
        count = test_count(low, high, m, a, b, R)
        if count == 0:
            continue
        if count > 1:
            return None
        lo, hi = low, high
        while hi-lo > 1:
            mid = (lo+hi)//2
            if test_count(lo, mid, m, a, b, R):
                hi = mid
            else:
                lo = mid
        candidate = (lo << k)+W
        if answer is not None and candidate != answer:
            return None
        answer = candidate
    return answer


def check_sums(rng):
    for _ in range(5000):
        l, m = rng.randrange(100), rng.randrange(1, 120)
        a, b = rng.randrange(-500, 501), rng.randrange(-500, 501)
        R = rng.randrange(m)
        lo = rng.randrange(l+1)
        F = floor_sum(l, m, a, b)
        require(F == sum((a*u+b)//m for u in range(l)), (l, m, a, b))
        C = test_count(lo, l, m, a, b, R)
        require(C == sum((a*u+b) % m <= R for u in range(lo, l)), (lo, l, m, a, b, R))
    print("5000 signed floor sums and 5000 interval counts")


def check_small():
    num = 0
    for n in range(4, 10):
        t, H = 2*n, n//2+2
        k, E = n-n//2, 1
        for x in range(1, 1 << n):
            word = digits(x, t+H)
            W, Z = invert(word[:k]), invert(word[t:])
            require(W == x % (1 << k), x)
            band = range(n-1, n+2)
            candidates = set()
            for z in range(W, 1 << n, 1 << k):
                for q in band:
                    if z and ((Z << t)-3**q*z) % (1 << (t+H)) <= 1 << (t+E):
                        candidates.add(z)
            result = decode(n, t, word[:k], word[t:], E, band)
            expected = next(iter(candidates)) if len(candidates) == 1 else None
            require(expected == result, (n, x, candidates, result))
            num += 1
    print("Small comparisons against exhaustive search:", num)


def check_large(rng):
    # alpha=1/2, c=2, delta=1/20, eta=1/256.
    # Purposefully select finite words satisfying the hypotheses of the strip.
    n, k, t = 512, 256, 1024
    H, E = n-k+n//20, 2*n//256
    band = [q for q in range(t+1) if 3**abs(q-n) <= 1 << (n//256)]
    found = 0
    for attempt in range(3000):
        x = rng.randrange(1 << (n-1), 1 << n)
        word = digits(x, t+H)
        if sum(word[:t]) not in band:
            continue
        y = x
        for bit in word[:t]:
            y = (3*y+1)//2 if bit else y//2
        if (y << t) - 3**sum(word[:t])*x > 1 << (t+E):
            continue
        result = decode(n, t, word[:k], word[t:], E, band)
        require(result == x, (n, x, result))
        found += 1
        if found == 3:
            break
    require(found == 3, "examples")
    print("Recovered 512-bit starts:", found, "supplied bits:", k+H, "skipped:", t-k)


if __name__ == "__main__":
    rng = Random(248)
    check_sums(rng)
    check_small()
    check_large(rng)
