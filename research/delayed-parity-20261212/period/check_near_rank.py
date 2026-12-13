"""Integer certificate for the short Fourier means in NEAR_RANK.md."""
from collections import Counter
from itertools import product
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "cycles"))
from check_wiener import SCALE, root
from check_period import HI, LO, DIGITS, CLOCKS, log_up, return_words, apply

SUB = 64
OUTPUT_SCALE = 10**10
LAMS = (F(25, 54), F(17, 40))
GAMMA = (LO, HI)


def roots(n):
    a, b = root(n)
    x, y = SCALE, 0
    data = []
    for _ in range(n):
        data.append((x, y))
        x, y = (a*x-b*y)//SCALE, (a*y+b*x)//SCALE
    assert 10*n < SCALE
    return data


def fft(data, omega):
    m = len(data)
    if m == 1:
        return data
    n = len(omega)
    r = 2 if m % 2 == 0 else 3
    assert n % m == 0 and m % r == 0
    parts = [fft(data[i::r], omega) for i in range(r)]
    result = []
    for k in range(m):
        j = k % (m//r)
        u, v = parts[0][j]
        u *= SCALE
        v *= SCALE
        for i in range(1, r):
            a, b = omega[i*k*(n//m) % n]
            x, y = parts[i][j]
            u += a*x-b*y
            v += a*y+b*x
        result.append((u//(r*SCALE), v//(r*SCALE)))
    return result


def folded(block):
    h = sum(block)
    q = 3**h
    n = SUB*q
    omega = roots(n)
    exps = [0]
    wind = 0
    for t in block:
        exps = [3**t*a+2**wind*d for a in exps
                for d in ((0, 1) if t == 1 else (0, 2, 5))]
        wind += t+1
    width = len(exps)
    mean = F(sum(exps), width)
    error = 5*sum((a-mean)**2 for a in exps)/(n*n)
    samples = []
    for i in range(n):
        u = v = 0
        for a in exps:
            x, y = omega[i*a % n]
            u += x
            v += y
        samples.append((isqrt(u*u+v*v), 0))
    transform = fft(samples, omega)
    # Euclidean errors for the samples and normalized radix steps.
    assert SUB == 2**6
    units = (1+h+6)*(2+(width+1)*10*n)
    assert units < SCALE
    a = [0]*q
    for j, (x, y) in enumerate(transform):
        a[j % q] += isqrt(x*x+y*y) + 1 + units
    rho = [F(max(x, a[-i]), SCALE) for i, x in enumerate(a)]
    rho[0] += error + F(1, 10**7)
    print("Block", block, "dc bound", float(rho[0]), "error", float(error))
    return rho


def upward(a, exp):
    # OUTPUT_SCALE * a**exp, rounded up.
    p, q = exp.numerator, exp.denominator
    lhs = a.numerator**p * OUTPUT_SCALE**q
    rhs = a.denominator**p
    low = 0
    high = 1
    while high**q * rhs < lhs:
        high *= 2
    while high > low+1:
        mid = (low+high)//2
        if mid**q * rhs < lhs:
            low = mid
        else:
            high = mid
    return high


def convolution(a, power):
    base = ((sum(a)**power).bit_length()+7)//8
    q = len(a)
    x = int.from_bytes(b"".join(t.to_bytes(base, "little") for t in a), "little")
    y = (x**power).to_bytes(base*power*q, "little")
    result = [0]*q
    for i in range(power*q):
        result[i % q] += int.from_bytes(y[base*i:base*(i+1)], "little")
    assert sum(result) == sum(a)**power
    return result


def first(rho, lam):
    z = F(5, 6)/lam
    weights = [upward(a, z) for a in rho]
    c = convolution(weights, 3)
    return log_up(F(sum(x*x for x in c), OUTPUT_SCALE**6))


def second(lam):
    z = F(3, 4)/lam
    op = {}
    for c, size in [("T", 2), ("R", 3)]:
        weight = upward(F(1, size), z)
        b, m = CLOCKS[c]
        hist = Counter()
        for v in product((0, *DIGITS[c]), repeat=4):
            nz = sum(x != 0 for x in v)
            hist[sum(v)] += weight**nz * OUTPUT_SCALE**(4-nz)
        rows = []
        for i in range(13):
            row = Counter()
            for d, mass in hist.items():
                j, r = divmod(b*i+d, m)
                if r == 0:
                    row[abs(j) if abs(j) <= 12 else 0] += mass
            rows.append(list(row.items()))
        op[c] = rows
    words = return_words()
    test = apply([1]*13, words[-1], op)
    e = []
    for w in words:
        v = apply(test, w, op)
        ratio = max(F(b, a) for a, b in zip(test, v) if a)
        assert all(b <= ratio*a for a, b in zip(test, v))
        e.append(log_up((2**32*ratio)/OUTPUT_SCALE**(4*len(w)))-32)
    return e


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    a = folded([2, 1, 2])
    b = folded([2, 2, 1, 2])
    for lam in LAMS:
        s, t = first(a, lam), first(b, lam)
        u, v = second(lam)
        print("Length exponent", 1-lam, "moment log bounds", s, t, u, v)
        for g in GAMMA:
            alpha = lam*((7*g-11)*s+(8-5*g)*t)/(5*g)
            beta = ((2-g)*HI+2*g-3 + lam*((65-41*g)*u+(12*g-19)*v)/3)/g
            print("Rates", float(alpha), float(beta))
            if lam == F(25, 54):
                assert alpha < F(2304, 10000) and beta < F(594, 1000)
                assert F(2304, 10000)*2 + F(2, 1000) < lam
                assert F(594, 1000) < 1-lam*F(7, 8)
            else:
                assert lam == F(17, 40)
                assert alpha < F(2229, 10000) and beta < F(5747, 10000)
                assert F(5747, 10000) < 1-lam


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
