"""Finite checks for Probes, Prefixes, OneBit, Deadlines and Meetings. No limit test."""
from math import comb
from itertools import product
from collections import Counter


def step(x):
    return (x if x % 2 == 0 else 3*x+1)//2


def hits(x, t):
    for _ in range(t):
        if x == 1:
            return 1
        x = step(x)
    return int(x == 1)


def walsh(bits):
    # Unnormalized coefficients on the Boolean cube
    w = bits.copy()
    d = 1
    while d < len(w):
        for i in range(0, len(w), 2*d):
            for j in range(i, i+d):
                w[j], w[j+d] = w[j]+w[j+d], w[j]-w[j+d]
        d *= 2
    return w


def spectral():
    for n in range(2, 12):
        size = 1 << n
        for a in (2, 3):
            # h=floor(an/lambda) without floating point
            h = 0
            while (4**(h+1) <= (1 << (2*a*n))*3**(h+1)):
                h += 1
            for t in (h, 5*a*n):
                bits = [hits(v**a, t) for v in range(size, 2*size)]
                w = walsh(bits)
                assert sum(u*u for u in w) == size*sum(bits)
                for b in range(n+1):
                    block = 1 << b
                    count = sum(sum(bits[i:i+block])**2
                                for i in range(0, size, block))
                    # Conditional second moment after hiding b low bits
                    assert count * size == block*sum(u*u for u in w[::block])
                    if b:
                        # Conditional Walsh edge and redraw identities
                        for start in range(0, size, block):
                            cell = bits[start:start+block]
                            q = walsh(cell)
                            flips = sum(cell[i] != cell[i ^ (1 << j)]
                                        for i in range(block) for j in range(b))
                            assert flips*block == 4*sum(
                                j.bit_count()*v*v for j, v in enumerate(q))
                            count1 = sum(cell)
                            assert count1*(block-count1) == sum(v*v for v in q[1:])
                    if n > 8:
                        continue
                    # Random set of b bits redrawn, actual number of ordered
                    # disagreeing pairs summed over all redraw masks
                    miss = 0
                    for mask in range(size):
                        if mask.bit_count() != b:
                            continue
                        counts = Counter(i & ~mask for i, u in enumerate(bits) if u)
                        miss += 2*sum(c*(block-c) for c in counts.values())

                    rhs = 2*block*sum(u*u*(comb(n, b)-comb(n-i.bit_count(), b))
                                      for i, u in enumerate(w))
                    assert size*miss == rhs
    print("Walsh, integer deadlines, prefix variances, conditional edges and redraw masks passed")


def orbit(x):
    seq, first = [], {}
    while x not in first:
        first[x] = len(seq)
        seq.append(x)
        x = step(x)
    return seq, first[x]


def check_meetings():
    xlist = range(1, 91)
    seqs = {x: orbit(x) for x in xlist}
    for x in xlist:
        a, i = seqs[x]
        for y in xlist:
            b, j = seqs[y]
            common = set(a) & set(b)
            suffix = a[i:] if not common-set(a[i:]) else a[min(a.index(z)
                                    for z in common-set(a[i:])):]
            assert not common or set(suffix) == common
            for u, v in product((0, 1, 3, 13, 50), repeat=2):
                s = a[u] if u < len(a) else a[i+(u-i)%(len(a)-i)]
                t = b[v] if v < len(b) else b[j+(v-j)%(len(b)-j)]
                early = bool(set(a[:u+1]) & set(b) or set(b[:v+1]) & set(a))
                assert early == (s in orbit(t)[0] or t in orbit(s)[0])
    print("Meeting equivalence on 202500 distinct input and cut combinations")


if __name__ == "__main__":
    spectral()
    check_meetings()
