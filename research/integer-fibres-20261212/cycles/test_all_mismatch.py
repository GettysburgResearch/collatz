"""Parity readout on periodic rank arrays. Python >= 3.9."""
from itertools import product
from random import Random


def v2(c):
    return (abs(c) & -abs(c)).bit_length()-1


def readout(p, h, r, coeff, tags, labels):
    support = [k for k,c in enumerate(coeff) if c]
    pivot = min(support, key=lambda k: p*v2(coeff[k])+k*h)
    index = min(range(p), key=lambda t: -((r+(t+pivot)*h) % p))
    def grade(k):
        return (r+(index+k)*h)//p
    def rank(k):
        return (r+(index+k)*h) % p
    low = v2(coeff[pivot])+grade(pivot)
    assert all(v2(coeff[k])+grade(k) > low for k in support if k != pivot)
    d = sum((coeff[k]*labels[rank(k)]) << grade(k) for k in support)
    assert d % (1 << low) == 0
    known = 1 if (d >> low) % 2 else 2
    assert known == tags[rank(pivot)]
    bits = [tags[(r+k*h) % p] != tags[(r+(k+1)*h) % p] for k in range(index+pivot)]
    for b in reversed(bits):
        if b:
            known = 3-known
    assert known == tags[r]


def test_shifts():
    rng = Random(891342)
    count = 0
    for p in range(2,18):
        tags = [rng.randint(1,2) for _ in range(p)]
        labels = [c*rng.randrange(10001,100000,2) for c in tags]
        for h in range(1,p//2+1):
            d = 2 if h*2 == p else 3
            for r in range(p):
                for coeff in product((-4,-1,0,1,2), repeat=d):
                    if any(coeff):
                        readout(p,h,r,coeff,tags,labels)
                        count += 1
    return count


def test_half():
    count = 0
    for edges in product(range(5), repeat=6):
        x, y = 1, 1
        for e in edges:
            x,y = ((int(e != 0)*x + int(e != 1)*y),
                   (int(e != 2)*x + int(e != 3)*y))
        constrained = sum(e != 4 for e in edges)
        assert (x+y)*50**constrained <= 2*81**constrained*2**(len(edges)-constrained)
        count += 1
    return count


if __name__ == "__main__":
    print("shifted minimum readouts", test_shifts())
    print("half-turn transfer masks", test_half())
