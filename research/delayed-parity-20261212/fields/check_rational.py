"""Exact small rational cycles, finite-field bridges and a CRT realization."""
from collections import deque
from fractions import Fraction
from itertools import product


def check(value):
    if not value:
        raise AssertionError()


def encoding(word):
    c, a = 0, 0
    for gap in word:
        c = 3*c + 2**a
        a += gap
    return c, a


def periodic(word):
    c, a = encoding(word)
    return Fraction(c, 2**a-3**len(word))


def residue(x, p):
    return x.numerator*pow(x.denominator, -1, p) % p


def bridge(source, target, p):
    parent = {source: None}
    pending = deque([source])
    while pending and target not in parent:
        x = pending.popleft()
        for a in (1, 2):
            y = (3*x+1)*pow(2**a, -1, p) % p
            if y not in parent:
                parent[y] = x, a
                pending.append(y)
    check(target in parent)
    word = []
    while target != source:
        target, a = parent[target]
        word.append(a)
    return tuple(word[::-1])


def rational():
    tests = 0
    for k in range(1, 7):
        for word in product((1, 2, 3), repeat=k):
            y = periodic(word)
            check(y.numerator % 2 == y.denominator % 2 == 1)
            check((3*y+1)/2**word[0] == periodic(word[1:]+word[:1]))
            tests += 1
    return tests


def realization():
    words = [(1,), (2,), (1, 2), (1, 1, 2, 1), (2, 3, 1)]
    tests = 0
    for p in (101, 211, 257, 997):
        for left, right in product(words, repeat=2):
            root = residue(periodic(left), p)
            dest = residue(periodic(right), p)
            middle = bridge(root, dest, p)
            prefix = 3*left + middle
            word = prefix + 4*right
            n = len(word)+1
            c, a = encoding(word)
            mod = 2**(a+1)
            x = ((2**a-c)*pow(3**len(word), -1, mod)) % mod
            x += mod*((root-x)*pow(mod, -1, p) % p)
            x += p*mod*((2**(a+5*n)-x+p*mod-1)//(p*mod))
            check(x % p == root and 2**(a+5*n) <= x < 2**(a+5*n+1))
            seen = {x}
            for i, gap in enumerate(word):
                if i == len(prefix):
                    check(x % p == dest)
                x, remainder = divmod(3*x+1, 2**gap)
                check(x % 2 and not remainder and x not in seen)
                seen.add(x)
            check(x % p == dest and len(seen) == n)
            tests += 1
    return tests


if __name__ == "__main__":
    print("Rational branch rotations", rational())
    print("CRT paths with two periodic words", realization())
