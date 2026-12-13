"""Exact finite controls for Separation.md and TraceEight.lean. Python >= 3.10."""
from itertools import combinations, permutations
from collections import Counter
from math import factorial, isqrt

if not __debug__:
    raise SystemExit("run without -O")


def trace(n, k):
    # Reduced trace polynomial represented as a set of positive exponents.
    d = (1 << k) - 1
    row = set()
    for _ in range(k):
        n = (n - 1) % d + 1
        row.symmetric_difference_update([n])
        n *= 2
    return row


def marks(n, k):
    return {(k, i) for i in trace(n, k)}


def rank(rows):
    basis, labels = {}, {}
    for row in rows:
        v = 0
        for key in row:
            v |= 1 << labels.setdefault(key, len(labels))
        while v:
            p = v.bit_length()
            if p not in basis:
                basis[p] = v
                break
            v ^= basis[p]
    return len(basis)


def decode(gaps):
    n = pos = 0
    for g in gaps:
        n += 1 << pos
        pos += g + 1
    return n


def example(r, length):
    h = r + 1
    s = {v + (0,) for v in permutations(range(r))}
    assert len(s) == factorial(r)
    e = length - 1 - r * h // 2
    for _ in range(e):
        nxt = set()
        for a in s:
            for j in range(h):
                nxt.symmetric_difference_update([a[:j] + (a[j]+1,) + a[j+1:]])
        s = nxt
    return {decode(a) for a in s}


def oddstep(x):
    y = 3*x + 1
    return y // (y & -y)


def cycles(h):
    seen, total = set(), 0
    for start in range(1, h+1, 2):
        cur = set()
        while start <= h and start not in seen:
            cur.add(start)
            seen.add(start)
            start = oddstep(start)
        total += start in cur
    return total


def f8():
    # F2[a]/(a^3+a+1).
    x = 1
    powers = []
    for _ in range(7):
        powers.append(x)
        x <<= 1
        if x & 8:
            x ^= 11
    assert x == 1 and len(set(powers)) == 7
    bits = [powers[i] ^ powers[2*i%7] ^ powers[4*i%7] for i in range(7)]
    assert bits == [1, 0, 0, 1, 0, 1, 1]
    v = [0, 2, 1, 0, 1, 1, 0]
    for x in range(14):
        y = (3*x+1)//2 if x%2 else x//2
        assert v[y%7] + 2*(x%2) <= v[x%7] + 1 + 2*bits[x%7]


def main():
    f8()
    count = Counter()
    for length in range(1, 13):
        bound = (isqrt(8*length-7)-1)//2
        for r in range(1, bound+2):
            deg = range(length, length+r)
            cols = (set().union(*(marks(n,k) for k in deg))
                    for n in range(1, 2**length, 2))
            assert (rank(cols) == 2**(length-1)) == (r > bound)
            count['consecutive ranks'] += 1
        if length <= 9:
            for deg in combinations(range(length, 2*length+1), bound+1):
                cols = (set().union(*(marks(n,k) for k in deg))
                        for n in range(1, 2**length, 2))
                assert rank(cols) == 2**(length-1)
                count['arbitrary degree ranks'] += 1
    for r in range(1, 7):
        base = 1 + r*(r+1)//2
        for length in range(base, base+4):
            ex = example(r, length)
            assert ex and all(n%2 and n.bit_length() <= length for n in ex)
            if length == base:
                assert len(ex) == factorial(r)
            for k in range(length, length+r):
                rem = set()
                for n in ex:
                    rem ^= trace(n, k)
                assert not rem
            count['matching examples'] += 1
    for h in list(range(1, 65, 2)) + [127, 255, 511, 1023, 2047, 4095]:
        length = ((3*h+1)//2).bit_length()
        r = 1 + (isqrt(8*length-7)-1)//2
        def col(n):
            v = set()
            for k in range(length, length+r):
                v |= marks(n, k) ^ marks(3*n+1, k)
            return v
        assert (h+1)//2-rank(map(col,range(1,h+1,2))) == cycles(h)
        count['cycle boxes'] += 1
    print(dict(count))


if __name__ == '__main__':
    main()
