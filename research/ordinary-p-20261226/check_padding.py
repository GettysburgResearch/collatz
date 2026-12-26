"""Recover the simulated row from ordinary launches alone, including expanding cells."""
from itertools import product
from random import Random
from math import prod

# (slot length, weight, register, input anchors, outgoing anchors)
TABLES = [
    (10, 4, (0, -6, -7), (441, 355), (35, 35)),
    (17, 11, (0, -18, -14), (131042, 114342), (177146, 154561)),
    (17, 8, (0, -12, -13), (26642, 26399), (1334, 1334))
]


def ca(a, b, c):
    return (110 >> (4*a+2*b+c)) & 1


def check_table(table):
    k, q, p, A, Y = table
    for a, b, c in product((0, 1), repeat=3):
        x = A[c]+p[b*(1+a)]
        count = 0
        for _ in range(k):
            count += x % 2
            x = (3*x+1)//2 if x % 2 else x//2
        assert count == q and x == Y[c]+p[c*(1+b)]


def oracle(data, width, table, t):
    # Constructs exactly the required launch by doing the computation.
    # This is polynomial time. We are testing the decoder, not giving an L encoder.
    k, q, p, A, Y = table
    cells = width*(t+1)
    w = list(data) + [0]*(width-len(data))
    for i in range(cells-width):
        w.append(ca(w[i-2] if i >= 2 else 0, w[i-1] if i else 0, w[i]))
    mod = 1 << (k*cells)
    rho = (1 << k)*pow(3, -q, mod) % mod
    x = 0
    for b in reversed(w):
        x = (A[b]+rho*(x-Y[b])) % mod
    # Replay the first two times exhaustively in the test below.
    if t <= 2:
        y = x + mod
        a = b = 0
        for c in w:
            assert (y-A[c]-p[b*(1+a)]) % (1 << k) == 0
            for _ in range(k):
                y = (3*y+1)//2 if y % 2 else y//2
            a,b = b,c
    return x


def digits(value, B, M, size):
    # value is the exact homogeneous integer, denominator M**(size-1) cleared.
    A, D = max(B,M), min(B,M)
    modulus = A**size
    v = value*pow(D, 1-size, modulus) % modulus
    word = [v % A] + [
        D*((v*D**(i-1))//(A**i)) % A for i in range(1, size)
    ]
    assert all(b <= 1 for b in word)
    return word[::-1] if M>B else word


def recover(data, t, table):
    k, q, _, A, Y = table
    B, M = 1 << k, 3**q
    size = 4*t+1
    delta = M*(A[1]-A[0])-B*(Y[1]-Y[0])
    e = (delta & -delta).bit_length()-1
    assert e < k
    w0 = 3*size+2+2*e
    widths = [w0+2*i for i in range(t+1)]
    precision = k*w0-e
    mod = 1 << precision
    total = 0
    for w in widths:
        cells = (t+1)*w
        full = 1 << (k*cells)
        # Discount the constant zero background by a geometric sum.
        rho = B*pow(M, -1, full) % full
        background = (A[0]-rho*Y[0])*pow(1-rho, -1, full) % full
        x = (oracle(data,w,table,t)-background) % full
        shift = k*sum(min(w,v) for v in widths if v!=w)
        assert x % (1 << e) == 0
        # Products below use the exact rational Lagrange denominators.
        # A summand need not be integral. Use a common power-of-two scale!
        odd = (delta >> e)
        num = M
        for v in widths:
            if v == w:
                continue
            odd *= (B**w*M**v-B**v*M**w) >> (k*min(w,v))
            num *= M**(w+v)
        common = k*sum(widths[:-1])
        ring = 1 << (precision+common)
        total += ((x >> e)*num*pow(odd, -1, ring) << (common-shift)) % ring
    assert total % (1 << common) == 0
    homogeneous = ((total >> common)*M**(size-1)) % mod
    return digits(homogeneous, B, M, size)


if __name__ == "__main__":
    assert __debug__
    rng = Random(110)
    for B,M in [(2,3),(4,3),(8,9),(16,27),(64,27),(32,1)]:
        for bits in product((0,1),repeat=9):
            n = sum(b*B**i*M**(8-i) for i,b in enumerate(bits))
            assert digits(n,B,M,9) == list(bits)
    print("closed-form digit extraction passed", 6*512)
    for table in TABLES:
        check_table(table)
        passed = 0
        for t in range(1,6):
            examples = product((0,1),repeat=2*t+1) if t<=2 else [
                [rng.randrange(2) for _ in range(2*t+1)] for _ in range(4)]
            for data in examples:
                row = list(data)
                for _ in range(t):
                    padded = [0,0]+row+[0,0]
                    row = [ca(*padded[j:j+3]) for j in range(len(padded)-2)]
                assert recover(data,t,table)==row
                passed += 1
        print("length and weight",table[:2],"rows recovered",passed,flush=True)
