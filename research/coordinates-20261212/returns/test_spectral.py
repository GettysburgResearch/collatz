"""Finite checks for SPECTRAL.md. Run under Python 3 with assertions enabled."""

from collections import Counter
from itertools import product
from math import comb, prod


def histogram_test():
    sizes = (2, 2, 3)
    words = list(product(*(range(q) for q in sizes)))
    passed = 0
    for mask in range(1 << len(words)):
        code = [x for j, x in enumerate(words) if (mask >> j) & 1]
        syms = set()
        hist = Counter()
        for x, y in product(code, repeat=2):
            if x == y:
                continue
            syms.add(tuple(None if a == b else (a, b) for a, b in zip(x, y)))
            hist[tuple((a-b) % q for a, b, q in zip(x, y, sizes))] += 1
        if len(syms) != len(code)*(len(code)-1):
            continue
        passed += 1
        for d, k in hist.items():
            assert k <= prod(q for q, component in zip(sizes, d) if component)
    return passed


def shells_test(q, n):
    vertices = list(product(range(q), repeat=n))
    shell = {x: sum(i != 0 for i in x) for x in vertices}
    volume = Counter(shell.values())
    matrix = Counter()
    for x in vertices:
        for y in vertices:
            dist = sum(a != b for a, b in zip(x, y))
            if dist <= 1:
                matrix[shell[x], shell[y]] += n if x == y else 1
    for k, l in product(range(n+1), repeat=2):
        assert volume[k] == comb(n, k)*(q-1)**k
        if k == l:
            assert matrix[k, l] == volume[k]*(n+(q-2)*k)
        elif l == k+1:
            assert matrix[k, l] == matrix[l, k]
            assert matrix[k, l]**2 == volume[k]*volume[l]*(q-1)*(k+1)*(n-k)
        elif abs(k-l) > 1:
            assert matrix[k, l] == 0


def rates_test():
    scale = 100000
    lo, hi = 158496, 158497
    assert 2**lo < 3**scale < 2**hi
    for q, num, den, entropy, tau in ((2, 1, 30, 2110, 32050),
                                      (3, 4, 15, 11034, 16086)):
        left = den**den*(q-1)**num
        right = num**num*(den-num)**(den-num)
        assert left**10000 < 2**(den*entropy)*right**10000
        residual = scale*((q-1)*den-(q-2)*num)-tau*q*den
        assert 0 < residual**2 < 4*scale**2*(q-1)*num*(den-num)
    a, b = 2*hi-3*scale, 2*scale-lo
    assert a*2110+b*11034 < 3117*lo
    assert a*(scale+32050)*scale+b*hi*(scale+16086) < 3117*2*lo*10*scale


def main():
    if not __debug__:
        raise ValueError("Enable Python assertions")
    count = histogram_test()
    for q in (2, 3):
        for n in range(1, 6):
            shells_test(q, n)
    rates_test()
    print(f"{count} mixed codes, ten shell matrices and the rate margins passed.")


if __name__ == '__main__':
    main()
