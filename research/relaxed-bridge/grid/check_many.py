"""Deterministic route regressions. Includes sparse signed markers."""
import sys
from random import Random
from check_route import audit
from route import Router, step, grade


def require(ok):
    if not ok:
        raise ValueError('route regression failed')


def binary(depth):
    """One lower-bound class from Signed.md."""
    mod = 1 << depth
    x = -1
    for low, high, a, b in [(1, 2, 3, 16), (3, 4, 1, 4)]:
        for m in range(low*depth//5, high*depth//5):
            p = 1
            while (p*a*3 <= b << m):
                p *= 3
            if a == 3 and 5 << m > p or a == 1 and 25 << m > 7*p:
                continue
            x -= (1 << m)*pow(p, -1, mod)
            break
        else:
            raise ValueError('binary phase absent')
    return x % mod


def ternary(depth):
    """One lower-bound class from Inverse.md."""
    mod = 3**(depth+1)
    y = pow(4, -1, mod)
    for i, (lo, hi, e) in enumerate(((540, 550, 3), (740, 750, 2),
                                      (510, 515, 2), (680, 700, 1)), 1):
        for m in range((2*i-1)*depth//10, 2*i*depth//10):
            p = 3**m
            b = ((hi*p)//1000).bit_length()-1
            if lo*p <= 1000 << b <= hi*p:
                y += p*pow(1 << (b+e+1), -1, mod)
                break
        else:
            raise ValueError('ternary phase absent')
    return y % mod


def check(solver, x, y):
    word = solver.route(x, y)
    stats = audit(x, y, word)
    require(stats['edits'] == word.count('2')+word.count('3'))
    print(x.bit_length(), y.bit_length(), stats, flush=True)


def main():
    solver = Router(sys.argv[1], low='--balanced' in sys.argv[2:])
    for x in range(1, 4097):
        audit(x, 1, solver.to_one(x))
        if x > 1 and x % 3:
            z, word = solver.inverse(x)
            require(0 < z < x and z % 3)
            audit(z, x, word)
    print('Small starts and unit predecessor tests passed', flush=True)
    a, p = 0, 1
    for m in range(1, 257):
        while 300000*p <= 99999 << m:
            a += 1
            p *= 3
        if m < 14:
            continue
        j = a + (1 if 10*p >= 7 << m else 2)
        s = solver.negative(j, m)
        require(len(s) == m and grade(s) == j)
        x = -1
        for ch in s:
            x = step(x, int(ch))
        require(x == -1)
    print('Signed clock pairs 14 through 256 passed', flush=True)
    rng = Random(20261229)
    for n in (27, 32, 64, 128, 256, 512):
        check(solver, 2**n-1, 3**n+1)
        x = rng.getrandbits(n-1) | (1 << (n-1))
        y = rng.getrandbits(n-1) | (1 << (n-1))
        check(solver, x, y+int(y % 3 == 0))
    check(solver, binary(1024), ternary(1024))
    print('PASS')


if __name__ == '__main__':
    main()
