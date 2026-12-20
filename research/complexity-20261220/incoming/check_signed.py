"""Exact replays of the long-run criterion and its tagged-pair interpretation."""
import argparse
from collections import defaultdict
from itertools import product
from math import comb


def require(test):
    if not test:
        raise ArithmeticError("inconsistent signed tape")


def numerator(w):
    """2^len(w) times the formal endpoint at -1."""
    c = -1
    for i, bit in enumerate(w):
        if bit:
            c = 3*c + (1 << i)
    return c


def decode(h, b, s):
    c = b + 3**s
    word = []
    for _ in range(h):
        bit = c & 1
        if bit:
            if s == 0:
                return None
            s -= 1
            c -= 3**s
        c //= 2
        word.append(bit)
    if c == s == 0 and word[:2] == [1, 0]:
        return tuple(word)
    return None


def run(x, t):
    bits = []
    for _ in range(t):
        bits.append(x % 2)
        x = (3*x+1)//2 if x % 2 else x//2
    return x, tuple(bits)


def lift(r, h, b, q, a):
    """Choose u giving an odd target and prescribed second anchor depth."""
    mod2 = 2**(h+1)
    mod3 = 3**(a+1)
    u = (2**h-b)*pow(3, -r-q, mod2) % mod2
    u += mod2 * ((2+3**a-u*2**r)*pow(2, -r-h-1, mod3) % mod3)
    x = 2**r*u-1
    require(u % 4 == 2 and (x-1) % mod3 == 3**a)
    return u


def check_lifts(h, w, b, q, s, r, a):
    u = lift(r, h, b, q, a)
    x = 2**r*u-1
    y, bits = run(x, r+h)
    require(y % 2 and bits == (1,)*r + w and x % 3)
    if s > q:
        z = 2**(r+q-s)*u-1
        t = r+q-s+h
        end, alt = run(z, t)
        require(0 < z < x and end == y and sum(alt) == r+q)
        if z % 3 == 0:
            z = 4*z+1
            t += 2
            end, alt = run(z, t)
            require(z % 3 and end == y and sum(alt) == r+q)
        # Compare the two intercepts after cancelling the common 3^(r+q).
        require((z << (r+h)) < (x << t))


def check(h):
    grouped = defaultdict(dict)
    for suffix in product((0, 1), repeat=h-2):
        w = (1, 0) + suffix
        b, q = numerator(w), sum(w)
        require(q not in grouped[b])
        grouped[b][q] = w
    protected = len(grouped)
    require(protected >= comb(h-2, (h-2)//2))
    distance = 0
    for b, by_weight in grouped.items():
        for s in range(1, h):
            require(decode(h, b, s) == by_weight.get(s))
        for q, w in by_weight.items():
            distance += max(by_weight)-q
            for a in (0, h, 24*h):
                check_lifts(h, w, b, q, max(by_weight), 12*h, a)
            # Lift into a simultaneous family of tagged starts, using d>=0.
            # Multiply by 3^h in the initial coordinate x+1.
            base = -b*pow(3, -q-h, 2**h) % 2**h
            z = 3**h*base-1
            target, tape = run(z, h)
            require(tape == w)
            for d in range(h+1):
                launch = 3**(h-d)*base-1
                end, bits = run(launch, h)
                require((end == target and sum(bits) == q+d)
                        == (q+d in by_weight))
    print(f"{h:2} {2**(h-2):8} {protected:8} {distance:10}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--height", type=int, default=12)
    args = parser.parse_args()
    if args.height < 2:
        parser.error("height must be at least two")
    print(" h    tapes   maxima sum_saving")
    for height in range(2, args.height+1):
        check(height)

