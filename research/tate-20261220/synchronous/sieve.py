"""Exact certificate for the trit exclusions in LATE.md. Standard library only."""
from bisect import bisect_right
from fractions import Fraction as F

SHORT, SINGLE, END = 22, 100, 512
POW = [3**i for i in range(END+2)]
FLOOR = [bisect_right(POW, 1 << d)-1 for d in range(END+1)]


def prefixes(d):
    """Count d-bit words with Q_i >= g - floor(log_3(2**(d-i))) for every i."""
    g = FLOOR[d]+1
    row = [1]
    for i in range(1, d+1):
        need = g-FLOOR[d-i]
        if need > i:
            return 0
        row = [0]*need + [row[j-1]+row[j] for j in range(need, i)] + [row[-1]]
    return sum(row)


def exclusions(d):
    """Enumerate (a,D) and the unique residue in the single-residue range."""
    g = FLOOR[d]+1
    inv = pow(1 << d, -1, POW[d])
    stack = [(0, 0, 0)]
    while stack:
        i, a, D = stack.pop()
        if i == d:
            period = POW[a-g]
            v = period - D*inv % period  # representative in (0,period]
            value, rem = divmod(D+(v << d), period)
            assert not rem
            y = (value*inv-1) % POW[g]
            assert ((y+1)*period*(1 << d) - (v << d) - D) % POW[a] == 0
            yield y
            continue
        need = g-FLOOR[d-i-1]
        if a >= need:
            stack.append((i+1, a, D))
        if a+1 >= need:
            stack.append((i+1, a+1, 3*D+(1 << i)))


def certificate():
    assert 3**SINGLE * 8**1024 < 9**1024
    assert 3**SINGLE < 2**1024
    denied = {}
    mass = F(1, 9)
    last = 0
    for d in range(1, SHORT+1):
        g = FLOOR[d]+1
        values = list(exclusions(d))
        assert len(values) == prefixes(d)
        if not values:
            continue
        assert g > last
        last = g
        fresh = {y for y in values if (y-1) % POW[min(2, g)] == 0
                 and all(y % POW[h] not in old for h, old in denied.items())}
        assert g >= 2 or not fresh
        denied[g] = fresh
        mass -= F(len(fresh), POW[g])
        print("length", d, "g", g, "words", len(values), "fresh", len(fresh))
    loss = sum(F(prefixes(d)*(1 if d <= SINGLE else 2), POW[FLOOR[d]+1])
               for d in range(SHORT+1, END+1))
    assert 2**8 > 3**5 and 3**8 * 40**8 < 2**13 * 39**8
    rho = F(39, 40)
    tail = 2*rho**(END+1)/(1-rho)
    print("after 22", mass, "loss through 512", float(loss), "geometric", float(tail))
    assert mass > F(86, 1000)
    assert loss < F(66, 1000)
    assert tail < F(1, 5000)
    assert mass-loss-tail > F(1, 50)
    print("certified remaining mass > 1/50 of all residues")


if __name__ == "__main__":
    certificate()
