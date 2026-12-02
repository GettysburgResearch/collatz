"""Exact constants, dynamical transitions and coding counts for binary spread."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "coordinator"))
from check_bounded_interval import log_bracket, require


def oscillation_bound(length, low, high):
    """At successive sawtooth breakpoints the right-limit offsets are n*x_j-j."""
    intervals = [(F(0), F(0))]
    for j in range(1, length):
        lo, hi = -j * high, -j * low
        power = lo // 1
        require(power == hi // 1, "fractional part crosses an integer")
        intervals.append((lo - power, hi - power))
    intervals.sort()
    for (_, hi), (next_lo, _) in zip(intervals, intervals[1:]):
        require(hi < next_lo, "unresolved breakpoint order")
    lower = min(length * lo - j for j, (lo, _) in enumerate(intervals))
    upper = max(length * hi - j for j, (_, hi) in enumerate(intervals))
    return 1 + upper - lower


def check_pulse():
    restricted = []
    unrestricted = []
    for u0, v0, u1, v1, u2, v2 in product(range(4), repeat=6):
        if u0 - v0 != 2 or u1 < u0 or v1 < v0:
            continue
        if (3 + u1 - v1) % 4:
            continue
        H2 = (3 + u1 - v1) // 4
        if (3 * H2 + u2 - v2) % 8:
            continue
        unrestricted.append((u0, v0, u1, v1, u2, v2))
        if u2 <= u1 and v2 <= v1:
            restricted.append(unrestricted[-1])
    require(not restricted and unrestricted, "zero departure needs a valuation three")
    return len(unrestricted)


def check():
    (a, b), (c, d) = log_bracket(256)
    low = F(a, b)
    high = F(c, d) + F(1, 2**128)
    require(F(158496, 100000) < low < high < F(158497, 100000), "rotation slope")
    require(7**16 < 8**15 and 28 * 2**100 < 2**4096, "rank error upper bound")
    require(12000 * 5055 < (65536 - 1) * 1000, "rank error lower bound")
    require(1 / F(2**17) > F(1, 2**100) + F(1, 2**12000), "rank accuracy")
    v = F(1, 8)
    start = v - F(1, 7000)
    eps = F(1, 2**17)
    offset = F(1, 8192)
    end_low = start + 64 - 40 * high
    end_high = start + 64 - 40 * low
    require(start + offset + eps < v and offset + eps < v, "left and wrap margins")
    require(1517**10000 < 1000**10000 * 2**6013, "folded width")
    require(v + F(6013, 10000) + eps < end_low and end_high < 1, "right margin")
    require(1517**8 < 500**8 * 2**15, "all labels fold with tag one or two")
    alpha_lo, alpha_hi = low - 1, high - 1
    e_lo, e_hi = 1 - alpha_hi, 1 - alpha_lo
    birth_lo, birth_hi = start, end_high - alpha_lo
    f1_lo, f1_hi = birth_lo + alpha_lo, birth_hi + alpha_hi
    f2_lo, f2_hi = birth_lo + 2 * alpha_lo - 1, birth_hi + 2 * alpha_hi - 1
    f3_lo, f3_hi = birth_lo + 3 * alpha_lo - 1, birth_hi + 3 * alpha_hi - 1
    require(0 <= birth_lo < birth_hi < e_lo and e_hi < f1_lo < f1_hi < 1,
            "first and second windings")
    require(0 < f2_lo < f2_hi < e_lo and end_high < f3_lo < f3_hi < 1,
            "third winding and forced arrival")
    beta_hi = 64 - 40 * low
    tau_lo = 62 - 39 * high
    require(0 < 64 - 40 * high <= beta_hi < F(60151, 100000), "potential length")
    require(F(18645, 100000) < tau_lo <= 62 - 39 * low < 1, "matched length")
    require(beta_hi < 2 * e_lo and start + e_lo > e_hi, "disjoint winding-two pairs")
    oscillations = [oscillation_bound(k, low, high) for k in (39, 40)]
    require(all(x < 3 for x in oscillations), "circle discrepancies")
    options = ((0, 0), (1, 0), (1, 1))
    triples = Counter((sum(z[0] for z in t), sum(z[1] for z in t))
                      for t in product(options, repeat=3))
    require(sum(x*x for x in triples.values()) == 93, "triangle triple energy")
    require(16**10000 < 5**10000 * 2**16781, "binary entropy cost")
    require((16**2 * 31)**10000 > (5**2 * 243)**10000 * 2**3855,
            "pair entropy saving")
    r, delta = F(16781, 10000), F(3855, 10000)
    B, T = F(60151, 100000), F(18645, 100000)
    require(r * B - delta * T > 0, "positive horizon coefficient")

    def margin(z):
        horizon = (F(z) + 4) / F(158496, 100000) + 2
        budget = (r * (B * horizon + 3) - delta * (T * (horizon - 1) - 3)) / 3
        return (F(z) - 1) / F(5055, 1000) - 14 - budget

    require(margin(65536) > 25 and margin(65537) > margin(65536), "all-height tail")
    return margin(65536), oscillations, check_pulse()


if __name__ == "__main__":
    margin, oscillations, loose = check()
    print("Exact join margin in bits:", margin)
    print("Ceilings of the 39- and 40-term oscillation bounds:",
          [-(x.numerator // -x.denominator) for x in oscillations])
    print("Surviving positive-birth count patterns with unrestricted winding two:", loose)
