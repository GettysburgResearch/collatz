"""Finite search for a translated last-axis fibre at a fixed normal cutoff."""

from collections import Counter
from decimal import Decimal, localcontext
from itertools import product

from checks import check, digit_support, shortcut


def cutoff(n, z=2):
    with localcontext() as ctx:
        ctx.prec = 60
        L = 4*n * Decimal(2).ln()
        nu = Decimal(2).ln() - Decimal(3).ln()/2
        sigma = Decimal(3).ln() / (2 * nu * nu.sqrt())
        deadline = L/nu + z * sigma * L.sqrt()
        check(Decimal("1e-40") < deadline - int(deadline)
              < 1 - Decimal("1e-40"), "clock away from boundary")
        return int(deadline)


def reaches(v, limit):
    for _ in range(limit):
        if v == 1:
            return True
        v = shortcut(v)
    return v == 1


def study(n, fill):
    limit = cutoff(n)
    multipliers = Counter(x*y*z for x, y, z in product(
        *(digit_support(n, axis, fill) for axis in (1, 2, 3))))
    masks = [digit_support(n, 0, f) for f in (0, 1)]
    ordinary = adaptive = 0
    for a, mass in multipliers.items():
        for shift, selector in product(range(32), (0, 1)):
            if all(reaches(a*v + shift, limit) for v in masks[selector]):
                if shift == 0 and selector == 0:
                    ordinary += mass
                adaptive += mass
                break
    return limit, len(masks[0]), sum(multipliers.values()), ordinary, adaptive


if __name__ == "__main__":
    print("n fill limit completions multiplier_tuples fixed_clean adaptive_clean")
    for n in (14, 21, 26):
        for fill in (0, 1):
            print(n, fill, *study(n, fill), flush=True)
