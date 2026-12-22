"""Exact short-word checks, plus explicitly marked floating point diagnostics."""
from cmath import exp
from fractions import Fraction as Fr
from math import pi, sin


def require(condition, where):
    if not condition:
        raise ArithmeticError(where)


def run(x, n, offset=1):
    y, bits, ones = x, 0, 0
    for i in range(n):
        if y % 2:
            bits |= 1 << i
            y = (3*y + offset)//2
            ones += 1
        else:
            y //= 2
    return y, bits, ones


def affine(n, word):
    # Expand the closed formula from the last letter. Do not run T.
    d, p = 0, 1
    for i in reversed(range(n)):
        if word >> i & 1:
            d += (1 << i)*p
            p *= 3
    return d, p


def check_words(n):
    N, q = 1 << n, Fr(8, 9)**n
    sieve = [0]*N
    seen = set()
    finite, periodic = 0, 1/(3*N*N)  # J divided by pi^2
    # Enclose the finite rational trace by multiples of 2^-80.
    scale = 1 << 80
    for w in range(N):
        d, p = affine(n, w)
        v = Fr(d, p)
        r = (-d*pow(p, -1, N)) % N
        require(r not in seen, (n, w, "collision"))
        seen.add(r)
        sieve[r] = int(3**n*d*d < 4**n*p*p)
        if w:
            z = r + q*v
            require(0 < r <= z < N, (n, w, "pole"))
            finite += scale*z.denominator**2 // z.numerator**2
            periodic += (N*sin(pi*float(min(z, N-z)/N)))**-2
        for shift in (-2, -1, 0, 1, 2):
            x = r + N*shift
            y, bits, ones = run(x, n)
            require(bits == w and N*y == p*x+d and p == 3**ones, (n, w, x))
            if x > 0:
                # The Pareto evaluation on the y-lattice versus (1).
                h = (1-q)*p/(N*y - (1-q)*d)
                require((h/(1-q))**2 == (x + q*v)**-2, (n, w, x, "density"))
                require(p*x + d <= p*x*Fr(4, 3)**((n+1)//2),
                        (n, w, x, "pair bound"))
            elif x < 0:
                require(0 <= v < -x, (n, w, x, "negative lift"))
    require(len(seen) == N, n)
    # This comparison of the periodic kernel uses floating point only.
    remainder = periodic*pi*pi - finite/scale - pi*pi/6
    error = 1/(N-1) + pi*pi/6*((1-float(q))**-2-1) + (N-1)/scale
    require(-1e-10 <= remainder <= error + 1e-10, (n, "cosecant"))
    return sieve, finite, periodic*pi*pi


def check_splits(n, flags):
    N = 1 << n
    for m in range(n):
        M = 1 << m
        L = n-m
        hist = [sum(flags[r::M]) for r in range(M)]
        # A second computation by independent suffixes and the affine split.
        vd = [affine(L, w) for w in range(1 << L)]
        for r in range(M):
            y, _, j = run(r, m)
            p = 3**j
            d = M*y - p*r
            count = sum(3**n*(d*b + M*a)**2 < (N*p*b)**2 for a, b in vd)
            require(count == hist[r], (n, m, r, "conditional count"))
        if m > 8:
            continue
        # Only the DFT and the two analytic comparisons below use complex floats.
        prob = [x/(1 << L) for x in hist]
        phase = [exp(2j*pi*r/M) for r in range(M)]
        freq = [sum(p*phase[(h*r) % M] for r, p in enumerate(prob))/M
                for h in range(M)]
        mean = sum(prob)/M
        energy = sum((p-mean)**2 for p in prob)/M
        require(abs(energy-sum(abs(z)**2 for z in freq[1:])) < 1e-11,
                (n, m, "Parseval"))
        packet = sum(z/(2*phase[h]-1) for h, z in enumerate(freq))
        folded = sum(hist[x % M]*(1 << (M-x)) for x in range(1, M+1))
        rational = Fr(folded, ((1 << M)-1)*(1 << L))
        require(abs(packet-float(rational)) < 1e-11, (n, m, "geometric filter"))
        for j in (-3, 0, 1, M+2):
            observed = sum(z*phase[(-j*h) % M] for h, z in enumerate(freq))
            require(abs(observed-prob[j % M]) < 1e-11, (n, m, j, "sign"))


def check_moving_scale():
    # Compare L_k = (3/4)^k*(x+V_{2k}) to its update on the actual pair.
    tested, longest = 0, 0
    for x in range(1, 4097):
        y, d, p, power, k = x, 0, 1, 1, 0
        while True:
            if k >= 512:
                raise ArithmeticError(("cap", x))
            old = y
            z = 3**k*y
            for _ in range(2):
                e = y % 2
                p, d = 3**e*p, 3**e*d + e*power
                power *= 2
                y = (3**e*y+e)//2
            k += 1
            require(power*y == p*x + d, (x, k, "update"))
            p0 = p//(3**run(old, 2)[2])
            if old <= 2:
                require(y == old and 3**k*y*p0 == z*p, (x, k, "fixed"))
                break
            require(9*3**k*y*p0 <= 8*z*p, (x, k, "contraction"))
            tested += 1
        longest = max(longest, k-1)
    return tested, longest


def controls():
    # Comparison only. For 3x+5 the fast cycle from 19 survives this cut,
    # while the slow cycle from 1 does not. It is not a theorem for 3x+5.
    for x, steps, odd in ((5, 2, 1), (19, 5, 3), (1, 3, 1)):
        y, _, j = run(x, steps, 5)
        require((y, j) == (x, odd), ("cycle", x))
        n = 600
        y, w, _ = run(x, n, 5)
        d, p = affine(n, w)
        require((1 << n)*y == p*x + 5*d, ("comparison", x))
        z = x + Fr(8, 9)**n*Fr(5*d, p)
        require((z < 2*x) == (x == 19), ("slope control", x))
    # The one-sided algebra prevents replacing a positive start by its sign.
    y, bits, j = run(-1, 300)
    require(y == -1 and j == 300 and bits == (1 << 300)-1, "signed control")


if __name__ == "__main__":
    for n in range(1, 14):
        flags, fixed, periodic = check_words(n)
        check_splits(n, flags)
        if n in (4, 8, 12, 13):
            print(f"n={n:2d} selected={sum(flags):5d}  floor sum={fixed}"
                  f" in units 2^-80  J~{periodic:.9f}")
    print("exact word checks=16382, all splits=91, DFT checked through m=8")
    steps, maximum = check_moving_scale()
    print(f"positive sources=4096, contracting pairs={steps}, longest={maximum}")
    controls()
    print("signed and 3x+5 controls passed")
