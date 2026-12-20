"""Finite identities and synthetic two-run transitions. No limit assertions."""
from itertools import product
from random import Random


def center(h, a, b):
    m = 3**b
    u = (h * pow(2, -a, m) + m//2) % m - m//2
    return u * 2**a, 100 * abs(u) <= m


def valuation(d, p):
    assert d
    k = 0
    while d % p == 0:
        d //= p
        k += 1
    return k


def pairs():
    count = 0
    for n in (6, 7, 8, 9):
        for word in product(range(2), repeat=n):
            q = sum(word)

            def numerator(w):
                d = 0
                for i, bit in enumerate(w):
                    d = (3*d + 2**i) if bit else d
                return d

            d = numerator(word)
            x = (-d * pow(3, -q, 1 << n)) % (1 << n)
            y = x
            for bit in word:
                assert y % 2 == bit
                y = (3*y+1)//2 if bit else y//2
            assert (1 << n) * y == 3**q * x + d
            for s, k in ((0, 0), (1, 3), (4, 0), (7, 5)):
                m = 3**(q+k)
                den = n+s
                inv = pow(2, -den, m)
                w = inv*d % m
                z, rem = divmod((w << s)-y, 3**q)
                assert rem == 0
                assert (x + (z << n)) % 3**k == 0
                assert (y + 3**q*z) % (1 << s) == 0
                for j in range(n-1):
                    if word[j:j+2] != (1, 0):
                        continue
                    alt = word[:j]+(0, 1)+word[j+2:]
                    b = sum(word[:j])+k+1
                    for h in (-7, 1, 2, 9):
                        u, _ = center(h, den-j, b)
                        assert (h*inv*(numerator(alt)-d) -
                                (u >> (den-j))*3**(q+k-b)) % m == 0
                        count += 1
    return count


def boundary_examples():
    # Construct equal-center intervals on both sides of a short gap.
    # This tests the arithmetic with realizable local data, without a
    # polynomial height restriction on h in the artificial examples.
    rng = Random(1701)
    total = 0
    for _ in range(200):
        n = rng.randrange(500, 850)
        i, e = rng.randrange(130, 165), rng.randrange(7, 18)
        j = i+e
        b = [50]
        for t in range(j+60):
            b.append(b[-1] + rng.randrange(1, 3))
        a = lambda t: n-2*t
        # U = 2^n, V-U is a simultaneous multiple of 3^b_i and 2^a_j.
        u = 2**n
        v = u + (3**b[i] << a(j))
        h = v + 3**b[-1]
        assert center(h, a(i), b[i]) == (u, True)
        assert center(h, a(j), b[j]) == (v, True)
        two = valuation(v-u, 2)
        three = valuation(v-u, 3)
        assert a(j) <= two <= a(j)+6*e and b[i] <= three <= b[i]+4*e
        # Directly enumerate the endpoints of every short transition
        # using these same centers on a higher-count path.
        for shift in range(1, 41):
            row = [center(h, a(t), b[t]+shift) for t in range(i-45, j+11)]
            for k, val in enumerate(row):
                if val != (u, True):
                    continue
                for l in range(k+1, len(row)):
                    if row[l] == (v, True):
                        assert shift <= 14*max(e, l-k)
                        total += 1
    return total


if __name__ == "__main__":
    p, t = pairs(), boundary_examples()
    assert p > 0 and t > 0
    print("phase differences", p, "boundary comparisons", t)

