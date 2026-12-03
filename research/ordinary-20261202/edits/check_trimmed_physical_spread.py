"""Effective conditional entropy and three-sum birth join for trimmed spread."""

from fractions import Fraction as F


def require(condition, description):
    if not condition:
        raise ArithmeticError(description)


def main():
    gamma = F(158496, 100000)
    require(2**158496 < 3**100000, "log two of three")
    eta = F(56072, 100000)
    require(59**100000 < 40**100000 * 2**56072, "target mixed width")
    broad = F(75275, 100000)
    require(337**100000 < 200**100000 * 2**75275, "broad mixed width")
    v = F(1, 32768)
    for a in (F(58496, 100000), F(58497, 100000)):
        x, y = v-F(1,10**7), v+broad+F(1,10**7)
        require(0<x<y and y-a<1-a and x+a>1-a, "birth, then winding two")
        require(y+a-1 < 1-a, "next winding one")
        require(y < x+3*a-1 and y+2*a-1 < 1, "forced third arrival")
        require(y < F(9,10) and y+a-1 < F(9,10), "all births below .9")
    require(F(27,8)>F(337,100), "four consecutive raw odd sites impossible")
    # log2(7000)<12.78 by powers, 1/ln(2)<1.45 by two terms of atanh.
    require(7000**50 < 2**639 and 2*(F(1,3)+F(1,81))>1/F(145,100),
            "exceptional word entropy")
    h = F(1423, 100*7000)
    r = F(55512, 100000)
    clock = F(50564, 10000)
    z0 = 77_000_000
    # At z0, log2(z0), log2(n+201)<27. Beyond z0 both logs have
    # upper derivative 1/50,000,000 by their elementary derivative.
    n0 = (z0+6)/gamma+2
    lower = (z0-400)/clock - 6*27
    upper = (h+r*eta)*n0+r+226+12*27
    require(lower-upper > 6000, "finite join")
    require((h+r*eta)/gamma+F(18,50_000_000) < 1/clock, "tail derivative")
    require(n0+201 < 2**27 and z0<2**27 and F(2,3)*z0>50_000_000,
            "logarithm bounds")
    eta2 = F(59937, 100000)
    require(303**100000 < 200**100000 * 2**59937, "precursor mixed width")
    rr, dd = F(16781,10000), F(3855,10000)
    require(16**10000 < 5**10000*2**16781, "triple cube cost")
    require((256*31)**10000 > (25*243)**10000*2**3855, "triangle saving")
    # log2(9000)<13.14; the entropy bound adds 1/ln 2.
    require(9000**50 < 2**657, "precursor flag entropy")
    h2 = F(1459,100*9000)
    ee = F(41504,100000)
    require(eta2 < 2*F(41503,100000), "paired date ranges disjoint")
    # r*eta - d*(eta-e) is increasing in eta, hence one-sided eta suffices.
    mixed = ((rr-dd)*eta2+dd*ee)/3
    # rounding of k, h and of log2(6) costs fewer than four bits.
    require(lower - (h2+mixed)*n0-4 > 12000, "precursor finite join")
    require((h2+mixed)/gamma+F(6,50_000_000) < 1/clock, "precursor tail slope")
    print("Every interval of odd ratio 2.95 omits more than p/7000 in the 3.37 strip.")


if __name__ == "__main__":
    main()
