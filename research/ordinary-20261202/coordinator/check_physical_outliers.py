"""Exact constants and height joins for occupancy by odd states above threshold."""

from fractions import Fraction
from math import gcd, prod
import sys
import check_beyond_four as three

four=three.four
require=three.require


def angular_constants():
    a,q=630138897,397573379
    error=max(abs(q*four.LOG_LOW-a),abs(q*four.LOG_HIGH-a))
    require(gcd(a,q)==1, "reduced comparison grid")
    discrepancy=Fraction(1,q)+2*error+Fraction(2*q,2**72)
    require(discrepancy < Fraction(1,2**28), "all-height angular discrepancy")
    require(discrepancy+Fraction(429,2**34)<Fraction(1,2**25),
            "cost of deleted low windows")
    require(Fraction(365,10**7)-Fraction(1,2**25)>Fraction(361,10**7),
            "lower start extension stays clear")
    require(Fraction(1,2*Fraction(694,1000))-discrepancy-Fraction(1,2*15601)
            -Fraction(1,2**34)>Fraction(72,100), "unrestricted lower clock")
    lower_ln=Fraction(693,1000)
    require((Fraction(1,2*lower_ln)+discrepancy)/(3*lower_ln) < Fraction(7,20),
            "unrestricted upper clock")
    require(1024**1024 < (1023**1023)*2**12, "binary entropy cost")
    require(Fraction(12+2,1)+Fraction(1264,4000)<15, "erased histories")
    require(Fraction(1024,8192)*2+Fraction(2,8192)<Fraction(1,2),
            "at least half the windows return to good endpoints")
    require(2**27*Fraction(1,2**34)<Fraction(1,2), "long clean starts")
    require(Fraction(2**27,2**8193)<Fraction(1,14465969*2**27),
            "a long perturbed calendar has at most one ambiguous floor")
    max_window=max((int(x[5]) if x[0]=="short" else 4*int(x[5]))
                   for line in (four.ROOT/"exact_four_parameters.txt").read_text().splitlines()
                   if line and not line.startswith("#") for x in [line.split()])
    require(max_window+1<=429,"lower terminal")
    require(6**1000<2**2585 and 12**1000>5**1000*2**1263, "full matching energy")
    limiting=(Fraction(2585,1000)-(2-four.LOG_HIGH)*Fraction(1263,1000)
              +(4+Fraction(1264,1000))*Fraction(3564,100000)+Fraction(60,1024))
    require(limiting<3*four.LOG_LOW*Fraction(486,1000), "open residence power")
    require(257**13>2*243**13, "at most thirteen different clocks")
    require(Fraction(1,2*Fraction(694,1000))-discrepancy
            -(Fraction(3564,100000)+discrepancy)/2-Fraction(1,8192)>Fraction(702,1000),
            "all-height narrow-occupation clock")
    print("absolute angular discrepancy bound", float(discrepancy),flush=True)


def middle(low,high):
    _,(length,lists)=four.coarse_result(low,high)
    n=4*length
    require((n+1)*(Fraction(1,15601)+Fraction(1,2**34))<Fraction(1,2),
            "majority of low two-grade windows")
    t=max(0,415*(length-1)//1000-1)
    energy=6**(length-2*t)*15**t
    return (12*(n+1)*energy)**4*prod(lists)<(1<<(2*low-32))


def wide_trial(low,high):
    _,(length,lists,j,upper,threshold)=three.high_trial(low,high,True)
    # The short arithmetic audit covers every possible denominator through 2^32768.
    if high<=65536:
        threshold=(low-16)//2
    upper+=three.ceil_div(15*4*length,1024)+1
    return upper<threshold,(length,lists,j,upper,threshold)


def narrow_trial(low,high,wide):
    _,(length,lists,j,upper,threshold)=three.high_trial(low,high,wide)
    return upper+1<threshold,(length,lists,j,upper+1,threshold)


def main():
    mode=sys.argv[1] if len(sys.argv)>1 else "lower"
    angular_constants()
    if mode=="lower":
        three.cover(512,8192,lambda a,b:(middle(a,b),()),106)
    elif mode=="wide":
        three.cover(8192,68500000,wide_trial,103)
    elif mode=="narrow":
        three.cover(68500000,77000000,lambda a,b:narrow_trial(a,b,False),105)
    else:
        raise ValueError("expected lower, wide, or narrow")


if __name__=="__main__":
    main()
