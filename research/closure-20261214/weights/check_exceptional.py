"""Exact short lifts for EXCEPTIONAL. No limiting estimate is tested."""

from fractions import Fraction as F
from itertools import product

from check_packets import centered, dyadic


def sample(n, h, u, real):
    m = 2**n
    if real:
        center = (u*m).__floor__()
        width = max(1, m//2**h)
        for v in range(center-width, center+width+2):
            if v % 2 and abs(F(v, m)-u) <= F(1, 2**h):
                yield v
    else:
        start = (int(u)*m) % 3**h
        start += ((-m//2-start)//3**h)*3**h
        for v in range(start, m//2+1, 3**h):
            if v % 2 and -m//2 < v:
                yield v


def check(n, h, u, real):
    l = 2*(h//8)
    residues = list(sample(n, h, u, real))
    assert len(residues) >= 2
    for j in range(l+1):
        m = 2**(n-l)
        assert len({(v*pow(3, -j, m)) % m for v in residues}) == len(residues)
    for v in residues[:4]:
        x = F(v, 2**n)
        for grades in product(range(3), repeat=l//2):
            xi, r = x, 0
            for i, g in enumerate(grades):
                nxt = centered(dyadic(4*xi/3**g))
                label = 3**g*nxt-4*xi
                assert label.denominator == 1 and abs(label) <= 7
                r += g
                xi = nxt
                d = F(4**(i+1), 3**r)*(x-u)
                if real:
                    candidate = u.denominator*3**r*(xi-d)
                    assert candidate.denominator == 1 and candidate % 3
                    assert abs(xi-d) <= F(1, 2)+F(2**l, 2**h)
                else:
                    assert (d-xi).denominator == 1
    return len(residues)


def main():
    count = 0
    for h in (8, 16, 24, 32):
        for u in (F(-1, 3), F(2, 9), F(4, 27)):
            count += check(h+5, h, u, True)
        for u in (-7, 1, 5):
            count += check((3**h).bit_length()+5, h, u, False)
    print(f"checked {count} residues through depth 32 and sampled lifts")


if __name__ == "__main__":
    main()

