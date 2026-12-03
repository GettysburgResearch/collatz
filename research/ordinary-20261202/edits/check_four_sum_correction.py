"""Check the modular lift for four sums and the two effective height joins."""

from fractions import Fraction as F


def require(value, message):
    if not value:
        raise ArithmeticError(message)


def main():
    # Integer comparisons certify all decimal logarithm bounds used below.
    require(2**158496 < 3**100000 and 3**1000000 < 2**1584963, "log_2(3)")
    require(3159**100000 < 2000**100000 * 2**65947, "3.159 variable arc")
    require(304**100000 < 200**100000 * 2**60408, "3.04 variable arc")
    require(256**250 < 70**250 * 2**468, "four-sum code rate")
    v = F(1, 32768)
    upper = F(65951, 100000)
    require(v + F(65947, 100000) + F(1, 10**8) < upper, "forced upper tail")
    left, right = F(82946, 100000), F(83006, 100000)
    # A/p-log_2(3) is positive and smaller than 1/(2s).
    for a in (F(58496, 100000), F(584964, 1000000)):
        e = 1 - a
        require(0 < 2*e-a < e < a < upper < 2*e and upper < 3-4*a,
                "reverse table geometry")
        require(upper < left and right < 2*e, "current magnitude at most 16")
        require(upper + F(1, 10**5) < left + 1-2*a and right+1-2*a < 1,
                "forced earlier tag")
        require(0 < left-a and right-a < e, "intermediate winding one")
    require(right-left > F(1, 2000) + F(1, 100000), "recurrence arc")
    for tag, residue in ((1, 26), (2, 22)):
        solutions = [x for x in range(36) if x % 4 == 2 and (2*x-6-tag) % 9 == 0]
        require(solutions == [residue] and (residue+4*tag) % 36 == 30, "true residue")
    require(16 + 4*4 < 36, "integer lift")
    floor = 77_000_000
    require(2**26 < floor < 2**27 and F(2, 3)*floor > 50_000_000, "log tangent")
    require(floor > 6*175/(6-F(559, 100)), "elementary period lower bound")
    gamma_lo, rate = F(158496, 100000), F(468, 1000)
    for eta, exponent, loss, margin in [
        (F(65947, 100000), F(50564, 10000), 400, 200000),
        (F(60408, 100000), F(559, 100), 175, 20000),
    ]:
        n = (floor+6)/gamma_lo+2
        bound = 6*27+2+rate*(eta*n+1)
        slope = F(6, 50_000_000)+rate*eta/gamma_lo
        require((floor-loss)/exponent-bound > margin, "height join")
        require(slope < 1/exponent, "tail slope")
    print("Four-sum lift modulo 36 and both all-height spread joins verified.")


if __name__ == "__main__":
    main()
