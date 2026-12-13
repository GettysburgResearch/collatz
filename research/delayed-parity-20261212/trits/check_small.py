"""Physical classes and a finite instance of label thinning."""

from fractions import Fraction
from itertools import product


def require(ok):
    if not ok:
        raise AssertionError("small-class check failed")


def word(n, x):
    grade, u = 0, 0
    for j in range(n):
        e = x % 2
        x = (3**e*x+e)//2
        grade += e
        u = 3**e*u+e*2**j
    return grade, u


def classes():
    cases = masks = 0
    for n in range(1, 7):
        mod = 2**n
        words = [word(n, i) for i in range(mod)]
        for x, z in product((Fraction(), Fraction(3, 7), Fraction(17, 19)), (-1, 0, 7)):
            arms = {}
            for d in range(-n, n+1):
                factor = Fraction(3)**d
                h = (-(factor*x // 1) if d >= 0
                     else Fraction(-z % 3**(-d), 3**(-d)))
                arms[d] = h
            for i, (q, u) in enumerate(words):
                found = set()
                direct = {q-r for r, v in words
                          if 0 <= 3**q*x+u-v < 3**r
                          and (3**q*z+u-v) % 3**r == 0}
                for d, h in arms.items():
                    y = Fraction(3)**d * i + h
                    r, v = words[y.numerator*pow(y.denominator, -1, mod) % mod]
                    if r + d == q and 3**r*h + v == u:
                        found.add(d)
                require(direct == found and 0 in found)
                cases += 1
                if n <= 4:
                    occupied = sum(1 << (d+n) for d in found)
                    blanks = sum(not (mask & occupied) for mask in range(2*mod**2))
                    require(blanks * 2**len(direct) == 2*mod**2)
                    masks += 2*mod**2
    return cases, masks


if __name__ == "__main__":
    print("physical classes and thinning masks", classes())
