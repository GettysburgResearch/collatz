"""Exact check of the entropy inequalities for the three local digit groups.

Run with python -B channel.py. No floating-point tests.
"""
from fractions import Fraction as Q
from itertools import product


def local_letters(carries, maxima):
    letters = []
    for hs in product(*(range(m + 1) for m in maxima)):
        if any(hs[i+1] > hs[i]+carries[i] for i in range(len(hs)-1)):
            continue
        num, shift = 0, 0
        for c, h in zip(carries, hs):
            num = 3*num + (1 << (shift+2-h))
            shift += 1+c
        letters.append(num)
    return letters


def check(carries, maxima, count, spectral):
    letters = local_letters(carries, maxima)
    assert len(letters) == count
    d = 3**len(carries)
    # Tr((P*P)^k) - 1 is the sum of k-th powers of nonconstant eigenvalues.
    # P*P is cyclic convolution by the ordered difference probabilities.
    weights = [0]*d
    for a, b in product(letters, repeat=2):
        weights[(a-b) % d] += 1
    v = [1]+[0]*(d-1)
    k = 512
    for _ in range(k):
        v = [sum(v[(i-j) % d]*w for j, w in enumerate(weights)) for i in range(d)]
    trace_rest = Q(d*v[0], count**(2*k))-1
    assert 0 <= trace_rest < spectral**k
    row = Q(d*weights[0], count**2)-1
    test = Q(8, 5)**13 * spectral**10 * row**3
    assert test < 1
    print('group', carries, 'letters', letters, 'variance factor <', spectral,
          'row norm squared', row, 'test * 10000 <', 1+int(10000*test))


if __name__ == '__main__':
    check((1,), (1,), 2, Q(26, 100))
    check((0, 1), (1, 1), 3, Q(432, 1000))
    check((1, 0, 1), (1, 2, 1), 8, Q(1, 3))
