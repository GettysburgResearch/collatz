"""Finite replay for RESET and REDUCTION. Python 3.10+, standard library."""
from random import Random
from fractions import Fraction


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def hit(x, limit):
    odds = 0
    for i in range(limit + 1):
        if x == 1:
            return i, odds
        odds += x & 1
        x = step(x)
    raise ArithmeticError("no hit within the finite test")


def parity_word(x, length):
    w = []
    for _ in range(length):
        w.append(x & 1)
        x = step(x)
    return x, sum(w), w


def program(base, b0, b1, s0, s1, K, e):
    """Check the terminal affine identity in Z[1/3], then use positive lifts."""
    z, s = Fraction(base), 0
    for _ in range(K):
        bit = z.numerator & 1
        z = (3**bit*z + bit)/2
        s += bit
    y = z
    require((y, s) == ((b1, s1) if e else (b0, s0)), "program")
    delta = b1 - 3**(s1-s0)*b0
    ep = int(delta == 0)
    m = K+2+ep
    p = 32*m
    s = 1+s0+ep
    mod = 1 << (p+ep)
    tail = 0 if not ep else -pow(3, -1, mod)
    H = (tail-b0)*pow(3, -s0, mod) % mod
    if ep:
        delta = (1-3**(s1-s0))//2
    require(0 < abs(delta) < 1 << (2*m), "signed readout")
    M = 1 << (m+p)
    U = base.numerator*pow(base.denominator, -1, M) % M + (H << K)
    y0 = (2*(2*U-1)*pow(3, -1, M)) % M
    r = 0
    while 2*3**(r+s) < 1 << (r+m+p):
        r += 1
    t = r+m+p
    q = M + (y0+1)*pow(3, -r, M) % M
    x = (q << r)-1
    require(x.bit_length() == t+1 and r >= 51*m, "length")
    require(parity_word(x, r)[0] % 4 == 2, "exit")
    end, count, _ = parity_word(x, r+m)
    require(count == r+s+(s1-s0)*e, "middle count")
    require((end - e*delta) % (1<<p) == 0, "terminal congruence")
    residue = x % (1<<t)
    a = ((1-residue)*pow(2, -t, 3**(5*m)) - (1 << (10*m-1))) % 3**(5*m)
    variant = ((a+(1 << (10*m-1))) << t) + residue
    require(variant % (3**(5*m)) == 1 and variant.bit_length() == t+10*m, "CRT")
    for seed in (x, variant):
        check_gap(seed, t, m, e)
    raw = x + ((1 << (r+s))-1)*(1<<t)
    require(raw.bit_length() == t+r+s+1, "ordinary length")
    y = raw
    for j in range(1, raw.bit_length()+1):
        y = 3*y+1 if y&1 else y//2
        if e or j < raw.bit_length()-1:
            require(y > raw, "ordinary early")
        else:
            require(y < raw, "ordinary descent")
            break
    return residue, t, m


def check_gap(x, t, m, e):
    y = x
    for i in range(1, t):
        y = step(y)
        require(y > x, "earlier drop")
    y = step(y)
    if not e:
        require(x < 2*y and 5*y < 4*x, "accepted height")
    else:
        require(y > (x << (22*m)), "rejected height")
        for _ in range(22*m):
            y = step(y)
            require(y > x, "short rejection")


def coalesce(seeds, cap):
    """Follow all paths until the first simultaneous state and count."""
    states = {(x, 0) for x in seeds}
    for j in range(cap+1):
        if any(y <= 1 for y, _ in states):
            return None
        if len(states) == 1:
            y, q = states.pop()
            time, extra = hit(y, cap-j)
            return j, q, time+j, q+extra
        states = {(step(y), q+(y&1)) for y, q in states}
    return None


def search(width, n, offsets, trials, startseed):
    rng = Random(startseed)
    for trial in range(trials):
        root = (1 << (n-1)) + (rng.getrandbits(n-width-1) << width)
        outcome = coalesce([root+z for z in offsets], 20*n)
        if outcome:
            print("width, full bits, trial, merger step/odds, first 1 step/odds",
                  width, n, trial, *outcome)
            return root
    raise ArithmeticError("no block witness")


def main():
    print("latest first hit through 5120", max(hit(z, 1000)[0] for z in range(1, 5121)))
    # Both settings of the actual seven-step switch.
    z0, t, m = program(75, 16, 17, 3, 3, 7, 0)
    z1, tt, mm = program(74, 16, 17, 3, 3, 7, 1)
    require((tt, mm) == (t, m), "consistent settings")
    # Cases with zero intercept difference and with negative difference.
    # 0 -> 0 (even), -1 -> -1 (odd) also work via signed representatives.
    for e in (0, 1):
        program(0 if e == 0 else -1, 0, -1, 0, 1, 1, e)
        program(0 if e == 0 else Fraction(-1, 3), 0, 0, 0, 1, 1, e)
    search(10, 1024, range(1<<10), 40, 20261220)
    base = search(t, 16384, (z0, z1), 80, 20261221)
    check_gap(base+z0, t, m, 0)
    check_gap(base+z1, t, m, 1)
    print("same high digits, opposite first-descent answers", t, t+22*m)
    print("PASS")


if __name__ == "__main__":
    main()
