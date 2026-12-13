"""Finite parity series in NEGATIVE.md. Python 3, standard library."""
from collections import Counter


def require(x, *w):
    if not x:
        raise ArithmeticError(w)


def times_factor(p, degree):
    return p ^ (p << degree)


def at_one(p):
    """Translate the binary polynomial t -> 1+t by Lucas' formula."""
    require(p, "zero numerator")
    size = 1 << (p.bit_length() - 1).bit_length()
    unit = 1
    while unit < size:
        low_blocks = ((1 << size) - 1) // ((1 << unit) + 1)
        p ^= (p >> unit) & low_blocks
        unit *= 2
    return (p & -p).bit_length() - 1


def numerator(r):
    modulus = 3**r
    present = {1: 1}
    # One cyclic convolution for each gap. A residue v after doubling
    # contributes at ((2*v+1)/3) exactly when v is 1 modulo 3.
    for l in range(r, 0, -1):
        period = 2*modulus//3
        first_gap = (l == r)
        if first_gap:
            present = {2: 2}  # one compulsory doubling and weight t
        poly = 0
        v = 1
        for d in range(period):
            poly ^= present.get(v, 0) << d
            v = v*pow(2, -1, modulus) % modulus
        require(v == 1)
        updated = {}
        for _ in range(period):
            if v % 3 == 1:
                b = ((2*v+1)//3) % (modulus//3)
                if l == 1 or b % 3:
                    updated[b] = poly
            v = 2*v % modulus
            poly = (poly << 1) ^ times_factor(present.get(v, 0), period)
        present = updated
        modulus //= 3
    return present[0]


def directly(J):
    counts = Counter()
    for n in range(1, 2**J+1):
        v, j, r = n, 0, 0
        seen = set()
        while v > 1 and j <= J and v not in seen and v <= 2**(J-j):
            seen.add(v)
            if v % 2:
                v = (3*v-1)//2
                r += 1
            else:
                j += 1
                v //= 2
        if v == 1 and j <= J:
            counts[r, j] += 1
    return counts


def main():
    J = 15
    counts = directly(J)
    modulus = (1 << (J+1))-1
    den = 3  # final doubling gap
    for r in range(1, 10):
        den = times_factor(den, 2*3**(r-1))
        num = numerator(r)
        order = at_one(num)
        require(order == r-1 and at_one(den)-order == r+2, r, order)
        # Ordinary naive sum of shifted denominators in F2[t].
        test = 0
        for j in range(J+1):
            if counts[r, j] % 2:
                test ^= den << j
        require((test ^ num) & modulus == 0, r)
        print("PASS r=%d numerator order=%d pole=%d" % (r, order, r+2))
    print("PASS integer first visits through 2^%d, j<=%d, 1<=r<=9" % (J,J))


if __name__ == "__main__":
    main()
