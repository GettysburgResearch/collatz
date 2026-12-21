"""Exact orthogonal decomposition and resampling checks on integer trit grids."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
import argparse


def landing(u, n):
    """Odd rational u/3**n, with the canonical odd representative for u."""
    m = 3**n
    a = u if u % 2 else u + m
    assert 0 < a < 2*m and a % 3 and a % 2
    for _ in range(n):
        m //= 3
        a += m
        a //= a & -a
    return a


def miss(a, n):
    for _ in range(n):
        if a == 1:
            return 0
        a = (3*a+1)//2 if a % 2 else a//2
    return int(a != 1)


def addresses(n):
    return [3*h+d for h in range(3**(n-1)) for d in (1, 2)]


def components(f, n):
    """Return exact squared coefficients grouped by support.

    On a trit use three pairwise orthogonal rows (1,1,1), (1,-1,0),
    (1,1,-2), with squared norms 3,2,6. Start with the binary radix.
    """
    data = list(f)
    strides = []
    stride = 1
    for i in range(n):
        radix = 2 if i == 0 else 3
        strides.append((stride, radix))
        for k in range(0, len(data), radix*stride):
            for j in range(k, k+stride):
                a, b = data[j], data[j+stride]
                if radix == 2:
                    data[j] = a+b
                else:
                    c = data[j+2*stride]
                    data[j] = a+b+c
                    data[j+2*stride] = a+b-2*c
                data[j+stride] = a-b
        stride *= radix
    mass = Counter()
    for j, x in enumerate(data):
        if not x:
            continue
        mask, denom = 0, 1
        for i, (s, r) in enumerate(strides):
            row = (j//s) % r
            if row:
                mask |= 1 << i
            denom *= 2 if r == 2 else (3, 2, 6)[row]
        mass[mask] += Fraction(x*x, len(f)*denom)
    return mass


def resample(f, n, mask):
    """Direct conditional expectation over the chosen digits."""
    fibres = Counter()
    size = 1
    for i in range(n):
        if mask & (1 << i):
            size *= 2 if i == 0 else 3
    for addr, val in zip(addresses(n), f):
        for i in range(n):
            if mask & (1 << i):
                addr -= (addr//(3**i) % 3) * 3**i
        fibres[addr] += val
    return Fraction(sum(t*t for t in fibres.values()), len(f)*size)


def check(n, name, f):
    p = Fraction(sum(f), len(f))
    mass = components(f, n)
    assert sum(mass.values()) == p and mass[0] == p*p
    if n <= 8:
        masks = {sum(1 << i for i in s)
                 for d in (1, 2) for s in combinations(range(n), d)}
        masks.update((1 << n) - (1 << k) for k in range(n+1))
        for mask in masks:
            projected = sum(w for s, w in mass.items() if mask & s == 0)
            assert projected == resample(f, n, mask)
    v = p*(1-p)
    if not v:
        return
    def mean(g):
        return sum(g(s)*w for s, w in mass.items() if s) / v
    d = mean(int.bit_count)
    m = mean(int.bit_length)
    err = mean(lambda s: (3*s.bit_count()-2*s.bit_length())**2)
    if n <= 8:
        # Recover these two moments directly from resampling.
        infl = sum(p - resample(f, n, 1 << i) for i in range(n))
        both = sum(p - resample(f, n, 1 << i) - resample(f, n, 1 << j)
                   + resample(f, n, (1 << i) | (1 << j))
                   for i, j in combinations(range(n), 2))
        assert d*v == infl
        assert mean(lambda s: s.bit_count()**2)*v == infl + 2*both
    print(f"{n:2} {name:6} {sum(f):7}/{len(f):7} "
          f"{float(d/n):.6f} {float(m/n):.6f} {float(err/(9*n*n)):.6f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=8)
    args = parser.parse_args()
    print(" n mark       ones/  total    E[D/n]   E[M/n]   E[(D-2M/3)^2/n^2]")
    for n in range(1, args.depth+1):
        y = [landing(u, n) for u in addresses(n)]
        check(n, "equal1", [int(a == 1) for a in y])
        check(n, "miss", [miss(a, n) for a in y])


if __name__ == "__main__":
    main()
