"""Verify the normalized maps, minimum cut, and denominator at that cut."""

from fractions import Fraction
from itertools import product


def require(condition, label):
    if not condition:
        raise ValueError(label)


def compose(cells):
    a = b = 1
    c = 0
    for symbol in cells:
        if symbol == "I":
            a, b, c = 4*a, 3*b, 3*c
        else:
            a, b, c = 4096*a, 6561*b, 6561*c+a
    return a, b, c


def check(cells, r, replay):
    a, b, c = compose(cells)
    if a <= b:
        return None
    start = Fraction(c, a-b)
    q = (15459*start+1).denominator
    scaled_q = 15459*q
    e_count = cells.count("E")
    require(0 < start <= Fraction(e_count*a, 6561*(a-b)), "minimum cap")
    first = scaled_q*(2465*start+1)
    require(first.denominator == 1 and first.numerator % (1 << (12*r)) == 0,
            "expanding-run divisibility")
    if replay:
        v = start
        for symbol in cells:
            z = 15459*v+1
            if symbol == "I":
                next_v, next_z = 3*v/4, (3*z+1)/4
            else:
                next_v, next_z = (6561*v+1)/4096, (6561*z+12994)/4096
                require(4096*(2465*next_v+1) == 6561*(2465*v+1), "expanding identity")
            require(next_z == 15459*next_v+1 and next_v >= start, "native cut minimum")
            require((q*next_z).denominator == 1, "common denominator")
            v = next_v
        require(v == start, "closure")
    return q


def main():
    require(3**29 < 2**46 and 171*100 > 74*230, "numerical margin")
    accepted = 0
    for pair_count in range(5):
        for pairs in product(("IE", "EI"), repeat=pair_count):
            for r in range(1, 5):
                for trailing_i in range(19):
                    cells = "E"*r + "".join(pairs) + "I"*trailing_i
                    if check(cells, r, True) is not None:
                        accepted += 1
    print(f"positive guarded short orders: {accepted}")
    a, b = 2242, 1369
    guards = min(a, b)//100
    r = b-5*guards-1
    for leading in ("IE", "EI"):
        pairs = leading+"IE"*(4*guards)+"".join(
            "IE" if j % 2 == 0 else "EI" for j in range(guards))
        cells = "E"*r+pairs+"I"*(a-5*guards-1)
        q = check(cells, r, False)
        s = 2*a+12*b
        require(cells.count("I") == a and cells.count("E") == b, "large counts")
        require(q is not None and q**100 > 2**(74*s), "large denominator")
        print(f"leading {leading}, half length {s}, E-run {r}, denominator bits {q.bit_length()}")


if __name__ == "__main__":
    main()
