"""Check exact transforms, supplied tapes and rounded prefix maps of PARALLEL.md."""

from fractions import Fraction
from random import Random

from check_order import affine, parities
from check_search import direct, require


def transform(chunk, root, modulus):
    if len(chunk) == 1:
        return chunk
    square = root*root % modulus
    even = transform(chunk[::2], square, modulus)
    odd = transform(chunk[1::2], square, modulus)
    lower, upper = [], []
    power = 1
    for a, b in zip(even, odd):
        lower.append((a+power*b) % modulus)
        upper.append((a-power*b) % modulus)
        power = power*root % modulus
    return lower+upper


def multiply(x, y):
    m = max(x.bit_length(), y.bit_length())
    if m <= 256:
        return x*y
    # Choose the exact ceiling square root using small arithmetic here.
    b = 1
    while b*b < m:
        b += 1
    F = 1 << (2*((m+b-1)//b)-1).bit_length()
    P = 1 << (max(F, 2*b+F.bit_length()+1)-1).bit_length()
    require(P+1 < m, (m, P))
    modulus, root = (1 << P)+1, 1 << (2*P//F)

    def chunks(z):
        return [(z >> (b*j)) % (1 << b) for j in range(F)]

    u = transform(chunks(x), root, modulus)
    v = transform(chunks(y), root, modulus)
    prod = [multiply(a, b0) % modulus for a, b0 in zip(u, v)]
    out = transform(prod, pow(root, -1, modulus), modulus)
    inv = pow(F, -1, modulus)
    return sum((z*inv % modulus) << (b*j) for j, z in enumerate(out))


def upper(v, p):
    if not v:
        return Fraction(0)
    d = v.numerator.bit_length()-v.denominator.bit_length()+1-p
    unit = Fraction(2)**d
    return -(-v//unit)*unit


def approx(word, p):
    if not word:
        return Fraction(1), Fraction(0)
    if len(word) == 1:
        return Fraction(1+2*word[0], 2), Fraction(word[0], 2)
    m = len(word)//2
    a, b = approx(word[:m], p)
    c, d = approx(word[m:], p)
    return upper(c*a, p), upper(upper(c*b, p)+d, p)


def check():
    rng = Random(248)
    for length in (257, 511, 1024, 2000, 4096):
        for _ in range(4):
            x = rng.getrandbits(length) | (1 << (length-1))
            y = rng.getrandbits(length)
            require(multiply(x, y) == x*y, ("ring", length))
    print("Exact transform products:", 20)
    checked = 0
    for x in (1, 27, (1 << 300)-1, rng.getrandbits(1200)):
        t = 70
        word = parities(x, t)
        tape = direct(x, t)
        p = 32*(x.bit_length()+t+1).bit_length()+32
        z = upper(Fraction(x), p)
        for j, y in enumerate(tape):
            A, B = approx(word[:j], p)
            estimate = int(upper(upper(A*z, p)+B, p))
            require(y <= estimate and (estimate-y) << (p//2) <= estimate,
                    ("approximation", x, j))
            C, q = affine(word[:j])
            require((y << j) == 3**q*x+C, ("value", j))
            require((-C*pow(3, -q, 1 << j)) % (1 << j) == x % (1 << j),
                    ("inverse", x, j))
            if j:
                bad = word[:j]
                bad[j//2] ^= 1
                C, q = affine(bad)
                require((3**q*x+C) % (1 << j), ("bad prefix", x, j))
            checked += 1
    print("Rounded affine prefixes:", checked)


if __name__ == "__main__":
    check()
