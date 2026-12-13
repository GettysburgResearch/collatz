"""Exact comparisons of SERIES (1), SERIES (2) and RADIAL (2).

The tail after the finite horizon and all asymptotic claims are untested.
"""

from functools import lru_cache
from itertools import product
from fractions import Fraction as Q


def require(test):
    if not test:
        raise ArithmeticError("record comparison failed")


def step(x):
    return x//2 if x % 2 == 0 else (3*x+1)//2


def from_words(n, stop):
    """Geometric expansion at zero of the rational functions."""
    row = [0]*(stop+1)
    residue = Q()
    for word in product((0, 1), repeat=n):
        q = d = peak = a = h = 0
        for i, bit in enumerate(word):
            q += bit
            d = d*3**bit + bit*2**i
            score = 11*(i+1)-20*q
            if score > peak:
                peak, a, h = score, q, d
        c = 1+(-d*pow(3, -q, 2**n)-1) % 2**n
        y = c
        for bit in word:
            require(y % 2 == bit)
            y = step(y)
        start = 3**a*c+h
        period = 2**n*3**a
        residue += Q(3**a, period)
        for m in range(start, stop+1, period):
            row[m] += 3**a
    require(residue == 1)
    return row


def forward(n, stop):
    row = [0]*(stop+1)
    for x in range(1, stop+1):
        y, score, peak, b, m, w = x, 0, 0, 1, x, 1
        for i in range(n):
            if y % 2:
                score -= 9
                b *= 3
            else:
                score += 11
            y = step(y)
            if score > peak:
                peak, m, w = score, 2**(i+1)*y, b
        require(m >= x*w)
        if m <= stop:
            row[m] += w
    return row


@lru_cache(maxsize=None)
def inverse(t, y, score=0):
    """Read backwards. All nonempty suffixes must have positive score."""
    if not t:
        return 1
    v = inverse(t-1, 2*y, score+11)
    if y % 3 == 2 and score > 9:
        v += 3*inverse(t-1, (2*y-1)//3, score-9)
    return v


def root(d, y):
    grade = 0
    for j in range(1, d+1):
        grade += y % 2
        if 20*grade < 11*j:
            return False
        y = step(y)
    return True


def backward(n, stop):
    row = [0]*(stop+1)
    for t in range(n+1):
        for y in range(1, stop//2**t+1):
            if root(n-t, y):
                row[2**t*y] += inverse(t, y)
    return row


if __name__ == "__main__":
    stop = 4096
    for n in range(14):
        a = from_words(n, stop)
        require(a == forward(n, stop) == backward(n, stop))
    print("Geometric series and residue terms", 2**14-1)
    print("Coefficients checked by three constructions", 14*stop)
    print("Positive coefficients at last depth", sum(x > 0 for x in a))
