"""Signed pair excursions and the counting join for a core at least 3q/8."""

from fractions import Fraction

import check_isolated_ones as rank


def main():
    rank.constants()
    gate = 678_065_000
    log_ratio = rank.log_bounds(Fraction(8, 5))[0] / rank.log_bounds(Fraction(2))[1]
    rank.require(rank.Q*log_ratio > gate+1000, "second-one threshold margin")
    excursions = rank.excursions(70, gate)
    rank.require(excursions == (568, 60, 8), "signed excursion calendars")
    arc = (984_000_000, 991_000_000)
    rank.require(rank.forced_arc(90, 8, arc, gate) == 9, "two-sided zero arc")
    gamma_lower = 1 + rank.log_bounds(Fraction(3, 2))[0] / rank.log_bounds(Fraction(2))[1]
    rate = Fraction(2*332, 3*768) / gamma_lower
    rank.require(rate < Fraction(182, 1000), "two-window rate")
    z = 2**26
    lower = Fraction(100*(z-26005), 517)
    rank.require(lower > 1546+Fraction(182*z, 1000)+6*26, "finite clock join")
    rank.require(Fraction(100, 517) > Fraction(182, 1000)+Fraction(6, 2**25),
                 "tail slopes")
    rank.require(Fraction(2*1034, 3*2304)/gamma_lower < Fraction(189, 1000),
                 "full two-window rate")
    rank.require(lower > 4620+Fraction(189*z, 1000)+6*26+275_000,
                 "full Sidon source and elementary clock join")
    rank.require(Fraction(100, 517) > Fraction(189, 1000)+Fraction(6, 2**25),
                 "long full source tail slope")
    print("568 excursion calendars, last age 60, magnitude 8; nine zero-arc calendars")
    print("332-bit native source bound and explicit cubic clock close the tail")


if __name__ == "__main__":
    main()
