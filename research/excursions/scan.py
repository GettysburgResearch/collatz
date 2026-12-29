"""Finite checks for Grid and Scan. No real density or limit is evaluated."""
from random import Random
from alternation import word


def waiting(n, d):
    """Next numerator when decreasing the nominal ternary grid level."""
    r = (n & -n).bit_length() - 1
    assert d % 3 == 0
    v = ((n >> r) + d//3) // 2
    assert ((2*v - d//3) << r) == n
    return v, r+1


def one(k, x, q, inv):
    m = 8*k
    length = 1 << k
    u, first = word(x, k)
    j = sum(first)
    c = length*u - 3**j * x
    z = 1 + (3**q * x - 1) % length
    launch = inv*z
    v, actual_first = word(launch, k)
    assert first == actual_first
    _, actual = word(v, m)
    h = max(q-j, 0)
    b = 3**h
    a = max(j-q, 0)
    n, rem = divmod(b*c + 3**a*z, length)
    assert rem == 0 and n >= 1 and (b*v - n) % (1 << m) == 0
    if h:
        assert n == (b*c >> k) + 1
        assert (n % b == 0) == (z % b == 0)
    else:
        assert c < n*length <= c + 3**a*length
        assert (n-u) % (3**a) == 0
    predicted = []
    hit = None
    shadow = n
    for i in range(m):
        if hit is None and shadow in (b, 2*b):
            hit = i
        bit = shadow & 1
        predicted.append(bit)
        shadow = ((3*shadow + b) if bit else shadow) >> 1
    assert predicted == actual
    t = max((i+1 for i in range(m-1) if actual[i] == actual[i+1]), default=0)
    if (n+b)*3**(4*k) < 1 << m:
        assert (t <= 4*k) == (hit is not None and hit <= 4*k)
        if t <= 4*k:
            assert hit == t
    y, d, steps = n, b, 0
    while d > 1:
        y, r = waiting(y, d)
        d //= 3
        steps += r
    if steps <= m:
        assert sum(actual[:steps]) == h
        assert word(y, m-steps)[1] == actual[steps:]
    return 0 if j > q else (1 if j == q else 2)


def main():
    rng = Random(829)
    cases = [0, 0, 0]
    for k in list(range(1, 11)) + [16, 32, 64, 128, 256]:
        power = 1 << (9*k)
        for q in range(k+1):
            d = power + pow(3**q, -1, power)
            samples = range(1, (1 << k)+1) if k <= 10 else [1+rng.getrandbits(k) for _ in range(6)]
            for x in samples:
                cases[one(k, x, q, d)] += 1
    print("integer / boundary / rational", cases)
    for h in range(1, 14):
        d = 3**h
        for v in range((d//3 + 1)//2, (d//3 + 1)//2 + 100):
            for r in range(14):
                n = (2*v - d//3) << r
                assert waiting(n, d) == (v, r+1)
    print("18200 inverse-grid identities")


if __name__ == "__main__":
    main()
