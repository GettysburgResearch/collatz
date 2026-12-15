"""Finite real drift and trit cell checks for ALL_TRITS."""
from fractions import Fraction as F
from itertools import product


def row(n, m):
    seen = set()
    count = 0
    for w in product((0, 1), repeat=n):
        a, b = F(1), F(0)
        for e in w:
            b += e*a/2
            a *= F(3**e, 2)
        q = sum(w)
        h = F(1, 2**m)
        if not (h <= a < 2*h):
            continue
        c = int(b*2**n)
        z = c*pow(2**n, -1, 3**q) % 3**q
        for x in (1, 5, 42):
            if b >= x+h:
                continue
            j = (x+h-b)//a
            key = x, q, j, z
            assert key not in seen
            seen.add(key)
            top = (x+3*h-b)/a
            assert top-max(0, (x-b)/a) >= F(1, 2)
            assert top <= j+3
            count += 1
    return count


def nested():
    assert 3**22*2048**35 < 2**35*2047**35
    d, c = 1, 2
    previous = -1
    # First two levels only. The deeper construction is asymptotic.
    for _ in range(2):
        found = False
        for j in range(previous+1, 100000):
            if -pow(2, -j, 3**d) % (3**d) != c:
                continue
            for l in range(max(d+1, 17*j//10), 18*j//10+5):
                a = F(3**l, 2**(j+l))
                b = a-F(1, 2**j)
                if F(5, 4) <= b <= F(7, 4):
                    L = 16
                    assert b+1024*a/2**L < 2
                    assert (-F(1, 2**j)-b)/(a/2**L) == -2**L
                    d = l+1
                    c = -pow(2, -j, 3**d) % (3**d)
                    previous = j
                    found = True
                    print("prefix and unit subcylinder", j, l, L, d)
                    break
            if found:
                break
        assert found


if __name__ == "__main__":
    print("row entries", sum(row(n, 3) for n in range(3, 14)))
    nested()
