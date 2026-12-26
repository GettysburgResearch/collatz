"""Direct rational checks for WeightedDisplacement.md (Python 3.9+)."""

from fractions import Fraction as Rat
from itertools import product
from math import ceil


def trajectory(y, p):
    row = [Rat(y)]
    bits = []
    for _ in range(p):
        assert row[-1].denominator % 2
        bit = row[-1].numerator % 2
        bits.append(bit)
        row.append((3**bit*row[-1]+bit)/2)
    return row, tuple(bits)


def offset(word):
    c = 0
    for i, bit in enumerate(word):
        c = 3**bit*c + (bit << i)
    return c


def direct(p, k, r, h):
    out = set()
    for word in product((0, 1), repeat=p):
        z = (h << p)-3**r*offset(word)
        u, rem = divmod(z, 3**(r+sum(word))-(1 << (k+p)))
        if rem == 0 and u > 0:
            assert trajectory(u, p)[1] == word
            out.add(u)
    return out


def trials(D, Dbeta, i, U):
    for q0 in range(i+1):
        a = ((3**q0)*pow(2, -i, abs(D))*Dbeta) % abs(D)
        for j in range(-ceil(U)-1, ceil(U)+2):
            y = Rat(a+j*abs(D), D)
            if abs(y) <= U:
                yield y


def close(p, k, r, h, word):
    out = set()
    assert len(word) == k and sum(word) == r
    n = p+k
    for q in range(p+1):
        D = (1 << n)-3**(r+q)
        Dbeta = (h+offset(word)) << p
        ratio = Rat(3**(r+q), 1 << n)
        U = Rat(n, 2)/(1-min(ratio, 1/ratio))
        for i in range(n):
            for y in trials(D, Dbeta, i, U):
                row, bits = trajectory(y, n)
                if row[-1] != y or sum(bits) != r+q:
                    continue
                rotated = bits[n-i:] + bits[:n-i]
                if rotated[p:] != word:
                    continue
                u = row[n-i]-Rat(Dbeta, D)
                if u.denominator == 1 and u > 0:
                    out.add(int(u))
    return out


def imbalanced(p, k, r, h):
    out = set()
    for q in range(p+1):
        D = (1 << (k+p))-3**(q+r)
        Dbeta = h << p
        ratio = Rat(1 << (k+p), 3**(q+r))
        U = Rat(p, 2)*(1+1/abs(1-ratio))
        for i in range(p+1):
            for y in trials(D, Dbeta, i, U):
                v = trajectory(y, p-i)[0][-1]*Rat(3**r, 1 << k)
                u = v-Rat(Dbeta, D)
                if u.denominator == 1 and u > 0:
                    end = trajectory(u, p)[0][-1]
                    if 3**r*end-(1 << k)*u == h:
                        out.add(int(u))
    return out


def main():
    closures = comparisons = 0
    for p, k, r in [(2, 2, 1), (3, 1, 1), (4, 1, 0), (2, 3, 2),
                    (2, 0, 3), (4, 0, 2), (3, 5, 7)]:
        x = 3*p+2*r+1
        h0 = 3**r*int(trajectory(x, p)[0][-1])-(1 << k)*x
        for h in sorted({-5, 0, 1, h0}):
            expected = direct(p, k, r, h)
            if h == h0:
                assert x in expected
            assert imbalanced(p, k, r, h) == expected
            comparisons += 1
            for word in product((0, 1), repeat=k):
                if sum(word) == r:
                    assert close(p, k, r, h, word) == expected
                    closures += 1
    print(f"checked {comparisons} weighted fibers and {closures} closing-word tests")


if __name__ == "__main__":
    main()
