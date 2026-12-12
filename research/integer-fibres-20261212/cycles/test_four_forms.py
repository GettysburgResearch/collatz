"""Finite controls for FourForms.md. Python 3.9 or later."""
from itertools import product
from random import Random


def shift(x, h, mod):
    p = len(x)
    return [(x[(i+h) % p] * pow(2, (i+h)//p, mod)) % mod for i in range(p)]


def observe(x, offsets, mod):
    columns = [shift(x, h, mod) for h in offsets]
    return [(a+b-c-d) % mod for a,b,c,d in zip(*columns)]


def check_ops():
    rng = Random(4814393)
    count = 0
    for _ in range(160):
        p = rng.randint(9, 120)
        x = [rng.choice((1,2)) for _ in range(p)]
        offsets = [rng.randrange(p) for _ in range(4)]
        for prime, q in ((2, 32), (5, 5)):
            y = x
            for _ in range(q):
                y = observe(y, offsets, prime)
            assert y == observe(x, [q*h for h in offsets], prime)
            count += 1
    for _ in range(32):
        p = rng.randint(16, 70)
        x = [rng.choice((1,2)) for _ in range(p)]
        offsets = [0, 1, rng.randrange(2,p), rng.randrange(2,p)]
        y = x
        for _ in range(1024):
            y = observe(y, offsets, 2)
        assert y == [v % 2 for v in x]
        count += 1
    return count


def check_plotkin():
    count = 0
    for p in range(2,10):
        for x in product((1,2), repeat=p):
            for j in range(1,p):
                bad = [sum(a != x[(i+j*k) % p] for i,a in enumerate(x)) for k in range(1,65)]
                assert 128*min(bad) <= 65*p
                count += 1
    return count


def check_products():
    count = 0
    for a,b,c,d in product(range(12,25), repeat=4):
        # Homogenize inequality (13) by 12^5.
        assert 20 * abs(a*b-c*d) * 12**3 <= (
            abs(a**5+b**5-c**5-d**5) + 2400 * abs(a+b-c-d) * 12**4)
        count += 1
    return count


if __name__ == "__main__":
    print("operator controls", check_ops())
    print("binary list and shift pairs", check_plotkin())
    print("fifth-power inequalities", check_products())
