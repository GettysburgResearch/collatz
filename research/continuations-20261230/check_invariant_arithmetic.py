"""Finite checks of InvariantArithmetic.md and UniformBranchWitnesses.md.

This file never tests eventual basin membership on an unverified start.
The analytic separation and projection inputs are not checked here.
"""
from collections import defaultdict
from itertools import product


def require(condition, data=None):
    if not condition:
        raise AssertionError(data)


def step(x, sign=1):
    return (3*x + sign)//2 if x % 2 else x//2


def profile(x, h, sign=1):
    count = 0
    for _ in range(h):
        count += x % 2
        x = step(x, sign)
    return count, x


def markers():
    for a, b, h, endpoint in [(23, 69, 5, 20), (33, 99, 8, 11)]:
        u, v = profile(a, h), profile(b, h)
        require(u[1] == v[1] == endpoint and u[0] == v[0]+1)
    for k in range(9, 120, 3):
        require(profile(-5, k) == (2*k//3, -5))
        require(profile(-15, k) == (k-5, -1))
    for t in range(1, 256, 2):
        require(any((t*3**i % 32 == 23 or t*3**i % 256 == 33)
                    for i in range(64)))
    for y in (1, 2, 4, 5, 7, 8):
        require(any(2**j*y % 9 in (4, 7) for j in range(1, 5)))


def merger_steps(s, d):
    """Deterministic reductions reorient at zero level after each short word."""
    h = 0
    while s or d:
        if s:
            if d == 0:
                d = (1-3**s)//2
            elif d % 2:
                s -= 1
                d = (d-3**s)//2
            else:
                d //= 2
            h += 1
        else:
            d = abs(d)
            if d % 2 == 0:
                d //= 2
                h += 1
            elif d == 1:
                require(profile(4, 3) == profile(5, 3))
                d = 0
                h += 3
            else:
                x = 2 if d % 4 == 3 else 1
                u, v = profile(x, 2), profile(x+d, 2)
                target = (3*d+(-1 if x == 2 else 1))//4
                require(u[0] == v[0] and abs(u[1]-v[1]) == target < d, (d,x))
                d = target
                h += 2
    return h


def merger_checks():
    for s in range(1, 16):
        for d in range(-201, 202):
            for x in (6, 7):
                y = 3**s*x + d
                e = s + y % 2 - x % 2
                D = step(y) - 3**e * step(x)
                if not d % 2:
                    require(D == ((3*d+1-3**s)//2 if x % 2 else d//2))
                elif x % 2:
                    require(e == s-1 and D == (d-3**e)//2)
                else:
                    require(e == s+1 and D == (3*d+1)//2)
            if s % 2 == 0 and d % 2 == 1:
                require(((3*d+1)//2 - (d-3**(s-1))//2) % 2 == 1)
    return max(merger_steps(s, d) for s in range(16) for d in range(-201, 202))


def tables(hmax):
    """Enumerate exact profile classes and their extremal displacements."""
    F = {}
    tested, exact, signed, delay = 0, 0, 0, 0
    for h in range(1, hmax+1):
        p = 2**h
        maximum, groups = {}, defaultdict(list)
        for r in range(p):
            a, u = profile(r, h)
            require(0 <= u < 2*3**a)
            if r:
                require(profile(p-r, h, -1) == (a, 3**a-u))
                signed += 1
            maximum[a, u] = r
            groups[a].append(u)
        for values in groups.values():
            by_reversed_bits = sorted(set(values),
                                      key=lambda u: f'{u:0{2*h+1}b}'[::-1])
            for x, y in zip(by_reversed_bits, by_reversed_bits[1:]):
                d = abs(x-y)
                delay = max(delay, (d & -d).bit_length()-1)
        for b in range(1, h+1):
            m, d = h-b, 2**b
            target = (m, 3**m-1)
            require(profile(p-d, h) == target)
            value = p-1-maximum[target]
            F[h, b] = value
            require(value*3**m >= (d-1)*2**m)
            divides = (d-1) % 3**m == 0
            require((value*3**m == (d-1)*2**m) == divides)
            good = all(3*F[j+1, b] == 2*F[j, b] for j in range(b, h))
            require(good == divides)
            if good:
                exact += 1
                require((value & -value) == 2**m)
            if m:
                require(divides == (b % (2*3**(m-1)) == 0))
            tested += 1
    return tested, exact, signed, delay


def grids():
    # All finite patterns of noisy prefix equality supersets are allowed.
    # A column of length m is sound if its base and recurrence pass.
    possible, accepted = 0, 0
    for b in range(1, 5):
        d = 2**b
        for vals in product(range(d), repeat=4):
            possible += 1
            if vals[0] != d-1:
                continue
            for m, v in enumerate(vals):
                if m and 3*v != 2*vals[m-1]:
                    break
                require(3**m*v == (d-1)*2**m and (v & -v) == 2**m)
                accepted += 1
    for w in range(1, 20):
        stride = 2*3**(w-1)
        starts = [i*stride for i in range(1, 12)]
        addresses = {s+j for s in starts for j in range(w+1)}
        require(len(addresses) == len(starts)*(w+1))
    return possible, accepted


def main():
    markers()
    print('Two forbidden classes and signed starts passed')
    print('Maximum merger length on 6,448 sampled states:', merger_checks())
    print('Profile extrema, exact cells, sign reflections, largest initial delay:', tables(18))
    print('Mock cutoff sequences and individual accepted entries:', grids())


if __name__ == '__main__':
    main()
