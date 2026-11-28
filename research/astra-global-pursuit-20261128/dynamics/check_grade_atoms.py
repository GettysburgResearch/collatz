"""Exact cyclic rational recursion and bounded one-trit maximization."""

from fractions import Fraction
import json

from check_growing_blocks import require


def odd_step(x):
    n = 3 * x + 1
    return n // (n & -n)


def new_atoms(old):
    modulus = len(old) * 3
    period = 2 * len(old)
    units = [1]
    for _ in range(1, period):
        units.append(2 * units[-1] % modulus)
    require(len(set(units)) == period and 2 * units[-1] % modulus == 1,
            'unit circle')
    data = [3*old[(r-1)//3]/2 if r % 3 == 1 else 0
            for r in units[1:] + units[:1]]
    first = sum(Fraction(b, 1 << i) for i, b in enumerate(data))
    first /= 1 - Fraction(1, 1 << period)
    result = [Fraction(0)] * modulus
    current = first
    for r, b in zip(reversed(units), reversed(data)):
        current = b + current / 2
        result[r] = current
    require(current == first and sum(result) == modulus, 'periodic normalized law')
    return result


def direct(old, y):
    modulus = 3*len(old)
    period = 2*len(old)
    z = y
    total = Fraction(0)
    for e in range(1, period + 1):
        z = 2*z % modulus
        if z % 3 == 1:
            total += Fraction(3, 1 << e) * old[(z-1)//3]
    return total / (1 - Fraction(1, 1 << period))


def no_short_period(y, m):
    cur = y
    for _ in range(m):
        cur = odd_step(cur)
        if cur == y:
            return False
    return True


def main():
    old = [Fraction(1)]
    checks = 0
    witnesses = {}
    for depth in range(1, 7):
        atoms = new_atoms(old)
        interval = range(len(atoms)) if depth <= 4 else range(0, len(atoms), 17)
        for y in interval:
            require(atoms[y] == direct(old, y), 'independent geometric branch sum')
            checks += 1
        m = depth - 1
        if m:
            samples = [(max(Fraction(0), (atoms[y]-old[y % len(old)])/y), y)
                       for y in range(1, (1 << m) + 1, 2) if no_short_period(y, depth)]
            best = max((s for s, _ in samples), default=Fraction(0))
            witnesses[m] = [y for s, y in samples if s == best and best]
        old = atoms
    print(json.dumps({'independent_geometric_checks': checks,
                      'positive_maximizers_by_depth': witnesses}, sort_keys=True))


if __name__ == '__main__':
    main()
