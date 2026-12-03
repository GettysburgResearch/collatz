"""Verify the rational margins used in the all-height upper-tail proof."""
from fractions import Fraction as F
from check_bounded_interval import log_bracket, require


def check():
    (a,b),(c,d) = log_bracket(256)
    gamma_low = F(a,b)
    rho_high = F(c,d) + F(1,2**128)
    require(F(1584,1000) < gamma_low < rho_high < 2, 'clock bracket')
    require(7**16 < 8**15, 'three-bit grouping exponent')
    require(28*2**100 < 2**4096 and 12000*5055 < (65536-1)*1000,
            'large and small period margins')
    require(147**1000 < 100**1000 * 2**556, 'physical to angular width')
    require(F(1,8192)+F(1,2**17) < F(1,4096), 'left margin')
    require(F(556,1000)+F(1,2**17) < F(5561,10000), 'right margin')
    width = F(1,4096) + F(5561,10000)
    unit = (-170*rho_high + 270, -170*gamma_low + 270)
    require(0 < width < F(55635,100000) < unit[0] <= unit[1] < F(557,1000),
            'bounded remainder interval')
    require(width < gamma_low-1, 'winding-one separation')
    require(max(abs(gamma_low-F(84,53)), abs(rho_high-F(84,53))) < F(1,53**2),
            '53-point comparison')
    require(16**25 < 5**25 * 2**42, 'three-sum collision exponent')
    def difference(z):
        return (z-1)/F(5055,1000) - 14 - F(56,100)*(F(557,1000)*((z+4)/F(1584,1000)+2)+35)
    margin = difference(65536)
    require(margin > 20 and difference(65537)>margin, 'tail contradiction')
    return margin


if __name__ == '__main__':
    print('All exact tail inequalities passed. Bit margin at the join =', check())
