"""Exact all-launch minimum at selected finite odd depths. Standard library."""
from fractions import Fraction
from itertools import count


def numerator(y, q):
    """3**q times the corrected height after q next-odd steps."""
    z, clock = y, 0
    for j in range(q):
        if z == 1:
            return 1 << (clock + 2 * (q-j))
        w = 3*z + 1
        a = (w & -w).bit_length() - 1
        z = w >> a
        clock += a
    return z << clock


def minimum(q):
    if q < 0:
        raise ValueError("depth must be nonnegative")
    den = 3**q
    best, launch = numerator(1, q), 1
    for y in count(3, 2):
        if y*den >= best:  # Every later start has H_q(x) >= x >= y.
            return launch, Fraction(best, den), y
        num = numerator(y, q)
        if num < best:
            best, launch = num, y


def main():
    # Independent additive formula for the small numerators.
    for y in range(1, 256, 2):
        z, h, clock = y, y, 0
        for q in range(26):
            if numerator(y, q) != h:
                raise ValueError((y, q))
            h = 3*h + (1 << clock)
            z = 3*z + 1
            while not z % 2:
                z //= 2
                clock += 1
    print("depth,first_minimizer,B_q,first_untested_odd")
    previous = 0
    for q in (0, 10, 25, 50, 75, 100, 125, 150):
        y, value, next_odd = minimum(q)
        if not previous <= value <= next_odd or value < y:
            raise ValueError((q, y, value))
        print(q, y, value, next_odd, sep=",")
        previous = value


if __name__ == "__main__":
    main()
