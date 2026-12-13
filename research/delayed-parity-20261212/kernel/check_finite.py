"""Exact variable-denominator tests for FINITE (4)'s run labels.

Checks finite swap phases, black-run constancy and jump divisibility.
No estimate from the Subspace Theorem is numerically inferred here.
"""
from itertools import product


def require(ok):
    if not ok:
        raise AssertionError("finite phase control failed")


def offset(bits):
    value = 0
    for j, bit in enumerate(bits):
        value = value*3**bit + bit*2**j
    return value


def centered(x, modulus):
    y = x % modulus
    return y-modulus if 2*y > modulus else y


def count():
    words = jumps = swaps = black = 0
    for s in range(2, 11):
        for bits in product((0, 1), repeat=s):
            grade = sum(bits)
            original = offset(bits)
            # Include a denominator increase, no change, and reductions.
            for l, T in ((6, 1), (6, 12), (0, 5), (2, 28), (0, 6), (1, 16)):
                v = (T & -T).bit_length()-1
                M = s+l-v
                if M < 1:
                    continue
                odd = T >> v
                h = 3**grade*odd
                J = min(s//2, (M-1)//2)
                old = None
                for i in range(J+1):
                    d = M-2*i
                    A = sum(bits[:2*i])
                    r = centered(h*pow(3**(A+1), -1, 2**d), 2**d)
                    label = 3**(A+1)*r
                    small = 1024*abs(r) <= 2**d
                    require((label-h) % 2**d == 0)
                    if old is not None:
                        prior, prev_a, was_small = old
                        factor = 3**(prev_a+1)*2**d
                        jump = prior-label
                        require(jump % factor == 0 and abs(jump//factor) <= 6)
                        jumps += 1
                        if small and was_small:
                            require(jump == 0)
                            black += 1
                    if i < J and bits[2*i] != bits[2*i+1]:
                        w = bits[:2*i]+(0, 1)+bits[2*i+2:]
                        w1 = bits[:2*i]+(1, 0)+bits[2*i+2:]
                        difference = offset(w)-offset(w1)
                        require(difference == 2**(2*i)*3**(grade-A-1))
                        require((odd*difference-r*2**(2*i)) % 2**M == 0)
                        swaps += 1
                    old = label, A, small
                require((T*original-(odd*original % 2**M)*2**v) % 2**(s+l) == 0)
                words += 1
    require(black > 0)
    return dict(words=words, jumps=jumps, swaps=swaps, adjacent_black=black)


if __name__ == "__main__":
    print(count())
