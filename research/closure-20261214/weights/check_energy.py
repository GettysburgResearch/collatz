"""Exact finite checks for ENERGY. No asymptotic claim is tested."""

from fractions import Fraction as F
from itertools import product

from check_packets import centered, dyadic, intercept


def residue(bits):
    """Inverse coding by shortcut parity, starting with the last bit."""
    n = len(bits)
    x = 0
    for bit in reversed(bits):
        x = ((2*x-bit) * pow(3, -bit, 2**n)) % 2**n
    return x


def check_phases(bits):
    n = len(bits)
    x = residue(bits)
    b, q = intercept(bits[::-1])
    v = 2*(x % 19)-17
    phase = dyadic(-v*b/3**q)
    assert phase == F(v*x, 2**n) % 1

    # Two completions differ by a half-turn at every odd frequency.
    other = residue(bits[:-1]+(1-bits[-1],))
    assert abs(x-other) == 2**(n-1)
    assert (phase+F(bits[-1], 2)) % 1 == (
        F(v*other, 2**n)+F(1-bits[-1], 2)) % 1

    for l in range(n+1):
        t = n-l
        pre, j = intercept(bits[:l][::-1])
        suf, k = intercept(bits[l:][::-1])
        assert (dyadic(-v*pre/(3**j*2**t)) +
                dyadic(-v*suf/3**(j+k))) % 1 == phase

        # Take the alias with a dyadic shift of order 2**l.
        m = -5 if x % 2 else 7
        r = (n+2*x) % (n+1)
        shift = F(v, 2**l)
        assert (shift*x) % 1 == (shift*residue(bits[:l])) % 1
        z = F(m, 2**t)*F(3)**(r-j)
        assert ((shift+F(m*3**r, 2**n))*x) % 1 == (
            shift*x+dyadic(-z*pre)+dyadic(z*residue(bits[l:]))) % 1


def check_path(n, grades, v):
    # Pair clock trajectory under arbitrary pair counts.
    length = len(grades)
    phase = centered(F(v, 2**n))
    x, a, counts = [phase], [], [0]
    for grade in grades:
        phase = centered(dyadic(4*phase/3**grade))
        label = 3**grade*phase-4*x[-1]
        assert label.denominator == 1 and abs(label) <= 7
        counts.append(counts[-1]+grade)
        x.append(phase)
        a.append(int(label))
    assert x[-1] == 0 and a[-1]
    assert v == -sum(F(2)**(n-2*j-2)*3**counts[j]*label
                     for j, label in enumerate(a))
    if n % 2:
        assert a[-1] == -2
    tested = 0
    h = 0
    for end in range(length):
        if a[end] == 0:
            continue
        if end > h:
            # Every complete zero run, including short ones.
            i = (h+end)//2
            l, t = 2*i, n-2*i
            U = -sum(2**(l-2*j-2)*3**counts[j]*a[j]
                     for j in range(i))
            W = 2**t*x[i]
            assert W.denominator == 1 and W.numerator % 2 == 1
            assert W == (3**(counts[end]-counts[i]) *
                         2**(n-2*end)*x[end])
            assert v == 2**t*U+3**counts[i]*W
            if h == 0 or abs(a[h-1]) <= 2:
                s = F(U, 2**l).denominator.bit_length()-1
                assert s == (0 if not h else 2*h-(abs(a[h-1]) == 2))
                assert n <= s+2*t+1
                tested += 1
        h = end+1
    return tested


def main():
    runs = 0
    for n in range(1, 9):
        for bits in product(range(2), repeat=n):
            check_phases(bits)
        for grades in product(range(3), repeat=(n+1)//2):
            for v in range(1-2**(n-1), 2**(n-1)+1):
                if v % 2:
                    runs += check_path(n, grades, v)
    print(f"checked phases through 8 bits and {runs} zero runs")


if __name__ == "__main__":
    main()

