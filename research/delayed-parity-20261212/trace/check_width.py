"""Finite weight transfer, frequency support and critical-width decoding.

All probabilities use rational numbers. To test the Fourier sparsity rule
without a complex tolerance, cancel characters exactly on each coset of
the period of the coefficient.
"""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb


def check(ok, *cause):
    if not ok:
        raise ArithmeticError(cause)


def pi(j, q):
    return F(comb(j, q), 2**j) if 0 <= q <= j else F()


def run(x, j):
    q = 0
    for _ in range(j):
        b = x % 2
        q += b
        x = ((1+2*b)*x+b)//2
    return q, x


def branch_table(k):
    # Directly perform the dyadic word lift and record the output trit.
    table = []
    for x in range(2**k):
        q, y = run(x, k)
        table.append((q, y % 3**q))
    return table


def densities(k, j):
    table = branch_table(k)
    result = defaultdict(F)
    for q, c in table:
        for t in range(j-k+1):
            mass = F(3**q, 2**k)*pi(j-k, t)
            for z in range(c, 3**k, 3**q):
                result[t+q, z] += mass
    for q in range(j+1):
        check(sum(result[q, z] for z in range(3**k)) == pi(j, q)*3**k,
              "period mean", j, q, k)
    return result


def weights(counts):
    for k in range(5):
        for j in range(k, k+4):
            d = densities(k, j)
            e = densities(k+1, j+1)
            for q, z in product(range(j+2), range(3**(k+1))):
                rhs = d[q, 2*z % 3**k]/2
                if z % 3 == 2:
                    rhs += F(3, 2)*d[q-1, ((2*z-1)//3) % 3**k]
                check(e[q, z] == rhs, "one step", k, j, q, z)
                counts["density"] += 1

    for k in range(3):
        j = k+2
        d = densities(k, j)
        e = densities(k+1, j+1)
        for q, b in product(range(j+1), range(2)):
            # Radius N/M has been chosen equal across channels.
            m = 8*3**(k+1+q)
            n = m*3**b//2
            period = 2*3**(k+1)
            incoming = Counter()
            coeff = {}
            for y in range(b, m, 2):
                z = (3**b*y+b)//2
                check(z < n, "padded map", q, k, b)
                incoming[z] += 1
                numer = d[q, y % 3**k]*F(n, m)
                denom = e[q+b, z % 3**(k+1)]
                check(0 <= numer <= denom, "incoming weights", y)
                ratio = numer/denom if denom else F()
                key = y % period
                check(coeff.setdefault(key, ratio) == ratio, "periodic ratio")
                counts["padded"] += 1
            check(all(incoming[z] == (b == 0 or z % 3 == 2) for z in range(n)),
                  "predecessors", q, k, b)
            # For each incoming frequency test every output frequency
            # at small sizes. Cosets have ratio of exact order e0.
            if q == 0:
                for h, g in product(range(m), range(n)):
                    step = F(h, m)-3**b*F(g, 2*n)
                    order = (step*period).denominator
                    check((m//period) % order == 0, "whole cycles")
                    allowed = (3**(k+1)*(2*F(h, m)-3**b*F(g, n))).denominator == 1
                    check(allowed == (order == 1), "support", k, h, g)
                    counts["phase"] += 1


def decoding(counts):
    for l in range(2, 9):
        size = 2**l
        for start in (1, size, 3**23+5):
            for n in (l-1, 3*l, 5*l):
                width_at_exit = defaultdict(list)
                for x in range(start, start+size):
                    y, q, width = x, 0, F(size)
                    corrections = F()
                    remaining = set(range(l))
                    for i in range(1, n+1):
                        bit = y % 2
                        y = ((1+2*bit)*y+bit)//2
                        q += bit
                        width *= F(3**bit, 2)
                        corrections += bit/(2*width)
                        check(y/width == F(x, size)+corrections, "affine width")
                        for r in list(remaining):
                            if width <= 2**r:
                                remaining.remove(r)
                                check(2*width > 2**r, "crossing")
                                width_at_exit[r, i, q].append(y)
                        counts["width"] += 1
                    for r in remaining:
                        check(corrections <= F(n, 2*2**r), "address error")
                        b = max(1, r-2)
                        v = F((x-start)*2**b, size)
                        if (v % 1)+F(n*2**b, 2*2**r) < 1:
                            check(int((y/width-F(start, size))*2**b) == int(v),
                                  "prefix")
                            counts["decoder"] += 1
                for (r, i, q), values in width_at_exit.items():
                    check(max(values)-min(values) <= 2**r+i, "diameter")
                    counts["diameter"] += 1


def lists(counts):
    for start, d, s in product((1, 7, 17, 40), range(1, 4), range(1, 4)):
        # N=32, W=32*3^q. A grade is a candidate exactly on this interval.
        for y in range(1, (start+32)*3**4):
            for g in range(d):
                qs = [q for q in range(g, 5, d) if start*3**q <= y < (start+32)*3**q]
                for idx, q in enumerate(qs):
                    if q >= d*s:
                        check((idx < s) == (y*3**(d*s) >= (start+32)*3**q),
                              "list boundary", start, d, s, y, g, q)
                        counts["list"] += 1


if __name__ == "__main__":
    tally = Counter()
    weights(tally)
    decoding(tally)
    lists(tally)
    print("Widths, lifts and decoder", dict(tally))
