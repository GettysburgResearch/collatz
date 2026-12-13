"""Integer certificate for recursive projection and short Fourier means.

The root/FFT bounds adapt check_wiener.py and check_near_rank.py at
9f319648d10ae47dd28d0f8ab412c23b3dcf254a (GettysburgResearch/collatz).
Run python3 -B check_projection.py with assertions enabled.
"""
from collections import Counter
from fractions import Fraction as F
from math import factorial, isqrt

LAM = F(43565, 100000)
FIRST = (541, 523, 491, 434, 315)
SECOND = (352, 353, 346, 326, 264)
SUB = 256
SCALE = 10**23
PREC = 1 << 70
STEPS = 36


def root(n):
    def a(d, size):
        return sum(F((-1)**j, (2*j+1)*d**(2*j+1)) for j in range(size))
    lo = 16*a(5, 22)-4*a(239, 9)
    hi = 16*a(5, 23)-4*a(239, 8)
    assert 0 < lo < hi and hi**2 < 10
    x, y = 2*lo/n, 2*hi/n
    assert y < F(1, 1000)
    result = []
    for h in range(2):
        v = sum((-1)**j*x**(2*j+h)/factorial(2*j+h) for j in range(5))
        z = int(v*SCALE)
        assert abs(v*SCALE-z) + SCALE*(y-x+x**(10+h)/factorial(10+h)) < 2
        result.append(z)
    return result


def roots(n):
    a, b = root(n)
    x, y = SCALE, 0
    table = []
    assert 10*n < SCALE
    for _ in range(n):
        table.append((x, y))
        x, y = (a*x-b*y)//SCALE, (b*x+a*y)//SCALE
    return table


def fft(data, table):
    n, m = len(table), len(data)
    if m == 1:
        return data
    radix = 2 if m % 2 == 0 else 3
    assert n % m == 0 and m % radix == 0
    parts = [fft(data[i::radix], table) for i in range(radix)]
    out = []
    for k in range(m):
        j = k % (m//radix)
        u, v = parts[0][j]
        u, v = u*SCALE, v*SCALE
        for i in range(1, radix):
            x, y = parts[i][j]
            a, b = table[(i*k*(n//m)) % n]
            u, v = u+x*a-y*b, v+x*b+y*a
        out.append((u//(radix*SCALE), v//(radix*SCALE)))
    return out


def block_masks(block):
    h = sum(block)
    q = 3**h
    n = SUB*q
    assert SUB == 2**8
    table = roots(n)
    exps, wind = [0], 0
    for t in block:
        digits = (0, 1) if t == 1 else (0, 2, 5)
        exps = [3**t*x+2**wind*d for x in exps for d in digits]
        wind += t+1
    assert len({a % q for a in exps}) == len(exps)
    center = F(sum(exps), len(exps))
    error = 5*sum((x-center)**2 for x in exps)/(n*n)
    samples = []
    for i in range(n):
        u = v = 0
        for a in exps:
            x, y = table[(i*a) % n]
            u, v = u+x, v+y
        samples.append((isqrt(u*u+v*v), 0))
    transform = fft(samples, table)
    units = (1+h+8)*(2+(len(exps)+1)*10*n)
    assert units < SCALE
    accum = [0]*q
    for j, (x, y) in enumerate(transform):
        accum[j % q] += isqrt(x*x+y*y)+1+units
    rho = [F(max(x, accum[-i]), SCALE) for i, x in enumerate(accum)]
    rho[0] += error+F(1, 10**8)
    pairs = Counter((x-y) % q for x in exps for y in exps)
    return rho, [F(pairs[j]) for j in range(q)]


def ceiling(x):
    return -(-x.numerator//x.denominator)


def log_up(x):
    """Upper bound in bits by squaring on [1,2) with upward rounding."""
    assert x > 0
    n = x.numerator.bit_length()-x.denominator.bit_length()
    if x < F(2)**n:
        n -= 1
    y = ceiling(x*PREC/F(2)**n)
    assert PREC <= y <= 2*PREC
    for _ in range(STEPS):
        y = -(-(y*y)//PREC)
        bit = int(y >= 2*PREC)
        n = 2*n+bit
        if bit:
            y = (y+1)//2
        assert PREC <= y <= 2*PREC
    return F(n+1, 1 << STEPS)


def power_up(x, e):
    """Return an integer >= PREC*x**e for x in [0,1] and e positive."""
    assert 0 <= x <= 1 and e > 0
    z = int(e*(1 << STEPS))
    base = ceiling(x*PREC)
    result = PREC
    for _ in range(z >> STEPS):
        result = -(-(result*base)//PREC)
    for j in range(STEPS-1, -1, -1):
        if base:
            base = isqrt(base*PREC-1)+1
        if (z >> j) & 1:
            result = -(-(result*base)//PREC)
    return result


def convolve(a):
    """Exact convolution by packing nonnegative coefficients without carries."""
    q = len(a)
    width = ((sum(a)**2).bit_length()+7)//8
    packed = int.from_bytes(b''.join(x.to_bytes(width, 'little') for x in a), 'little')
    raw = (packed**2).to_bytes(2*width*q, 'little')
    out = [0]*q
    for i in range(2*q):
        out[i % q] += int.from_bytes(raw[i*width:(i+1)*width], 'little')
    assert sum(out) == sum(a)**2
    return out


def bound(letters, stages, lam=LAM):
    """Recursive log cost of a block in bits."""
    f, price, size = letters, F(0), F(1)
    for step in stages:
        u = F(step, 1000)
        t = 2*lam/(1+u)
        assert 0 < t < 1 and 0 < u < 1
        top = max(f)
        price += size*log_up(top)
        assert all(f[i] == f[-i] for i in range(len(f)))
        a = [power_up(x/top, 1/t) for x in f]
        f = [F(y, PREC**2) for y in convolve(a)]
        size *= t/2
        lam = u
    top = max(f)
    q = F(sum(power_up(x/top, 1/lam) for x in f), PREC)
    return price + size*(log_up(top)+lam*log_up(q))


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    gamma = (F(1584962, 10**6), F(1584963, 10**6))
    costs = []
    for word in ((2, 2, 1), (2, 2, 1, 2)):
        a, b = block_masks(word)
        row = [bound(a, FIRST), bound(b, SECOND)]
        print("Block", word, "log costs", *(float(z) for z in row), flush=True)
        costs.append(row)
    for g in gamma:
        estimates = [((7*g-11)*a+(8-5*g)*b)/g for a, b in zip(*costs)]
        print("At", g, "first and second rates", *(float(z) for z in estimates))
        alpha, beta = estimates
        assert alpha < F(21782, 100000) < LAM/2
        assert beta < F(5642, 10000) < 1-LAM


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    verify()
