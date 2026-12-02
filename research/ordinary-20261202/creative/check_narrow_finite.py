"""Exclude a factor-three odd strip on a finite range of positive cycle minima."""
from pathlib import Path
import sys

# Only generic rational/continued-fraction helpers are shared. The odd strip
# counts here include every possible valuation 1, 2, 3 and use no PR205 guard.
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coordinator"))
from check_bounded_interval import (ceil_div, log3_ceiling, log_bracket, require,
                                    smallest_denominator, verify_partial_quotients)


BLOCK = 256
DEN = 64
RATIONAL_DEN = 1_000_000
CAP_NUM = 3_000_001
HEIGHT_BITS = 65_536


def strip_profile(scale, bins, depth, cap_num=CAP_NUM):
    """Upper counts of reverse words in each normalized terminal bin."""
    rows = [{0: 1} for _ in bins]
    profile = [1]
    power = 1
    for j in range(1, depth + 1):
        power *= 3
        pivot = power.bit_length() - 1
        grades = range(max(j, pivot-2), min(3*j, pivot+2)+1)
        for i, (lo, hi) in enumerate(bins):
            old = rows[i]
            row = {}
            for grade in grades:
                twos = 1 << grade
                if hi*twos < scale*power or RATIONAL_DEN*lo*twos > cap_num*scale*power:
                    continue
                row[grade] = sum(old.get(grade-gap, 0) for gap in (1, 2, 3))
            rows[i] = row
        profile.append(sum(sum(row.values()) for row in rows))
    return profile


def word_bound():
    bins = [(i, min(3*DEN, i+1)) for i in range(DEN, 3*DEN+1)]
    profile = strip_profile(DEN, bins, BLOCK)
    require(profile[-1].bit_length() <= 159, "full unrestricted block")
    for j in range(1, BLOCK):
        bits = min((3**j).bit_length(), profile[j].bit_length())
        require(BLOCK*bits <= 8*BLOCK + 159*j, "residual unrestricted block")
    require(2**(159*5) < 3**(2*BLOCK), "block exponent")
    require(3*1_000_000*BLOCK <= 3*(2**71)-BLOCK, "strip product expansion")
    return profile[-1].bit_length()


def short_octaves():
    (a, b), (c, d) = log_bracket(1024)
    smallest_margin = None
    for exponent in range(71, 192):
        low, high = 1 << exponent, 1 << (exponent+1)
        required = smallest_denominator(7*high*a+b, 7*high*b,
                                        2*low*c+d, 2*low*d)
        top = log3_ceiling(high)
        best = None
        for k in (top-3, top-4, top-5):
            require(1 <= k <= BLOCK, "thin strip product range")
            width = 2*3**k
            bins = [(high+i*width, min(3*high, high+(i+1)*width))
                    for i in range((2*high)//width+1)]
            bound = strip_profile(high, bins, k)[-1]
            best = bound if best is None else min(best, bound)
        require(best < required, ("covered octave", exponent, required, best))
        if smallest_margin is None or required*smallest_margin[2] < smallest_margin[1]*best:
            smallest_margin = exponent, required, best
    return smallest_margin


if __name__ == "__main__":
    print("256-step word count bit length", word_bound(), flush=True)
    octave, numerator, denominator = short_octaves()
    print("121 octaves excluded, least denominator/count ratio at exponent", octave,
          "equals", numerator, "/", denominator, flush=True)
    require((32768+2)*2**20 < 2**39, "upper-octave CF contradiction")
    require(10 + 2*HEIGHT_BITS//5 + 1 < HEIGHT_BITS//2, "convergent cutoff")
    print("high-orbit CF count and largest quotient", verify_partial_quotients(HEIGHT_BITS))
