"""Bounded, exact tests for INVERSE, LAW, MASS and PRESSURE. Python 3."""
from collections import Counter, defaultdict
from fractions import Fraction as F


def reverse_words(qmax, s):
    # A last bit is prepended at each reverse step.
    todo = [(0, 0, 0)]
    while todo:
        n, q, B = todo.pop()
        if 3**q >= s * 2**n:
            assert 2 * 3**q < 3 * s * 2**n
            yield n, q, B
        elif q < qmax and 3**qmax >= s * (2**(n + qmax-q)):
            todo.append((n+1, q, 2*B))
            todo.append((n+1, q+1, 2*B + 3**q))


def forward(y, n):
    word = []
    for _ in range(n):
        u = y & 1
        word.append(u)
        y = (3**u * y + u) // 2
    return y, word


def stopped(qmax, s):
    L = 3**qmax
    hits, weights, distances = Counter(), F(0), F(0)
    seen = set()
    for n, q, B in reverse_words(qmax, s):
        b = B * pow(2, -n, 3**q) % 3**q
        z = b or 3**q
        y, rem = divmod(z * 2**n - B, 3**q)
        assert not rem and y > 0
        x, w = forward(y, n)
        assert x == z and sum(w) == q and tuple(w) not in seen
        seen.add(tuple(w))
        assert all(3**sum(w[:i]) > 2**i for i in range(1, n+1))
        assert all(3**sum(w[i:]) < s*2**(n-i) for i in range(1, n+1))
        assert B == sum(2**i * 3**sum(w[i+1:]) for i in range(n) if w[i])
        assert (y * 3**q + B) % 2**n == 0
        weights += F(3**q, 4**n)
        distances += F(B, 4**n)
        hits.update(range(b, L, 3**q))
    assert weights <= 1 and distances <= F(5, 2)
    assert sum(hits.values()) * s**2 <= L
    # Independently maximize over all incoming paths of at most qmax ones.
    table = [F(1)]
    for q in range(1, qmax+1):
        current = []
        for z in range(3**q):
            best = F(1)
            for a in range(1, 2*q+1):
                p = (z << a) - 1
                if p % 3 == 0:
                    best = max(best, F(3, 2**a)*table[(p//3) % len(table)])
            current.append(best)
        table = current
    assert set(hits) == {i for i, v in enumerate(table) if v >= s}
    return (s, len(seen), len(hits), max(hits.values()))


def density(prev, u):
    L = 3 * len(prev)
    # Solve h(z) = 2^-u h(2z) + (3/2)^u 1_{z=2 mod 3} h_old((2z-1)/3)
    c = F(1, 2**u)
    def source(z):
        return 3**u * c * prev[((2*z-1)//3) % len(prev)] if z % 3 == 2 else 0
    # Multiples of three have zero mass. All units are one doubling cycle.
    zs = [1]
    while (j := 2*zs[-1] % L) != 1:
        zs.append(j)
    assert len(zs) * 3 == L * 2
    h = [F(0)]*L
    a = F(0)
    for z in reversed(zs):
        a = c*a + source(z)
    h[1] = a / (1 - c**len(zs))
    for z in reversed(zs[1:]):
        h[z] = c*h[2*z % L] + source(z)
    for z in range(L):
        assert h[z] == c*h[2*z % L] + source(z)
    return h


def check_mass(depth, u, ceiling=15001):
    prev = [F(1)]
    ratio = F(1)
    lmb = F(3**u, 2**u-1)
    for q in range(1, depth+1):
        h = density(prev, u)
        L = len(h)
        assert sum(h) == lmb**q
        assert all(sum(h[z::L//3]) == lmb * prev[z] for z in range(L//3))
        if u == 2:
            assert F(9,4)**q <= max(h) <= 2*F(9,4)**q
            ratio_next = sum(x*x for x in h)/L / F(9,5)**q
            assert ratio_next >= ratio
            ratio = ratio_next
        # Positive edge in (2) approximated with exact rational enclosures.
        # Truncate odd launches at ceiling, upper error <= sum_{n>C} n^{-u}.
        # Truncate odd residues after 3 periods, apply an integral remainder.
        real = F(0)
        partial = defaultdict(F)
        for y in range(1, ceiling+1, 2):
            x, k = y, 0
            for _ in range(q):
                t = 3*x + 1
                a = (t & -t).bit_length()-1
                k += a
                x = t >> a
            g = F(3**q, 2**k)
            real += (g/x)**u
            partial[x] += g**u
        assert all(b <= h[z % L] for z, b in partial.items())
        edge = sum(h[z % L]/z**u for z in range(1, 6*L, 2))
        edge_err = lmb**q * (F(1, (6*L)**u) + F(1, 2*L*(u-1)*(6*L)**(u-1)))
        assert real <= edge + edge_err
        assert edge <= real + F(1, (u-1)*ceiling**(u-1))
        prev = h
    return (u, depth, float(edge), float(edge_err))


if __name__ == "__main__":
    for threshold in (F(5,4), F(3,2), F(2), F(3), F(4)):
        print("threshold, words, covered residues, max multiplicity", stopped(8, threshold))
    for u in (2, 3):
        print("moment, depth, lower sum, remainder bound", check_mass(5, u))
