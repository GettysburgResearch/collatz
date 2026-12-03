"""Exact comparison for the equal-prefix fourth-sum entropy bound."""

from fractions import Fraction as F
from itertools import product
from collections import Counter

from check_binary_four_sum_path import log2_bounds, require


def ratio_bounds(a, b):
    al, ah = log2_bounds(a)
    bl, bh = log2_bounds(b)
    return al-bh, ah-bl


def constants():
    r_lo, r_hi = ratio_bounds(8, 3)
    t_lo, t_hi = ratio_bounds(27, 5)
    # A mixture of two-sum autocorrelations. Replacing all individual digit
    # costs by their rational upper bounds gives a pointwise upper bound first.
    h0,h1,h2 = [ratio_bounds(1000, x)[1] for x in (346,183,144)]
    require(h0 < h1 < h2, "digit costs")
    v, w = h1-h0, h2-h0
    linear, curvature = 2*v-w, 2*v-w/2
    require(curvature > 0 and 0 < linear < 2*curvature, "interior maximum")
    upper = h0+w/2+linear**2/(4*curvature)
    nu = F(2231634,10**6)
    require(upper < nu, "signed suffix entropy")
    require(nu*r_hi/(2*(nu+r_hi)) < F(432977,10**6), "binary coefficient")
    require(nu*t_hi/(2*(nu+r_lo)) < F(744443,10**6), "triangle coefficient")
    gamma_lo,gamma_hi = log2_bounds(3)
    eta_lo, eta_hi = ratio_bounds(171,100)
    u,t = 2*(gamma_hi-1)-eta_lo, eta_hi-(gamma_lo-1)
    energy = F(432977,10**6)*u+F(744443,10**6)*t
    require(energy/gamma_lo < 1/F(50564,10000), "coding slope at ratio 3.42")
    alpha_lo, alpha_hi = gamma_lo-1, gamma_hi-1+F(1,2**100)
    theta_lo, theta_hi = 15*alpha_lo-8, 15*alpha_hi-8
    tau_lo, tau_hi = 14*alpha_lo-8, 14*alpha_hi-8
    require(theta_lo > eta_hi+F(2,20000) and theta_hi<F(77445,100000),
            "actual widened rotation interval")
    require(t_hi*(1000*tau_hi+14)<nu*(1000*(theta_lo-2*tau_hi)-43)
            and t_hi*tau_hi<nu*(theta_lo-2*tau_hi), "all native triangles fit the prefix")
    rb, rt = F(432977,10**6), F(744443,10**6)
    cost = rb*theta_hi-(2*rb-rt)*tau_lo
    constants = 6*cost+15*rb+(2*rb-rt)*(14+tau_lo)+5
    z0 = 77000000
    gap = 1/F(50564,10000)-cost/gamma_lo
    require(27 > log2_bounds(z0+2)[1] and gap > F(8,2**25),
            "logarithmic overhead decreases relative to the clock")
    require(gap*z0-400/F(50564,10000)-constants-8*27>50000,
            "all-height coding gap above the finite calculation")
    return upper


def physical_quads():
    # The simplex is a B4 code. Equal prefix singletons need not give
    # distinct differences when the two pairs share one full word.
    code = [(0,0,0,0)] + [tuple(int(i==j) for i in range(4)) for j in range(4)]
    disjoint = Counter()
    shared = Counter()
    for a,b,c,d in product(code, repeat=4):
        diff = tuple(x+y-z-w for x,y,z,w in zip(a,b,c,d))
        if diff[0] != 0:
            continue
        dest = disjoint if {a,b}.isdisjoint({c,d}) else shared
        dest[diff[1:]] += 1
    require(max(disjoint.values()) == 4 and max(shared.values()) > 4,
            "the two overlap cases really differ")


if __name__ == "__main__":
    bound = constants()
    physical_quads()
    print("suffix entropy below 2.231634; rates below .432977 per bit and .744443 per triangle")
