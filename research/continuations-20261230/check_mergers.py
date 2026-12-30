"""Bounded checks for Mergers and CycleRanks. Python 3.9+, no third-party packages."""

from itertools import product, combinations

def shortcut(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2

def profiles(k):
    out = {}
    for r in range(1 << k):
        x = r
        a = 0
        for _ in range(k):
            a += x % 2
            x = shortcut(x)
        out.setdefault((a, x), r)
    return out

def rank_example(k, limit=50000):
    """Indicator of eventual arrival at 1 at even shortcut time, over GF(2)."""
    forms = [(3 ** a, c, r) for (a, c), r in profiles(k).items()]
    dim = len(forms) + 1
    pivots = {}
    cache = {1: 1}
    for n in range(1, limit + 1):
        row = 1
        for j, (q, c, r) in enumerate(forms, 1):
            x = q * n + c
            if n <= 8:
                z = (n << k) + r
                for _ in range(k):
                    z = shortcut(z)
                assert z == x
            path = []
            while x not in cache:
                assert len(path) < 100000
                path.append(x)
                x = shortcut(x)
            b = cache[x]
            for y in reversed(path):
                b ^= 1
                if y < 1000000:
                    cache[y] = b
            row |= (b ^ (k & 1)) << j
        while row:
            t = row.bit_length() - 1
            if t not in pivots:
                pivots[t] = row
                break
            row ^= pivots[t]
        if len(pivots) == dim:
            return len(forms), n
    raise AssertionError((k, dim, len(pivots)))

def costs(s):
    gaps = [y - x for x, y in zip(s, s[1:])]
    return sum(gaps[::2]), sum(gaps[1::2])

def steering():
    # The increments are independent of the original gaps when strictly ordered.
    total = 0
    for r in range(4, 15, 2):
        s = list(range(r))
        f, e = costs(s)
        for bits in product((0, 1), repeat=r):
            t = [a + b for a, b in zip(s, bits)]
            u = [a + 1 - b for a, b in zip(s, bits)]
            assert t == sorted(t) and u == sorted(u)
            ff, ee = costs(t)
            gg, hh = costs(u)
            assert ff + gg == 2 * f and ee + hh == 2 * e
            assert abs(ff - f + ee - e) <= 1
            new_f, neg_e = max((ff, -ee), (gg, -hh))
            assert new_f >= f and -neg_e <= e
            if new_f == f and -neg_e == e:
                assert bits[0] == bits[-1]
            total += 1
    return total

def simple_merger():
    """Exhaust small families, independent of the steering proof."""
    def next_step(arm, bit):
        a, c = arm
        v = (3 ** a) * bit + c
        return (a + v % 2, shortcut(v))

    def witness(family):
        work = [family]
        for h in range(1, 16):
            nxt = []
            for state in work:
                for bit in (0, 1):
                    child = tuple(next_step(arm, bit) for arm in state)
                    if len(set(child)) < len(child):
                        if any(child.count(x) == 1 for x in child):
                            return h
                    else:
                        nxt.append(child)
            work = nxt
        raise AssertionError(family)

    pool = [(a, c) for a in (0, 1, 2) for c in range(-2, 3)]
    data = [witness(fam) for r in (3, 4, 6) for fam in combinations(pool, r)]
    return len(data), max(data)

if __name__ == '__main__':
    print("complementary choices", steering())
    print("families and maximum first partial merger depth", simple_merger())
    print("k  distinct profiles  first full rank through n")
    for k in range(1, 13):
        print(k, *rank_example(k), flush=True)
