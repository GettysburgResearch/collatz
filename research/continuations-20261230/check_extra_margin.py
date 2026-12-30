"""Finite checks of exponent progressions and averaged splitting.
No arrival at the remote deadlines is assumed or tested.
"""
import random
from math import gcd


def check(condition, data=None):
    if not condition:
        raise AssertionError(data)


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def profile(x, n):
    q = 0
    for _ in range(n):
        q += x % 2
        x = step(x)
    return q, x


def progressions():
    total = 0
    for a in range(1, 5):
        m = 3**a
        P = 2*3**(a-1)
        for e in range(P):
            u = pow(2, e, m)
            check(gcd(u, 3) == 1)
            for n in (16, 31, 64):
                start = n+(e-n) % P
                power = pow(3, start, 1 << n)
                for j in range(n):
                    ell = start+P*j
                    check(n <= ell <= (P+1)*n and pow(2, ell, m) == u)
                    z = power-1
                    times = []
                    for t in range(n):
                        if z % 2:
                            times.append(t)
                        z = step(z)
                    k = len(times)
                    signed = 3**k-sum(3**(k-i) << t for i, t in enumerate(times, 1))
                    check((signed-3**k*power) % (1 << n) == 0)
                    check(power == pow(3, ell, 1 << n))
                    power = power*3**P % (1 << n)
                    total += 1
    return total


def packing(x, n, w):
    # Greedy equal-distance packing is optimal on a line.
    r = n-4*w
    if r < 0:
        return 0
    changed = (x ^ (x << 1)) & ((1 << (r+1))-1)
    out = 0
    while changed:
        v = (changed & -changed).bit_length()-1
        changed &= -1 << (v+4*w)
        out += 1
    return out


def splitting():
    rng = random.Random(569)
    trials = 0
    for d in (2, 3, 6, 11):
        for n in (128*d, 157*d, 511*d, 2048*d):
            for num in (0, 1, 2, 5, 10, 30, 100):
                for _ in range(200):
                    z = 1
                    for _ in range(num):
                        z += rng.choice((-1, 1))*(1 << rng.randrange(n))
                    x = z % (1 << n)
                    a = packing(x, n, 32*d)
                    b = packing(x, n, d)
                    P = rng.randrange(1, d+1)
                    H = (4*d+P-1)//P
                    c = packing(3**(P*H)*x, n, d)
                    check(3*a <= b+c, (d, n, x, a, b, c))
                    trials += 1
    return trials


def covering():
    rng = random.Random(568)
    trials = 0
    for n in (16, 64, 256, 1024, 4096):
        for k in (1, 2, 5, 10, 20):
            for _ in range(30):
                reps = []
                cover = 0
                B = 4*k+6
                for _ in range(2):
                    x = 0
                    times = sorted(rng.sample(range(n), rng.randrange(min(n, k)+1)))
                    for i, t in enumerate(times, 1):
                        x -= 3**(k-i) << t
                        cover |= ((1 << (B+1))-1) << t
                    seed = (x*pow(3**k, -1, 1 << n)) % (1 << n)
                    check(profile(seed, n)[0] == len(times))
                    reps.append(seed)
                y = 3**k * (reps[1]-reps[0]) % (1 << n)
                transitions = (y ^ (y << 1)) % (1 << n)
                check(transitions & ~cover == 0)
                trials += 1
    return trials


if __name__ == '__main__':
    print('Progression congruences:', progressions())
    print('Signed-word coverings:', covering())
    print('Splitting inequalities:', splitting())
