"""Integer certificates for Average.md. Standard Python 3."""
from fractions import Fraction as F


def check_small():
    # Strong induction. No table lookup.
    largest = 0
    for x in range(3, 1 << 22, 2):
        y = x
        steps = 0
        while y >= x:
            y = (3*y + 1) // 2 if y & 1 else y//2
            steps += 1
            assert steps < 10000
        largest = max(largest, steps)
    print("starts below 2^22 pass, longest induction segment", largest)


def shortcut_survival():
    # Fair parity words conditional on an odd start. h is the smallest
    # multiplicative factor 3^q / 2^i over prefixes, including i=0.
    M = 1 << 22
    law = {(1, F(1)): F(1)}
    for i in range(2, 19):
        nxt = {}
        for (q, h), mass in law.items():
            for r in (q, q+1):
                key = (r, min(h, F(3**r, 2**i)))
                nxt[key] = nxt.get(key, 0) + mass/2
        law = nxt
    assert sum(law.values()) == 1
    assert sum(h*p for (_, h), p in law.items()) < F(206, 1000)
    assert sum(h*h*p for (_, h), p in law.items()) < F(122, 1000)
    b = F(1001, 1000)
    assert (1 + F(1, 3*M))**18 < b
    assert F(101, 300) * (b * F(206, 2000) +
                           b*b * 2**17 * F(122, 1000*M)) < F(37, 1000)
    assert (3*M+1)**500 < 2**793 * M**500
    assert F(793, 500)*F(1001, 1000) + F(1, 500) < F(159, 100)
    print("shortcut survival and averaging constants pass")


def check_walk():
    z = F(183, 200)
    assert (3/(4-z*z))**100 < z**59
    c = [1177, 2613, 3815, 4822]
    for j, v in enumerate(c, 1):
        assert z**(200*j-59) < (1-F(v, 10000))**100
    assert sum(F(3*v, 10000*4**(j+1)) for j,v in enumerate(c, 1)) > F(1, 25)
    print("escape probability lower bound exceeds 1/25")


if __name__ == '__main__':
    check_walk()
    shortcut_survival()
    check_small()
