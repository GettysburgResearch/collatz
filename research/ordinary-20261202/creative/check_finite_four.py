"""All-valuation finite odd spread using shortened matched two-sum codes."""
from math import isqrt
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coordinator"))
from check_bounded_interval import (log_bracket, require, smallest_denominator,
                                    verify_partial_quotients)


WINDOW = 1 << 15
HEIGHT_BITS = 65_536


def paired_sidons(dimer_count, singleton_count):
    """Integer upper bound from equal-prefix ordered differences."""
    best = 3**dimer_count * 2**singleton_count
    for d in range(dimer_count + 1):
        for b in range(singleton_count + 1):
            prefixes = 3**d * 2**b
            differences = 7**(dimer_count-d) * 3**(singleton_count-b)
            upper = (prefixes + isqrt(prefixes**2 + 4*prefixes*differences)) // 2
            best = min(best, upper)
    return best


def finite_join():
    (a, b), (c, d) = log_bracket(1024)
    require(smallest_denominator(a, b, (c<<72)+d, d<<72) > 2**35,
            "all periods on the verified complement")
    best_margin = None
    for octave in range(71, 256):
        low, high = 1 << octave, 1 << (octave + 1)
        required = smallest_denominator(10*high*a+b, 10*high*b,
                                        2*low*c+d, 2*low*d)
        power = 1
        n = 0
        while WINDOW * (1 << (power.bit_length()-1)) <= 3*high:
            power *= 3
            n += 1
        floor_exponent = (power//3).bit_length()-1
        require((n-1)*(2*low*c+d) < (floor_exponent+1)*2*low*d,
                "last-pair calendar boundary")
        t = 2*(n-1)-floor_exponent
        cap = paired_sidons(t, n-2*t)
        upper = WINDOW * cap
        require(upper < required, ("small height", octave, upper, required))
        if best_margin is None or required*best_margin[2] < best_margin[1]*upper:
            best_margin = octave, required, upper, n
    return best_margin


def elementary_bounds():
    # The rational inequalities quoted for log2 3, log2 6, log2(12/7)
    # and log2(21) can all be checked without real exponentiation.
    require(2**1584 < 3**1000 < 2**1585, "gamma")
    require(6**1000 < 2**2586, "log2(6)")
    require(12**1000 > 7**1000 * 2**777, "log2(12/7)")
    require(21 < 2**5, "fourier-free prefactor")
    # z >= 71, log2(n+1) <= z/10 and log2 p < .624z+3.
    require(1000*829 < 524*1584, "coarse word slope")
    require((1000-624)*71-3000 > 23000, "coarse p/s")
    # At z>=71 one has 1/p<2^-35 and p/(2s)<2^-24.
    rank_error_numerator = 2**20 + 1 + 2**11  # denominator 2^35
    rank_error_denominator = 1 << 35
    require(rank_error_numerator * 1000 < rank_error_denominator, "small exponent")
    require(
        (39999*2**71 + 20000)
        * (1000*rank_error_denominator + 701*rank_error_numerator)
        < 40000*2**71 * 1000*rank_error_denominator,
        "first window below twice the minimum",
    )
    require(4*701*(2**24+WINDOW) < 3000*2**24, "pair sum diameter")
    require(2586*1000-413*777 < 4*568*1000, "matched block slope")
    require(568*1000 < 360*1584, "period slope")
    require((32768+2)*2**42 < 2**71, "upper finite height constants")
    require(21*100 + 36*HEIGHT_BITS < 50*HEIGHT_BITS, "CF denominator cut")


if __name__ == "__main__":
    elementary_bounds()
    print("185 exact low-octave joins, worst (octave, denominator bound, period cap, n)",
          finite_join(), flush=True)
    print("high-octave CF count and largest quotient", verify_partial_quotients(HEIGHT_BITS))
