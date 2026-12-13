"""Finite checks for LISTS. Projection uses complex doubles, codes are exact."""

from cmath import exp, pi
from fractions import Fraction
from functools import lru_cache
from itertools import product


def need(test):
    if not test:
        raise ArithmeticError("conditional list mismatch")


def trajectory(x, length):
    grade = 0
    for _ in range(length):
        if x % 2:
            grade += 1
            x = (3*x+1)//2
        else:
            x //= 2
    return grade, x


def sign(x, length, d=0):
    grade, y = trajectory(x, length)
    return (1j)**((d + grade)**2 + 2*(d + grade)) * (-1)**(y % 2)


def energy(values):
    size = len(values)
    return [abs(sum(v * exp(-2j*pi*h*i/size) for i, v in enumerate(values))/size)**2
            for h in range(size)]


@lru_cache(None)
def law(k, d):
    return energy([sign(x, k, d) for x in range(2 << k)])


def check_projection():
    tested = 0
    for j in range(1, 7):
        for c in (-49, -2, 1, 7, 50):
            sigma = energy([(sign(x+c, j)-sign(x, j))/2 for x in range(2 << j)])
            for k in range(j+1):
                a = j-k
                size = 2 << k
                upper = [0.] * size
                direct = [0.] * size
                for r in range(1 << a):
                    arms = [trajectory(t, a) for t in (r, r+c)]
                    diff = energy([(sign(r+c+(y << a), j) - sign(r+(y << a), j))/2
                                   for y in range(size)])
                    for h in range(size):
                        direct[h] += diff[h]/(1 << a)
                    if arms[0] == arms[1]:
                        continue
                    for d, _ in arms:
                        for h, p in enumerate(law(k, d)):
                            upper[(3**d * h) % size] += p/(2 << a)
                for h in range(size):
                    value = sum(sigma[h::size])
                    need(abs(value - direct[h]) < 1e-10)
                    need(value <= upper[h] + 1e-10)
                    tested += 1
    return tested


def center(x, j):
    x %= 2 << j
    return x if x <= (1 << j) else x - (2 << j)


def check_kraft(n):
    """Kraft for unique descriptions from each initial frequency."""
    count = 0

    @lru_cache(None)
    def alphabet(a, length, start):
        end = a + length
        options = {}
        for d in range(length+1):
            value = start * 3**d
            if center(value, end) == value:
                options[value] = Fraction(1, 2 << length.bit_length())
        good = set(options)
        if length == 1:
            for e, bit in product(range(2), repeat=2):
                value = center(3**e * start + (bit << (a+1)), end)
                if value not in good:
                    options[value] = options.get(value, 0) + Fraction(1, 8)
        else:
            half = length//2
            for middle, wt in alphabet(a, half, start).items():
                for value, cost in alphabet(a+half, half, middle).items():
                    if value not in good:
                        options[value] = options.get(value, 0) + wt*cost/2
        need(sum(options.values()) <= 1)
        for value in options:
            if value not in good:
                need((abs(start) << (2*length+2)) >= (2 << a)
                     or (abs(value) << (2*length+2)) >= (2 << end))
        return options

    for a in range(n):
        for length in (1, 2, 4, 8):
            if a + length > n:
                break
            for h in range(1, 2 << a, 2):
                count += len(alphabet(a, length, center(h, a)))
    return count


if __name__ == "__main__":
    print("Projected energies:", check_projection())
    print("Coded lifts:", check_kraft(10))
