"""Integer checks of the filter examples and order bound in FILTERS.md."""
from itertools import product
from math import gcd


def check_signs(n):
    for word in product((-1, 1), repeat=n):
        diff_zero = all(x == word[k-2] for k, x in enumerate(word))
        alt_zero = all(x == -word[k-1] for k, x in enumerate(word))
        assert diff_zero == (alt_zero or len(set(word)) == 1)


def check_order(d):
    n = d
    omega = 0
    for p in range(2, d+1):
        if n == 1:
            break
        if n % p == 0:
            omega += 1
            while n % p == 0:
                n //= p
    residues = [j for j in range(d) if gcd(j, d) == 1]
    phi = len(residues)
    assert 30*phi**2 >= d*4**omega
    gaps = [v-u for u, v in zip(residues, residues[1:]+[d+residues[0]])]
    assert max(gaps)*phi <= d*2**omega


if __name__ == "__main__":
    for n in range(2, 13):
        check_signs(n)
    for d in range(1, 1001):
        check_order(d)
    print("Alternating filters and order bounds passed.")

