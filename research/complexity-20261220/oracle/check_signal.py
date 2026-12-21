"""Reproduce the positive-integer encoder in Signal.lean and its first drops."""
from functools import lru_cache
import random


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def encode(x, m, H=1):
    """For x >= 1, encode one question G(X) at the binary length of X."""
    if min(x, H) < 1 or m < 32:
        raise ValueError("positive x and H, m at least 32")
    b = H.bit_length()-1
    k = x.bit_length()-1
    if 8*b > m or k > 2*m:
        raise ValueError("outside certificate parameters")
    z = x << (2*m-k)
    base = 1 << (12*m)
    u = ((z+1)*pow(3, -4*m, base)-1) % base + 1
    X = ((u+base*H) << (4*m))-1
    assert X.bit_length() == 16*m+b+1
    assert (pow(3, 4*m)*(u+base*H)-1) % base == z
    return X


def drop(X):
    y = X
    for i in range(1, X.bit_length()+1):
        y = step(y)
        if y < X:
            return i
    return None


@lru_cache(None)
def visit(x, t):
    y = x
    for i in range(t+1):
        if y == 1:
            return i
        y = step(y)
    return None


def main():
    cases = [1, 2, 3, 7, 27, 97, 871, 6171, 77031, 837799, 2**64-1]
    rng = random.Random(20261220)
    cases.extend(rng.randrange(2**64, 2**65) for _ in range(256))
    passed = missed = changed = 0
    for x in cases:
        k = x.bit_length()-1
        for m in (32, 48, 64, 96):
            cuts = []
            for H in (1, 2, (1 << (m//8+1))-1):
                X = encode(x,m,H)
                d = drop(X)
                assert d is None or visit(x,10*m+k+100) is not None
                assert d is not None or visit(x,8*m+k) is None
                if d is None:
                    missed += 1
                else:
                    passed += 1
                cuts.append(d)
            changed += len(set(cuts)) > 1
    print("direct tests",passed+missed,"accept",passed,"reject",missed,"triples differing in date",changed)
    for x in (27, 837799, 2**64-1):
        print("x",x,"hit",visit(x,10000),"first drops (m = 32,48,64,96)",
              [drop(encode(x,m)) for m in (32,48,64,96)])


if __name__ == "__main__":
    main()
