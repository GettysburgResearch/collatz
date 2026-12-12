"""Exact certificate for CROSSOVER §5. No assertions or floats."""

from fractions import Fraction as F
from math import factorial


def check():
    if not 2**15849 < 3**10000 < 2**15860:
        raise ValueError("log interval")
    a = F(83, 100)
    mean_bound = a - a**3 / 6 + a**5 / 40 - a**7 / 336
    if not mean_bound**2 > F(293, 1000)**2 * F(44, 7):
        raise ValueError("normal CDF")
    margins = []
    for j in range(31):
        lo, hi = F(j, 4), F(j + 1, 4)
        d = F(185, 1000) * hi
        r = max(1, F(631, 1000) * hi)
        v = a**2 / 2 * max(1, hi / 4)**2
        e = sum((-v)**i / factorial(i) for i in range(12))
        upper2 = a**4 / 9 * (1 + d) * (1 - F(13, 100) * lo)**4
        lower2 = (1 - d / 2) * e**2 / (6 * r**2)
        if e <= 0 or lower2 <= upper2:
            raise ValueError((j, e, lower2, upper2))
        margins.append(lower2 / upper2)
    print("cone intervals", len(margins),
          "minimum squared ratio in thousandths, rounded down",
          (1000 * min(margins)) // 1)


if __name__ == "__main__":
    check()
