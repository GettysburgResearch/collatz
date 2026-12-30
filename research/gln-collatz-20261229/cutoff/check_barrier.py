"""Exact rational enclosures for the slope and the channel constants in Barrier."""
from fractions import Fraction as F


def ln(z):
    z = F(z)
    assert 1 <= z <= 4
    r = (z-1)/(z+1)
    # Positive tail bounded by geometric progression.
    N = 48
    lo = 2*sum(r**(2*j+1)/(2*j+1) for j in range(N))
    return lo, lo + 2*r**(2*N+1)/((2*N+1)*(1-r*r))


def ratio(x, y):
    l, h = ln(x)
    u, v = ln(y)
    return l/v, h/u


def check():
    beta = F("1.641795")
    # H(beta) = ln(beta)+ (beta-1) ln(beta/(beta-1)).
    assert ln(beta)[0]+(beta-1)*ln(beta/(beta-1))[0] > ln(3)[1]
    c = F(".03462")
    assert 1-ratio(3, 2)[0]/beta < c
    pp = ((F(".604"), F(".458")), (F(".627"), F(".439")))
    tau = c/(1-pp[0][1])
    D = []
    for p, a in pp:
        assert (2/(1-2*a)-1)*(1-2*p)**2 <= 1
        d, e = ratio(p/(1-p), 3)
        B = ratio(1/(1-p), 2)[1]-d
        D.append((d, e))
        g = (1-B-D[0][1]*(c if len(D) == 1 else tau*c))/(1-a)
        print("p, a, d, B, gain", float(p), float(a), float(d), float(B), float(g))
        assert g > F(".0637")
    assert D[1][0]-pp[1][1] > D[0][1]*tau
    print("All slope and entropy coefficient checks passed")


if __name__ == "__main__":
    check()
