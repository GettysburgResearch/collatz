"""Exact controls for Atoms.md. Bracket natural logs by rational numbers."""
from collections import defaultdict
from fractions import Fraction as F
from math import gcd


def require(ok):
    if not ok:
        raise AssertionError("atomic recovery mismatch")


def advance(x):
    y = 3*x+1
    g = (y & -y).bit_length()-1
    return y >> g, g


def positions(z, k):
    q = z * 3**k
    s = (q.numerator & -q.numerator).bit_length()-1
    return q.numerator >> s, q.denominator


def controls(cutoff=4095, depth=26):
    tagged = [(x, x, 0) for x in range(1, cutoff+1, 2)]
    observations = []
    standard_collisions = collisions = standard = primitive = count = 0
    for k in range(1, depth+1):
        updated, traces = [], defaultdict(list)
        for x, y, s in tagged:
            z, g = advance(y)
            updated.append((x, z, s+g))
            traces[F((1 << (s+g))*z, 3**k*x)].append((x, z))
        tagged = updated
        observations.append(traces)
        for t, data in traces.items():
            count += 1
            b, d = positions(t, k)
            require(b%2 == 1 and b%3 and d%2 == 1)
            lower = sum(F(1, x*(3*y+1)) for x, y in data)
            upper = sum(F(1, x*3*y) for x, y in data)
            a = [x for x, y in data if y == 1]
            require(len(a) <= 1)
            if a:
                require([d] == a and d*lower >= F(1, 4))
                standard += 1
                standard_collisions += int(len(data)>1)
            else:
                require(d*upper < F(1, 12))
            p = [(x, y) for x, y in data if gcd(x, y) == 1]
            if p:
                require([(d, b)] == p and b*d*lower >= F(1, 4))
                primitive += 1
            else:
                require(b*d*upper < F(1, 24))
            collisions += int(len(data) > 1)
    require(collisions and standard and primitive > standard)
    print(f"{count} atoms, {collisions} collisions ({standard_collisions} with 1), {standard} at 1, {primitive} primitive")

    aligned = bad = persistent = 0
    for k in (1, 3, 7, 11):
        for P, Q in ((2, 1), (5, 3), (7, 4)):
            delta = F(2**P, 3**Q)
            history = defaultdict(dict)
            for j in range(1+(depth-k)//Q):
                for pos, data in observations[k+j*Q-1].items():
                    t = pos/delta**j
                    for x, y in data:
                        if y in history[t]:
                            i, u = history[t][y]
                            require(u == x)
                            v, g = y, 0
                            for _ in range((j-i)*Q):
                                v, s = advance(v)
                                g += s
                            require(v == y and g == (j-i)*P)
                            if Q == 1:
                                require(y == 1)
                            persistent += 1
                        history[t][y] = (j, x)
            if Q != 1:
                continue
            # t > log(2) suffices for all first arrivals in this finite table.
            advance_history = {}
            for j in range(depth):
                for pos, data in observations[j].items():
                    for x, y in data:
                        if y == 1 and (j == 0 or advance_history[x] != 1):
                            require(pos <= 2)
                advance_history = {x:y for data in observations[j].values() for x, y in data}
            delays = (0, 1, 3, 6, 10)
            for t, data in observations[k-1].items():
                extras = []
                b, d = positions(t, k)
                for j in delays:
                    row = observations[k+j-1].get(t*delta**j, ())
                    extra = sum((F(1, 3*x*y) for x, y in row if y != 1), F(0))
                    extras.append(extra)
                    if t > 2:
                        require([x for x, y in row if y == 1] ==
                                [x for x, y in data if y == 1])
                        aligned += 1
                require(min(extras) <= F(4, 3*b*d*len(delays)**2))
                bad += int(extras[0] > 0 and extras[1] > 0)
    # A nonvacuous envelope test even when empirical off-cycle pairs vanish.
    # All multipliers not divisible by three, including 1, may occur once.
    for width in range(2, 65):
        totals = [F(0) for _ in range(width)]
        for n in range(1, 512, 2):
            if n % 3:
                i = min(range(width), key=totals.__getitem__)
                totals[i] += F(1, 3*n*n)
        require(0 < min(totals) <= F(4, 3*width*width))
    require(aligned and persistent)
    print(f"{aligned} window comparisons, {persistent} aligned returns, {bad} false pairs")


if __name__ == "__main__":
    controls()
