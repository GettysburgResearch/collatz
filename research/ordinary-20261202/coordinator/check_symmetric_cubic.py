"""Integer verification for the cubic rational integral and the two period bounds."""

from fractions import Fraction
from math import isqrt, prod


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def chebyshev_floor():
    limit = 100_000
    primes = bytearray(b"\x01") * (limit + 1)
    primes[:2] = b"\x00\x00"
    for factor in range(2, isqrt(limit) + 1):
        if primes[factor]:
            primes[factor * factor :: factor] = bytes((limit - factor * factor) // factor + 1)
    prime_powers = {}
    for prime in range(2, limit + 1):
        if primes[prime]:
            power = prime
            while power <= limit:
                prime_powers[power] = prime
                power *= prime
    lcm = 1
    for endpoint, prime in sorted(prime_powers.items()):
        lcm *= prime
        if 5 * lcm.bit_length() > 8 * endpoint:
            require(lcm**5 < (1 << (8 * endpoint)), "small-height lcm")
    multiplicities = [j - j//2 - j//3 - j//5 + j//30 for j in range(30)]
    require(set(multiplicities) == {0, 1} and multiplicities[1:6] == [1]*5,
            "Chebyshev factorial weights")


def main():
    scale = 20
    roots = (0, 25, 49)
    physical_margin = min(
        scale * (1225 * scale - a - 1)**2
        - 250 * prod(max(abs(a - root * scale), abs(a + 1 - root * scale))
                     for root in roots)
        for a in range(49 * scale)
    )
    require(physical_margin == 19_119_380, "physical interval enclosure")
    require(prod(3600 - r for r in roots) < 2**13 * 2375**2, "coefficient height")
    require(250**25 > 2**199, "physical decay exceeds 7.96 bits per n")
    require(5*49**2 < 16*1176 and 60**4 < 2**24, "moment overheads")

    # Taylor series 2 atanh(1/3) for ln 2 and rational endpoints for the other logs.
    def log_bounds(integer):
        x = Fraction(integer - 1, integer + 1)
        partial = sum((2*x**(2*j+1)/(2*j+1) for j in range(300)), Fraction())
        return partial, partial + 2*x**601/(601*(1-x*x))
    low2, high2 = log_bounds(2)
    require(Fraction(693,1000) < low2 < high2 < Fraction(6932,10000), "ln 2")
    alpha = high2/2 + log_bounds(3)[1]/3 + log_bounds(5)[1]/5 - log_bounds(30)[0]/30
    require(alpha < Fraction(922,1000), "factorial slope")
    chebyshev_floor()
    require(6*(Fraction(924,1000))/5 < Fraction(111,100), "induction")
    require(5 + 10*12 < 200 and 100001 < 2**17 and 17*high2 < 12, "factorial error")
    require(Fraction(5001,1000)**2 < 4*Fraction(19,10000)*3400, "prime-power tail")

    for psi_slope, intercept, clear_slope, clear_intercept, exponent, loss in (
        (Fraction(111,100), 0, Fraction(421,100), 12, Fraction(459,100), 170),
        (Fraction(1002,1000), 3400, Fraction(390,100), 4920, Fraction(417,100), 26000),
    ):
        require(1+2*psi_slope/low2 < clear_slope, "normalization slope")
        require(7+(3*psi_slope+intercept)/low2 < clear_intercept, "normalization intercept")
        decay = Fraction(796,100)-clear_slope
        growth = 13+clear_slope
        require(growth/decay < exponent, "linear-form exponent")
        require(25+clear_intercept+growth*(1+(clear_intercept+9)/decay) < loss,
                "linear-form prefactor")
        print("linear-form exponent and binary prefactor loss", float(exponent), loss)
    print("physical cells", 49*scale, "minimum integer margin", physical_margin)


if __name__ == "__main__":
    main()
