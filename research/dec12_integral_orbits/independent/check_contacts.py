"""Exact elementary comparisons in CONTACTS.md, followed by numerical illustrations."""
from fractions import Fraction as F
from math import log


def log_bounds(x):
    """Enclose log(x) by the atanh series and a geometric remainder."""
    z = (x - 1) / (x + 1)
    assert 0 <= z < 1
    m = 30
    low = 2*sum(z**(2*i + 1)/(2*i + 1) for i in range(m))
    return low, low + 2*z**(2*m+1)/((2*m+1)*(1-z*z))


def root_upper(x, degree):
    scale = 10**7
    lo, hi = 0, scale
    assert 0 < x < 1
    while hi - lo > 1:
        mid = (lo + hi)//2
        if F(mid, scale)**degree <= x:
            lo = mid
        else:
            hi = mid
    return F(hi, scale)


def exact_checks():
    al, ah = log_bounds(F(2))
    bl, bh = log_bounds(F(3))
    assert F(630, 1000) < al/bh < ah/bl < F(631, 1000)
    # Threshold checks x(5/4)>.56 and x(8/5)>.53.
    for u, v, x, y in [(5, 4, F(56, 100), F(631, 1000)),
                        (8, 5, F(53, 100), F(70, 100))]:
        assert root_upper((1-x)**u, v) + root_upper(3**(u-v)*x**u, v) < 1
        assert (1-x)**u < (1-y)**v
    assert 2*F(6, 100)**2 / (ah-F(56, 100)*bl) > F(9, 100)
    assert 1/(F(631, 1000)*F(369, 1000)) < F(44, 10)
    assert F(22, 10)*F(131, 1000)**2 / al < F(6, 100)
    assert 4**8 > 3**10
    imax = F(3, 4)*bh-al
    assert imax/al < F(19, 100)
    assert F(1, 2)*bh*F(19, 100) < F(12, 100)
    assert (1 + imax/(F(7, 10)*bl-ah))/al < 5
    assert F(1, 2)*bh*5*F(3, 100) < 1
    print("All elementary rational comparisons passed")


def zero(function, lo, hi):
    assert function(lo) * function(hi) <= 0
    for _ in range(65):
        mid = (lo + hi)/2
        if function(lo) * function(mid) <= 0:
            hi = mid
        else:
            lo = mid
    return (lo+hi)/2


def entropy(x):
    return -x*log(x) - (1-x)*log(1-x)


def illustrate(theta):
    a, b = log(2), log(3)
    kappa = 1-theta*b/a

    def mix(q):
        x = zero(lambda x: (1-x)**q+3**(q-1)*x**q-1, .35, .8)
        y = 3**(q-1)*x**q
        w = (y-theta)/(y-x)
        A = w*entropy(x) + (1-w)*entropy(y)
        return w*(entropy(x)-x*b)-kappa*A, x, y, A

    q = zero(lambda t: mix(t)[0], 1.12, 1.75)
    _, x, y, A = mix(q)
    p = zero(lambda p: -(1-theta)*log(1-p)-theta*log(3*p)-kappa*A, .5, theta)
    assert .5 < x < theta < a/b < y < .75
    assert entropy(x) > x*b and entropy(y) < y*b
    assert .5 < p < theta
    T = q*log(x/(1-x))+(q-1)*b
    assert 0 < T-(q-1)*(b+.5) < T-(q-1)*(b*A/a+.5) < .5
    print(f"{theta:.3f}   {q:.8f}   {x:.8f}   {y:.8f}   {A/a:.8f}   {p:.8f}")


if __name__ == "__main__":
    exact_checks()
    print("Illustrations, using floating point")
    print("theta   q            low          high         A/log(2)     p0")
    for threshold in (.556, .6, .61, .62, .63):
        illustrate(threshold)
