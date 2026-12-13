"""Bounded arithmetic controls for EDITS.md, with no EF implementation."""

from fractions import Fraction as Q
from itertools import product
from math import ceil, log, log2

from check_scales import require, valuation


def check(pair, cut):
    left, right = zip(*pair)
    tape = ''.join(left) + ''.join(right)
    p = sum(map(len, left))
    require(len(tape) == 2*p, pair)
    s = sum(map(len, left[:cut]))
    s2 = sum(map(len, right[:cut]))
    # Lift exactly. Large starts permit prescribed words and are not
    # evidence for the small-height hypothesis in the text.
    odd = [0]
    constant = 0
    for i, digit in enumerate(map(int, tape)):
        odd.append(odd[-1] + digit)
        constant = 3**digit * constant + digit * 2**i
    modulus = 2**len(tape)
    x = [modulus + (-constant * pow(3, -odd[-1], modulus)) % modulus]
    for bit in map(int, tape):
        require(x[-1] % 2 == bit, pair)
        x.append((3**bit * x[-1] + bit) // 2)
    v = [Q(2**i, 3**q) for i, q in enumerate(odd)]

    def piece(start, length):
        b = sum((v[i] / (3*v[s]) for i in range(start, start+length)
                 if tape[i] == '1'), Q(0))
        if b:
            a, f = start - s, odd[start+length] - odd[s]
            require(b <= Q(2**a * 3**length, 3**f), b)
            require(valuation(b, 2) >= a and valuation(b, 3) >= -f, b)
        return b

    z, end = x[s], v[-1] / v[s] * x[-1]
    u = v[p]
    singles = [piece(p, s2)]
    matched = []
    i, j = s, s2
    for index in range(cut, len(pair)):
        a, b = pair[index]
        first = piece(i, len(a))
        second = piece(p + j, len(b))
        if index % 2:
            singles.extend([first, second])
        else:
            c = Q(2)**(j-i) * Q(3)**(odd[i] - odd[p+j] + odd[p])
            require(a == b and second == u * c * first, (i, j, pair))
            matched.append((first, c))
        i += len(a)
        j += len(b)
    require(i == j == p, (i, j))
    require(valuation(end, 2) >= 2*p-s, end)
    for a in (0, 1, 15):
        rhs = u**a * z + sum(u**a * b for b in singles)
        rhs += sum(u**a*b + c*u**(a+1)*b for b, c in matched)
        require(u**a * end == rhs, (pair, cut, a))


def main():
    choices = ('', '0', '1', '01', '10')
    count = 0
    for a, b, c, d in product(choices, repeat=4):
        if len(a) + len(c) != len(b) + len(d):
            continue
        pair = [('10', '10'), (a, b), ('011', '011'), (c, d), ('1', '1')]
        for cut in range(5):
            check(pair, cut)
            count += 1
    for r in range(1, 201):
        dim = 100*(r+1)
        inv_delta = 100 * dim * 8 * 2**(r+20)
        term = 2 + ceil(log2(inv_delta * log(6 * dim)))
        bound = (log2(term) + log2(10**5) + 2*dim + 10*log2(dim)
                 + 2*log2(inv_delta) + log2(log(6*dim*inv_delta)) + 1)
        require(bound < 1000*r, r)
    print(f'{count} alignment and cut checks passed. Sampled size bounds passed.')


if __name__ == '__main__':
    main()
