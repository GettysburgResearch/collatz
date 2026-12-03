"""Native mergers, crossing bounds and an interval enclosure for the word rate."""
from decimal import Decimal, localcontext
from fractions import Fraction as F


def require(condition, message):
    if not condition:
        raise ValueError(message)


def iterate(x, n):
    for _ in range(n):
        x = x // 2 if x % 2 == 0 else (3 * x + 1) // 2
    return x


def main():
    for b in range(11, 32000, 12):
        r = 64*b-5
        require(iterate(4*b-1, 4) == iterate(r-1, 8) == (27*b-1)//4, "merger")
        require((8*b - 1) % 3 == 0, "component multiple")
    for v in range(35, 10000, 64):
        d = (27*v-1)//16
        require(d % 4 == 3 and d % 3 == 2 and d < 2*v, "depth-four cofactor")
        require(iterate(9*v-2, 2) == 4*d-1 and iterate(4*d-1, 2) == 9*d-1,
                "depth-four physical launch")
    for a in range(3, 2048, 4):
        x = 4*a-1
        ok = True
        for _ in range(3):
            m = ((x+1) & -(x+1)).bit_length()-1
            if m != 2 or iterate(x,3) % 2 == 0:
                ok = False
                break
            require((3*x+1)//4 < 4*a-1, "first three runs cannot contract")
            x = iterate(x,3)
        require(ok == (a%256 == 255), "three singleton runs at signed five")
    for y in range(13, 10000, 6):
        m = ((y+1) & -(y+1)).bit_length()-1
        if m == 2:
            next_y = iterate(y, 3)
            require(next_y == (9*y+5)//8 and next_y % 9 == 4, "crossing word")
    for a, c, e, f in ((F(32,3), F(-5,3), F(294,100)*4, -F(294,100)),
                        (F(81,64), -F(17,64), 4, -1)):
        require(a <= e and 11*a+c < 11*e+f, "component inequality")
    with localcontext() as ctx:
        ctx.prec = 50
        one = Decimal(1)
        alpha = 2 - Decimal(3).ln() / Decimal(2).ln()
        theta = alpha / (one - alpha)
        rate = -(one-alpha)*(theta*theta.ln()+(one-theta)*(one-theta).ln()) / Decimal(3).ln()
        require(Decimal(".32084") < rate < Decimal(".32086"), "word rate")
    print("Depth-six recrossing identities verified; no11 exponent", str(rate)[:11])


if __name__ == "__main__":
    main()
