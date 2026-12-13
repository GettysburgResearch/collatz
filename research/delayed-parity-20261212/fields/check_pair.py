"""Check the small arithmetic in PAIR, independently of the limiting laws."""

from fractions import Fraction


def require(test):
    if not test:
        raise ArithmeticError("modulo-eight pair test failed")


def odd(x):
    return x // (x & -x)


def score(x, m):
    z = odd(x)
    for _ in range(m):
        z = odd(3*z+1)
    a = ((3*z+1) & -(3*z+1)).bit_length()-1
    f = (0, 1, -2, 1)[(z % 8)//2]
    require(f == (1, 0, -2)[min(2, a-1)])
    require(2*f >= 2-3*min(2, a-1))
    return f


def first(m):
    return (4**m+3**m-1)//3**m


if __name__ == "__main__":
    require(1705**100 < 2**77*1000**100 < 1706**100)
    require(1089**250 < 2**31*1000**250 < 1090**250)
    require(300**2000 > 2**293*271**2000)
    require(3073**500 < 2**793*1024**500)
    require(3**2000 > 2**2293 and 2**3707 > 3**2000)
    for i in range(1, 1025):
        z = odd(i)
        for _ in range(256):
            if z == 1:
                break
            z = odd(3*z+1)
        require(z == 1)
    for m in range(4, 27):
        a, b = first(m), first(m+1)-1
        require(4**m <= a*3**m <= b*3**m < Fraction(4**(m+1), 3))
        vals = [score(x, m) for x in range(1, 2*b+1)]
        two = 3*Fraction(sum(vals[:a]), a)+4*Fraction(sum(vals[:b]), b)
        require(sum(vals[:a])+sum(vals[:b]) ==
                sum((1+(x <= a))*v for x, v in enumerate(vals[:b], 1)))
        weighted = sum(Fraction(vals[x-1], x) for x in range(a+1, 2*a+1))
        require(weighted == sum(Fraction(sum(vals[:x]), x*(x+1))
                                for x in range(a, 2*a))
                + Fraction(sum(vals[:2*a]), 2*a)-Fraction(sum(vals[:a]), a))
    print("23 width pairs, last m, A, B and combined score", m, a, b, two)
