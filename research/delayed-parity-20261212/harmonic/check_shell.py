"""Exact checks for SHELL.md using bounded inverse enumeration."""
from fractions import Fraction
from itertools import combinations

from check_current import require, step


def iterate(x, n):
    for _ in range(n):
        x = step(x)
    return x


def charge(x):
    return ((Fraction(3, 2 * x - 1) if x % 3 == 2 else 0)
            - Fraction(1, 2 * x))


def check_target(target, limit):
    seen = set()
    row = set(target)
    checks = 0
    for n in range(limit + 1):
        inverse = 0
        for x in row:
            z = x
            for _ in range(n):
                require(z not in target)
                z = step(z)
            require(z in target and x not in seen)
            inverse += Fraction(1, x)
        boundary = 0
        for x in target:
            z = step(x)
            for _ in range(n):
                if z in target:
                    break
                z = step(z)
            else:
                boundary += Fraction(1, x)
        require(inverse == boundary + sum(map(charge, seen)))
        checks += 1
        seen.update(row)
        row = ({2 * y for y in row} |
               {(2 * y - 1) // 3 for y in row if y % 3 == 2}) - target
    return checks


def check_shell(top):
    crossings = 0
    identities = 0
    for X in range(2, top + 1):
        m = X.bit_length() - 1
        shell = {z for z in (iterate(x, m) for x in range(1, X))
                 if X <= z < 2 * X}
        identities += check_target(shell, 7)
        for x in range(1, X):
            z = x
            seen = set()
            while z < X and z not in seen:
                seen.add(z)
                z = step(z)
            if z >= X and len(seen) >= m:
                crossings += 1
                require(z in shell and len(seen) < X)
    require(crossings > 0)
    return identities, crossings


if __name__ == '__main__':
    print("Small targets including returns:",
          sum(check_target(set(group), 9)
              for r in [1, 2, 3] for group in combinations(range(1, 10), r)))
    print("Shell identities and eligible crossings:", check_shell(96))
