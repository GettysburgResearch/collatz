"""Small complete fiber calculations for Displacement.md."""

from collections import defaultdict
from fractions import Fraction
from itertools import product


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def words(p):
    # (odd count, intercept numerator), on every one of the 2**p words
    row = [(0, 0)]
    for i in range(p):
        row += [(q+1, 3*c + (1 << i)) for q, c in row]
    return row


def fibers(p, c):
    b = 1 << p
    buckets = defaultdict(list)
    for q, offset in words(p):
        mod = abs(3**q-c*b)
        buckets[q, offset % mod].append(offset)
    max_at_q = [(0, 0) for _ in range(p+1)]
    for (q, key), entries in buckets.items():
        max_at_q[q] = max(max_at_q[q], (len(entries), key))
    for q, (size, key) in enumerate(max_at_q):
        num = 3**q-c*b
        mod = abs(num)
        group = buckets[q, key]
        h = key * pow(b, -1, mod) % mod
        h += (1 if num > 0 else -1)*(max(group) + 2)*mod
        witnesses = set()
        for offset in group:
            x, rem = divmod(b*h-offset, num)
            assert rem == 0 and x > 0
            y, actual = x, 0
            for _ in range(p):
                actual += y % 2
                y = shortcut(y)
            assert actual == q and y-c*x == h
            witnesses.add(x)
        assert len(witnesses) == size
        bound = p*(p+1)//2
        if c > 0:
            m = Fraction(3**q, b*c)
            bound *= 1 + int(c*p/(2*(1-min(m, 1/m))))
        assert size <= bound
    return max((size, q) for q, (size, _) in enumerate(max_at_q))


def repeated():
    # All admissible height/count buckets, with two positions a,b.
    groups = defaultdict(set)
    n = 6
    for x, a, b in product(range(1, 257), range(4), range(1, 8)):
        if a >= b:
            continue
        traj, counts = [x], [0]
        for _ in range(b):
            counts.append(counts[-1] + traj[-1] % 2)
            traj.append(shortcut(traj[-1]))
        shift = traj[b] - traj[a]
        for h in (1, 3, 5, 8):
            q = (a, b, counts[a], counts[b], h, x >> h, shift % (1 << n))
            groups[q].add(shift)
    multi = 0
    for (a, b, qa, qb, h, pos, residue), shifts in groups.items():
        allowed_span = (1 << (h+2))*Fraction(3, 2)**b
        assert max(shifts)-min(shifts) <= allowed_span
        assert len(shifts) <= 1+allowed_span/(1 << n)
        multi += len(shifts) > 1
    print(f"record arithmetic tested on {len(groups)} groups ({multi} non-singleton)")


def padded_parity(w, t):
    if not t:
        return w.numerator % 2
    limit = 1 << t
    z = w.numerator * pow(w.denominator, -1, 2*limit) % (2*limit)
    while z < (9*limit)//2 or z % 3 == 0:
        z += 2*limit
    assert z < 9*limit
    k, r = divmod(z, 9)
    x = 64*k + {1: 4, 2: 8, 4: 24, 5: 34, 7: 49, 8: 48}[r]
    assert x.bit_length() == t+6
    for _ in range(t+6):
        x = shortcut(x)
    return x % 2


def invert(p, h):
    out = set()
    for q in range(p+1):
        ratio = Fraction(3**q, 1 << p)
        beta = h/(1-ratio)
        size = int(p/(2*(1-min(ratio, 1/ratio))))
        for i in range(p):
            for r in range(i+1):
                shift = beta * Fraction(3**r, 1 << i)
                for j in range(-size-1, size+1):
                    y = j + (shift % 1)
                    bits = [padded_parity(y, t) for t in range(p)]
                    trace = [y]
                    for bit in bits:
                        assert bit == trace[-1].numerator % 2
                        trace.append((3**bit*trace[-1]+bit)/2)
                    if sum(bits) != q or trace[-1] != y:
                        continue
                    u = trace[p-i] - beta
                    if u.denominator == 1 and u > 0:
                        out.add(int(u))
    return out


def check_inversion():
    for p in range(1, 6):
        for h in (-9, -4, -1, 0, 1, 4, 9):
            expected = set()
            for q, offset in words(p):
                u, rem = divmod((h << p)-offset, 3**q-(1 << p))
                if not rem and u > 0:
                    expected.add(u)
            assert invert(p, h) == expected
    print("35 fibers recovered exactly via padded ordinary parity queries")



if __name__ == "__main__":
    check_inversion()
    for k in (4, 8, 12, 14, 16):
        print(f"p={k} max (multiplicity,q) across fixed-count fibers "
              f"{ {c: fibers(k,c) for c in (1,-1,2,-2)} }")
    repeated()
