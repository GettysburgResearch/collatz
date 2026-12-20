"""Exact small bucket checks for HEIGHT.md. No floating-point logarithms."""
from fractions import Fraction
from itertools import combinations, product
from math import lcm, prod

from check_denominators import prime_layers, step


if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def blocks(x, n):
    pos, odds = [x], [0]
    for _ in range(10*n):
        odds.append(odds[-1]+(pos[-1] & 1))
        pos.append(step(pos[-1]))
    points = {}
    for s in range(2*n, 4*n+1, 2):
        for e in range(8*n, 10*n+1, 2):
            t, q = e-s, odds[e]-odds[s]
            z = Fraction((pos[e] << t)-3**q*pos[s], (1 << t)-3**q)
            if z.denominator > 1:
                points.setdefault((t, q), z)
    return tuple(points.values())


def height(z):
    return max(abs(z.numerator), z.denominator)


def trial(points):
    keys = range(len(points))
    owner = {}
    for i, z in enumerate(points):
        for p, pe in prime_layers(z.denominator):
            owner[p] = max(owner.get(p, (1, -1)), (pe, i))
    # Matrix entries are 2 raised to the corresponding A_ij in the proof.
    a = [[1 for _ in keys] for _ in keys]
    for i, z in enumerate(points):
        for number in (abs(z.numerator), z.denominator):
            for p, _ in prime_layers(number):
                if p in owner:
                    a[i][owner[p][1]] *= p
        assert prod(a[i]) <= height(z)**2
    assert prod(a[i][i] for i in keys) == lcm(*(z.denominator for z in points))
    # Brute force for tiny examples, with at most five rows for the exponent test.
    for size in range(min(len(points), 5), 0, -1):
        for chosen in combinations(keys, size):
            ratios = [Fraction(a[i][i], prod(a[i][j] for j in chosen if j != i))
                      for i in chosen]
            if min(ratios) <= 1:
                continue
            for exponents in product((-1, 0, 1), repeat=size):
                lower = prod(r**abs(e) for r, e in zip(ratios, exponents))
                for family in (points, [Fraction(z.denominator) for z in points]):
                    z = prod(family[i]**e for i, e in zip(chosen, exponents))
                    assert height(z)**2 >= lower
            return size, 2*3**size
    assert not points
    return 0, 0


if __name__ == "__main__":
    results = [trial(blocks(x, n)) for n in (1, 2) for x in range(1, 65)]
    print("Bucket checks", len(results), "largest subset checked",
          max(r for r, _ in results), "signed products", sum(k for _, k in results))
