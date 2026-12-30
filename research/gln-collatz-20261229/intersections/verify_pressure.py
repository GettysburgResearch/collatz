"""Check the scalar pressure arithmetic from integer upper moments.
Run box_costs.cpp as described in Pressure.md to regenerate box_costs.txt.
"""
from fractions import Fraction as F
from pathlib import Path
import sys


def ln_interval(x):
    """Rational bounds for natural log on [1,2] by the atanh series."""
    x = F(x)
    assert 1 <= x <= 2
    y = (x-1)/(x+1)
    lower = 2*sum(y**(2*j+1)/(2*j+1) for j in range(22))
    return lower, lower + 2*y**45/(45*(1-y*y))


LN2_LO, LN2_HI = ln_interval(2)


def logs(x):
    """Bounds in bits rounded outward to 1e-11."""
    x = F(x)
    e = x.numerator.bit_length() - x.denominator.bit_length()
    if x < F(2)**e:
        e -= 1
    lo, hi = ln_interval(x/F(2)**e)
    d = 10**11
    return e+F((lo*d)//LN2_HI,d), e-F((-hi*d)//LN2_LO,d)


def main(path):
    gamma = logs(3)[1]
    t = F(12,7)
    costs = [logs(1+t)[1]-logs(t)[0]/gamma]
    samples = []
    for line in Path(path).read_text().splitlines():
        r, s, length, p, q, bits, moment = map(int,line.split())
        assert r == len(costs) and s >= 2 and p > q >= 1
        upper = ((logs(moment)[1]-bits)/length
                 - (1<<r)*s*logs(F(p,q))[0]/gamma)
        costs.append(upper)
        samples.append(s)
    assert len(costs) == 7
    coeffs = [F(1)]
    for s in samples[::-1]:
        tau = coeffs[0]/s + sum(coeffs[1:])
        coeffs = [(1-tau)/2, coeffs[0]/(2*s)] + [c/2 for c in coeffs[1:]]
    # Slot identities in Pressure.md are independent checks on the coefficients.
    for depth in range(len(coeffs)):
        used = sum(coeffs[depth+1:])
        used += coeffs[depth]*(samples[depth-1] if depth else 1)
        assert used == F(1, 2**min(depth+1,len(samples)))
    for r,(w,c) in enumerate(zip(coeffs,costs)):
        print(r, w, f"{float(c):.10f}")
    total = sum(c*w for w,c in zip(coeffs,costs))
    print(total, f"{float(total):.10f}")
    assert total < F(906,1000)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("box_costs.txt"))
