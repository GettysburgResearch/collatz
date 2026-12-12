"""Finite checks of the digit duality in CODES and integer masks in MASKS.

The sweep is tested for all axis orders for explicit nonfield subgroups.
The filter test is a deterministic bound for every rounding of a character
with the indicated order.  These are finite controls, not spectral tests.
"""

from itertools import permutations, product
from math import comb, lcm


def require(ok):
    if not ok:
        raise ValueError("code control failed")


def generate(mods, gens):
    period = lcm(*mods)
    return {tuple(sum(s * row[j] for s, row in zip(scalars, gens)) % m
                  for j, m in enumerate(mods))
            for scalars in product(range(period), repeat=len(gens))}


def dual(mods, gens):
    period = lcm(*mods)
    return {u for u in product(*(range(m) for m in mods))
            if all(sum(x * y * (period // m)
                       for x, y, m in zip(u, row, mods)) % period == 0
                   for row in gens)}


def free(symbols, order, mods, primes):
    """Check that high digits are all free, low digits already forced."""
    chosen = []
    prefixes = {()}
    counts = {}
    for j in order:
        sets = {x: set() for x in prefixes}
        for word in symbols:
            sets[tuple(word[i] for i in chosen)].add(word[j])
        d = len(next(iter(sets.values())))
        k = 0
        while (primes[j] ** k) < d:
            k += 1
        require(primes[j] ** k == d and mods[j] % d == 0)
        counts[j] = k
        mod = mods[j] // d
        for values in sets.values():
            require(len({v % mod for v in values}) == 1)
            require({v // mod for v in values} == set(range(d)))
        chosen.append(j)
        prefixes = {tuple(word[i] for i in chosen) for word in symbols}
    return counts


def check_sweep(factors, gens):
    mods = tuple(p**k for p, k in factors)
    primes = tuple(p for p, k in factors)
    code, check = generate(mods, gens), dual(mods, gens)
    ambient = 1
    for m in mods:
        ambient *= m
    require(len(code) * len(check) == ambient)
    orders = 0
    for order in permutations(range(len(mods))):
        main = free(code, order, mods, primes)
        back = free(check, order[::-1], mods, primes)
        require(all(main[j] + back[j] == k for j, (p, k) in enumerate(factors)))
        orders += 1
    return len(code), len(check), orders


def integer_masks():
    tests = 0
    for degree in range(1, 11):
        for hits in range(41):
            weights = [sum((-1)**i * comb(j, i) for i in range(degree))
                       for j in range(hits)]
            if 0 < hits <= degree:
                require(sum(weights) == 1)
            require(abs(1 - sum(weights)) <= 2**hits)
            tests += 1
    for order in range(2, 500):
        possible = sum(16 * min(j, order - j) <= order for j in range(order))
        require(2 * possible <= order)
        tests += 1
    return tests


if __name__ == "__main__":
    cases = [
        (((2, 2), (2, 3), (2, 1)), ((1, 2, 1), (0, 4, 0))),
        (((3, 1), (3, 2), (3, 3)), ((1, 0, 9), (0, 1, 3))),
        (((2, 2), (3, 2), (2, 1), (3, 1)), ((1, 3, 1, 1), (2, 6, 0, 2))),
        (((2, 2), (2, 3), (2, 1), (2, 2)), ((1, 5, 0, 2), (2, 6, 1, 1))),
    ]
    print("Code size, dual size, sweep orders")
    for case in cases:
        print(check_sweep(*case))
    print("Integer mask checks", integer_masks())
