"""Finite unrestricted strip and sparse valuation-three code budget."""
from fractions import Fraction as F
from pathlib import Path
import sys

run = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(run / "creative"), str(run / "cycles")]
from check_bounded_interval import (log3_ceiling, log_bracket, require,
                                    smallest_denominator, verify_partial_quotients)
from check_narrow_finite import BLOCK, strip_profile
from check_binary_spread import oscillation_bound

CAP = 3_010_001


def finite_strip():
    bins = [(i, min(301, i + 1)) for i in range(100, 302)]
    profile = strip_profile(100, bins, BLOCK, CAP)
    require(profile[-1].bit_length() <= 160, "256-edge full strip")
    for j in range(1, BLOCK):
        bits = min((3**j).bit_length(), profile[j].bit_length())
        require(BLOCK * bits <= 9 * BLOCK + 160 * j, "residual block bound")
    require(2**(160 * 5) < 3**(2 * BLOCK), "period exponent")
    require(CAP * BLOCK < 3 * 2**71, "finite-window product correction")
    (a, b), (c, d) = log_bracket(1024)
    worst = None
    for exponent in range(71, 192):
        low, high = 1 << exponent, 1 << (exponent + 1)
        required = smallest_denominator(7 * high * a + b, 7 * high * b,
                                        2 * low * c + d, 2 * low * d)
        bounds = []
        for skip in (3, 4, 5):
            k = log3_ceiling(high) - skip
            stride = 100 * 2 * 3**k
            bins = [(100 * high + j * stride, min(301 * high, 100 * high + (j + 1) * stride))
                    for j in range((201 * high) // stride + 1)]
            bounds.append(strip_profile(100 * high, bins, k, CAP)[-1])
        count = min(bounds)
        require(count < required, ("small octave", exponent))
        if worst is None or required * worst[2] < worst[1] * count:
            worst = exponent, required, count
    require((32768 + 2) * 2**22 < 2**39, "continued-fraction contradiction")
    require(11 + 2 * 65536 // 5 + 1 < 32768, "continued-fraction cutoff")
    return profile[-1].bit_length(), worst


def coding_budget():
    (a, b), (c, d) = log_bracket(256)
    low, high = F(a, b), F(c, d) + F(1, 2**128)
    base = F(1, 8) - F(1, 7000)
    beta_lo, beta_hi = 316 - 199 * high, 316 - 199 * low
    tau_lo = beta_lo - (2 - low)
    B, T = F(59247, 100000), F(17741, 100000)
    require(301**10000 < 200**10000 * 2**5900, "folded width")
    require(F(1, 8192) + F(1, 2**17) < F(1, 7000), "left margin")
    require(F(1, 8) + F(5900, 10000) + F(1, 2**17) < base + beta_lo,
            "right margin")
    require(0 < beta_lo <= beta_hi < B and tau_lo > T, "arc lengths")
    require(max(oscillation_bound(j, low, high) for j in (198, 199)) < 4,
            "sawtooth discrepancies")
    require(beta_hi < 2 * (2 - high), "disjoint matched pairs")
    alpha_lo, alpha_hi = low - 1, high - 1
    bmax = base + beta_hi - alpha_lo
    require(bmax < 2 - high and 2 - low < base + alpha_lo and bmax + alpha_hi < 1,
            "first two birth windings")
    require(0 < base + 2 * alpha_lo - 1 and bmax + 2 * alpha_hi - 1 < 2 - high,
            "third birth winding")
    require(base + beta_hi < base + 3 * alpha_lo - 1 and bmax + 3 * alpha_hi - 1 < 1,
            "forced fourth row")
    require(base + beta_hi < F(9, 10) and
            bmax + 2 * alpha_hi - 1 < F(9, 10), "zero arc after a birth")
    r, delta = F(16781, 10000), F(3855, 10000)
    require(r * B - delta * T > 0, "positive clock coefficient")

    def margin(z):
        n = (F(z) + 4) / F(158496, 100000) + 2
        log_cost = 6 * (16 + F(z - 65536, 32768))
        code = (r * (B*n + 4) - delta * (T*(n-1) - 4)) / 3
        return (F(z) - 1) / F(5055, 1000) - log_cost - 2 - 15*n/8192 - code

    require(margin(65536) > 20 and margin(65537) > margin(65536),
            "effective all-height contradiction")
    return margin(65536)


if __name__ == "__main__":
    print("upper-tail bit margin", coding_budget(), flush=True)
    print("full block bit length and least lower-octave ratio", finite_strip(), flush=True)
    print("continued-fraction certificate", verify_partial_quotients(65536))
