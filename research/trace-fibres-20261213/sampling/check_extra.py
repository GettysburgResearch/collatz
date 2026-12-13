"""Replay the finite assertions of Extra.lean at small numerator bounds."""

from fractions import Fraction


def landing(depth, numerator):
    """Shortcut iteration on reduced fractions until the first odd integer."""
    x = Fraction(numerator, 3**depth)
    while x.denominator != 1 or x.numerator % 2 == 0:
        x = (3*x+1)/2 if x.numerator % 2 else x/2
    return x.numerator


def odd(a):
    return a // (a & -a)


def table(depth, numerator):
    """The denominator recursion defining mark in Extra.lean."""
    while depth > 0:
        depth -= 1
        if numerator % 3:
            numerator = (odd(numerator) + 3**depth) // 2
        else:
            numerator //= 3
    return odd(numerator)


def tests(y):
    z = odd(3*y + 1)
    return int(y == 1), int(z == 1), int(y <= 11), y % 17


def check():
    nmax = 4096
    checked = 0
    for d in range(9):
        row = [0]
        for a in range(1, nmax + 1):
            y = landing(d, a)
            if y != table(d, a):
                raise AssertionError((d, a, y))
            row.append(y)
            checked += 1
        if d:
            sums = [[0] for _ in range(4)]
            signed = [0]*4
            for n in range(1, nmax + 1):
                for k, value in enumerate(tests(row[n])):
                    sums[k].append(sums[k][-1] + value)
                    signed[k] += (3*int(n % 3 == 0)-1)*value
                    if signed[k] != 3*last[k][n//3] - sums[k][-1]:
                        raise AssertionError(("trit", d, n, k))
                    if k < 3 and n % 2 == 0:
                        err = sums[k][n] - sums[k][n//2] - last[k][n//2]
                        if abs(err) > n//(3**d) + (3**(d-1))//2:
                            raise AssertionError(("recurrence", d, n, k))
            last = sums
        else:
            last = [[0] for _ in range(4)]
            for y in row[1:]:
                for sums, value in zip(last, tests(y)):
                    sums.append(sums[-1] + value)
    print(checked, "landings,", 8*nmax*4, "signed tests,",
          8*(nmax//2)*3, "recurrence bounds")


if __name__ == "__main__":
    check()
