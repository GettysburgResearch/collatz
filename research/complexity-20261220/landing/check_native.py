"""Exact free-input Walsh degree and covariance checks for parity at time n."""
import argparse
from fractions import Fraction
from math import log2, sqrt

from check_binary_law import transform


def sign(x, n):
    for _ in range(n):
        x = (3*x + 1)//2 if x & 1 else x//2
    return 1-2*(x & 1)


def check(n, slice_bits, exponent=0, offset=0):
    bits = n+1-slice_bits
    start = (1 << (n-1)) if slice_bits else 0
    m = 1 << bits
    slope = 3**exponent
    f = [sign((start+x)*slope+offset, n) for x in range(m)]
    w = [a*a for a in transform(f)]
    assert sum(w) == m*m
    if not slice_bits:
        assert sum(w[:1 << n]) == 0
    if n <= 11:
        correlations = transform(w)
        for j, c in enumerate(correlations):
            if j.bit_count() <= 2:
                assert c == m*sum(v*f[x ^ j] for x, v in enumerate(f))
        mean = sum(correlations[1 << j] for j in range(bits))
        assert mean == sum((bits-2*j.bit_count())*v for j, v in enumerate(w))
    mean = Fraction(sum(j.bit_count()*v for j, v in enumerate(w)), m*m*n)
    left = Fraction(sum(v for j, v in enumerate(w)
                        if 3*j.bit_count() <= n), m*m)
    right = Fraction(sum(v for j, v in enumerate(w)
                         if 2*j.bit_count() > n), m*m)
    return float(mean), float(left), float(right)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--depth", type=int, default=13)
    args = p.parse_args()
    print(" n     full                    n-bit slice               slope 3^n")
    print("       mean     <=1/3   >1/2   mean     <=1/3   >1/2      mean")
    for n in range(3, args.depth+1):
        a = check(n, 0)
        b = check(n, 2)
        c = check(n, 2, n, n+7)
        print(f"{n:2}   {a[0]:.6f} {a[1]:.5f} {a[2]:.5f} "
              f"{b[0]:.6f} {b[1]:.5f} {b[2]:.5f}   {c[0]:.6f}")
    gamma = log2(3)
    print("Proposed lower edge and mean for unscaled inputs:",
          gamma/4, sqrt(gamma/2)/2)


if __name__ == "__main__":
    main()
