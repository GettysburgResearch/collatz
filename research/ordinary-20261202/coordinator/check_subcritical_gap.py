"""Integer and rational joins in the power-scale physical-width calculation."""
from fractions import Fraction as F
from check_bounded_interval import require


def margin(z):
    upper = F(z, 46) + 3 + F(468, 1000) * (
        F(59247, 100000) * ((z + 4) / F(158496, 100000) + 2) + 4)
    return (z - 1) / F(5055, 1000) - upper


if __name__ == "__main__":
    z = 65536
    require(256**1000 < 70**1000 * 2**1872, "four-sum finite rate")
    require(F(z, 46) > 6 * 16 and F(1, 46) > F(6, 32768), "degree bound")
    require(F(z, 10) - 5 > F(z, 46) + 4, "upper-period error")
    require((z - 1) / F(5055, 1000) > F(z, 46) + 4, "reciprocal-period error")
    require(F(z, 46) - 4 > 1400, "uniform gap consequence")
    require(margin(z) > 60 and margin(z + 1) > margin(z), "tail contradiction")
    print("effective join margin", margin(z))
