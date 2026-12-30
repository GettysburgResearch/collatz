"""Check the integer offset transition and the finite shift calculation."""
from collections import Counter
from fractions import Fraction as F
from math import ceil


def shortcut(x):
    return (3*x+1 if x % 2 else x)//2


def verify():
    transitions = 0
    for base in (1, 10**40+81, 10**120+127):
        for v in range(206):
            x = base+v
            y, t, g = x, 0, 0
            for n in [1, 4, 2, 5, 7, 1, 8, 6]:
                a = F(3**g, 2**t)
                z = y-int(a*x)
                assert z >= 0
                cls = (3**g*x % 2**(t+n)) >> t
                assert (cls+z) % 2**n == y % 2**n
                q = 0
                b = F(0)
                for _ in range(n):
                    j = y % 2
                    y = shortcut(y)
                    b = (3**j*b+j)/2
                    q += j
                t += n
                g += q
                assert ceil(b+F(3**q, 2**n)*(z-a*x % 1)) == y-(3**g*x >> t)
                transitions += 1
    triples = 0
    for l in range(1, 11):
        q = 3**l
        for a in (1, 5):
            p = a % q
            c = Counter()
            for _ in range(2*q//3):
                for j in range(3):
                    c[(p+j) % q] += 1
                    triples += 1
                p = 2*p % q
            assert len(c) == q and set(c.values()) == {2}
    print(transitions, 'integer transitions,', triples, 'shifted representatives')


if __name__ == '__main__':
    verify()
