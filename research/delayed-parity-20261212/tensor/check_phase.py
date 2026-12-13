"""Scalar enclosures and finite stopping checks for PHASE.md and SEGMENTS.md."""

from fractions import Fraction as Q

from check_fourier import log_bounds, require


def logs(x):
    """Enclose log base two for 1/3 <= x <= 3."""
    if x < 1:
        a, b = logs(1/x)
        return -b, -a
    lo, hi = log_bounds(Q(2))
    u, v = log_bounds(x)
    return u/hi, v/lo


def entropy(x):
    a, b = logs(x)
    c, d = logs(1-x)
    return -x*b-(1-x)*d, -x*a-(1-x)*c


def check_scalars():
    beta, p, v = Q(".578"), Q(".5033"), Q(".4966")
    g0, g1 = logs(Q(3))
    require(g1*beta < 1, "strict negative drift")
    tangent = -(1-beta)*logs(1-p)[1] - beta*logs(3*p)[1]
    kappa_beta = 1-entropy(beta)[1]
    require(tangent > (1-g0*beta)*entropy(beta)[1], "strict pressure")
    require(-logs(2*v)[0]/(g0-1) < kappa_beta, "width loss")
    require((1-p)/(1-v)*(1-entropy(v)[1]) > 1-entropy(p)[0], "join")
    print("PHASE strict tangent and width comparisons passed")
    a, b, c = Q(".4995"), Q(".5004"), Q(".000003")
    require(kappa_beta*(1-g1*beta) > logs(Q("1.001"))[1],
            "crossing a time cut")
    # Bounded above on [.4996,.5004] by symmetry and monotonicity.
    require(1-entropy(b)[0] <= c*(1-g1*b), "cost bound")
    require(1-entropy(a)[1] > c*(1-g0*a), "tangent value")
    require(c < -logs(2*a)[1]/(g1-1), "tangent slope")
    require(-logs(2*a)[0]/(g0-1) < kappa_beta, "mixed width loss")
    print("SEGMENTS crossing and tangent comparisons passed")


def check_stopping():
    # beta = 289/500. All power comparisons use integers.
    tests = crossed = 0
    n = 14
    for x in range(2**n):
        q = [0]
        y = x
        for _ in range(n):
            b = y % 2
            q.append(q[-1]+b)
            y = (3**b*y+b)//2
        for ell in range(1, n+2):
            tests += 1
            i = next((a for a in range(n+1) if
                      2**a >= 2**ell * 3**q[a]), n)
            t = max(range(i+1), key=lambda j: 289*j-500*q[j])
            numerator, denominator = 2**ell*3**q[t], 2**t
            require(2*numerator >= denominator, "width undershoot")
            if 2**i >= 2**ell*3**q[i]:
                crossed += 1
                require(numerator <= denominator*2**(i-t), "covered survival")
            require(all(500*(q[j]-q[t]) >= 289*(j-t)
                        for j in range(t, i+1)), "prefix after record")
    print("PHASE finite tests and threshold crossings", tests, crossed)


if __name__ == "__main__":
    check_scalars()
    check_stopping()
