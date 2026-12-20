"""Exact finite Bellman tables and checks for 'Increment of the best incoming intercept'.

Run python3 check_incoming.py. Optional --depth 12 uses about one million
unit rows at the last depth. All arithmetic is integral. No dependencies.
"""

import argparse
from collections import Counter

SCALE = 10**12


def require(ok, reason):
    if not ok:
        raise ArithmeticError(reason)


def inverse_edges(y, cap):
    for a in range(1, cap+1):
        z, rem = divmod((y << a)-1, 3)
        if rem == 0 and z % 3:
            yield a, z


def forward(x, n):
    total = 0
    y = x
    for _ in range(n):
        y = 3*y + 1
        gap = (y & -y).bit_length() - 1
        total += gap
        y >>= gap
    return y, total


def brute(y, n):
    """Enumerate all paths up to the gap cap, without trit tables."""
    cap = n+5
    paths = [(y, 0)]
    for _ in range(n):
        paths = [(z, t+a) for v, t in paths for a, z in inverse_edges(v, cap)]
    return min(paths, key=lambda pair: pair[0] << (cap*n - pair[1]))


def optimizer(row, y, n):
    # row stores (u, a) giving V=u/2**a and winner clock a.
    u, a = row
    x, rem = divmod((y << a)-u, 3**n)
    require(rem == 0 and x > 0 and x % 2 and x % 3, "bad winner")
    return x, a


def fixed(num):
    return f"{num//SCALE}.{num%SCALE:012d}"


def log_extra(num, den):
    """Enclose SCALE*log(1+num/den) by twice the atanh series."""
    require(0 < 3*num <= den, "increment outside log range")
    # w = num/(2*den+num) <= 1/7, so successive terms shrink by >= 49.
    p, q = num, 2*den+num
    r, s = 2*SCALE*p, q
    total = k = 0
    while True:
        term = r // ((2*k+1)*s)
        if term == 0:
            return total, total+k+2
        total += term
        k += 1
        r *= p*p
        s *= q*q


def run(depth):
    prev = {1: (0, 0), 2: (0, 0)}
    modulus = 3
    print("n unit_rows switches distinct_jump_types lower_sum upper_sum "
          "lower_log_product upper_log_product")
    for n in range(1, depth+1):
        table = {}
        jumps = Counter()
        lower = 0
        log_low = log_high = 0
        launches = set()
        for y in range(1, 6*modulus, 2):
            if y % 3 == 0:
                continue
            u, a = -1, 0
            for gap, z in inverse_edges(y, n+4):
                v, b = prev[z % modulus]
                num, den = 3*v + (1 << b), b+gap
                if (num << a) > (u << den):
                    u, a = num, den
            table[y % (3*modulus)] = (u, a)
            x, _ = optimizer((u, a), y, n)
            require(x not in launches, "launch reused")
            launches.add(x)
            require(forward(x, n) == (y, a), "forward check")
            if n <= 4:
                require(brute(y, n) == (x, a), "direct enumeration")
            if n == 4 and y == 19:
                require(x == 59, "switch example")
            v, b = prev[y % modulus]
            old, _ = optimizer((v, b), y, n-1)
            diff = (u << b) - (v << a)
            require((16*diff) >= (3**(n-1) << a), "lower increment bound")
            require(diff <= (3**(n-1) << b), "upper increment bound")
            lower += (SCALE * diff) // (y << (a+b))
            den = ((y << a)-u) << b
            if y == 1:
                require(3*diff == den, "trivial cycle factor")
            lo, hi = log_extra(diff, den)
            log_low += lo
            log_high += hi
            if a > b:
                require(a-b <= 4 and forward(x, 1) == (old, a-b), "real step")
                require(3*x*diff == den, "real step pressure")
            else:
                r = b-a
                c = old - ((3*x) << r)
                require(0 < c < (1 << r) and c % 2 and c % 3, "bad switch")
                require((3*x << r)*diff == den*c, "switch pressure")
                jumps[(r, c)] += 1
        require(len(table) == 2 * modulus, "unit coverage")
        print(n, len(table), sum(jumps.values()), len(jumps), fixed(lower),
              fixed(lower+len(table)), fixed(log_low), fixed(log_high))
        if n == depth:
            print("switch counts", sorted(jumps.items()))
        prev = table
        modulus *= 3


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=8)
    args = parser.parse_args()
    if args.depth < 1:
        parser.error("positive depth required")
    run(args.depth)
