"""Certified scalar bounds and finite signed-case checks for REVERSE.md."""

from fractions import Fraction as Q
from check_band import log_interval, require


def constants():
    lo2, hi2 = log_interval(Q(2))
    lo3, hi3 = log_interval(Q(3))
    gamma = lo3/hi2
    delta = 1-lo2/hi3
    z, c = Q("0.288"), Q("0.6612")
    # All factors in (1-gamma*u)*(a+b*u) are bounded above here
    # on the interval 0 <= u <= 1/log2(3).
    a = log_interval(1/(1-z))[1]/lo2
    b = log_interval((1-z)/z)[1]/lo2
    require(gamma > 1 and a > 0 and b > 0)
    require((b-gamma*a+c)**2 < 4*gamma*b*(c-a))
    require(c*delta*Q("6.8073") < 1+c)
    require(delta**2*Q("7.3414") < 1)
    print("negative discriminant and the reciprocal thresholds verified")


def samples():
    tested = 0
    for D in (1, 3, 7, 9, 15):
        for start in range(-256, 257):
            x, q, carry, a, b = start, 0, 0, 1, 1
            for n in range(33):
                if (2**n)*b > a*(3**q):
                    a, b = 2**n, 3**q
                require(2**n*x == (3**q)*start+D*carry)
                require(0 <= carry <= 2**(n-q)*(3**q-2**q))
                require(b*carry <= a*q*3**q)
                tested += 1
                if x%2:
                    carry = 3*carry + 2**n
                    x = (3*x+D)//2
                    q += 1
                else:
                    x //= 2
    print("signed carry bounds tested on", tested, "prefixes")


if __name__ == "__main__":
    constants()
    samples()
