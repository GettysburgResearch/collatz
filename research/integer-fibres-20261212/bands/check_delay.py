"""Rational upper bounds for the delayed-parity codes, using no floats."""

from fractions import Fraction as Q
from check_band import log_interval, require


def upper_log2(q):
    require(q >= 1)
    return log_interval(q)[1] / log_interval(Q(2))[0]


def constants():
    delta = 1 - Q("0.630929753571457")
    require(1 - delta < log_interval(Q(2))[0] / log_interval(Q(3))[1])

    # Golden ratio upper endpoint.
    z = Q("1.618033988750")
    require(z*z > 1+z)
    golden = delta * upper_log2(z)
    require(golden * Q("3.9028") < 1)

    # Two prefix/feedback code weights. Each bound is affine in p.
    z = Q("0.15595")
    w = Q("0.461485")
    def prefix(p):
        return (1-p)*upper_log2(1/(1-z)) + (delta-p)*upper_log2((1-z)/z)
    def feedback(p):
        return p*upper_log2(1/(1-w)) + (delta-p)*upper_log2((1-w)/w)
    maximum = max((prefix(p)+4*feedback(p))/5 for p in (Q(0), delta))
    require(maximum * Q("3.3954") < 1)
    print("entropy upper bounds < 1/3.9028 and < 1/3.3954")


def predict_test():
    count = 0
    for d in range(2, 11):
        modulus = 1 << (d+1)
        for D in (1, 3, 5, 17):
            observed = {}
            for x in range(1, 4*modulus+1):
                r = D*x % modulus
                if min(r, modulus-r)*4 >= modulus:
                    continue
                y = x
                bits = 0
                for j in range(d):
                    bits += (y%2) << j
                    y = (3*y+1)//2 if y%2 else y//2
                require(observed.setdefault(bits, y%2) == y%2)
                count += 1
    print("tested", count, "aligned inputs")


if __name__ == "__main__":
    constants()
    predict_test()
