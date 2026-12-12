"""Exact parameter bounds and small assignment tests for MINORS.md."""
from fractions import Fraction as Q
from itertools import permutations

assert 81**94639 < 64**100000 < 81**94640
rho = Q(94639, 100000)
delta_min = Q(536, 10000)


def criterion(d, t, lo, hi, r):
    u = (t*t+(1-t)**2)/2+1/(6*(d-1))
    v = u-(rho*t*t+(1-t)**2)/2

    def margin(x):
        return rho*x+rho/2-(1-rho)*(t*d+(x+d)**2/2)-u

    gaps = [margin(lo), margin(hi), delta_min*(lo+1)**2/2-v,
            delta_min*(hi-lo)*((hi+lo)/2+t)-r*v]
    assert min(gaps) > 0
    print(r, "periods, lower bounds for strict margins", *gaps)


criterion(Q("5.4"), Q(".11"), Q("1.27"), Q("23.25"), 381)
criterion(Q("4.34"), Q(1), Q("1.2"), Q("25.43"), 242)
for c, t, threshold in ((Q(11, 40), 0, Q("1.60")), (Q(1, 5), 1, Q(".92"))):
    assert 4*(1-c)**2*(1-2*c) > (threshold*(Q(t*t, 2)+1/(6*c)))**2

# The exact assignment width, including when one weight is zero.
count = 0
for m in range(2, 9):
    for n in range(1, min(m, 6)+1):
        for a in range(n+1):
            sums = [sum((a-i)*k for i, k in enumerate(assignment))
                    for assignment in permutations(range(m+1), n)]
            width = (sum((a-i)*(m-2*i) for i in range(a)) +
                     sum((n-1-a-i)*(m-2*i) for i in range(n-1-a)))
            assert max(sums)-min(sums) == width
            count += 1
print(count, "exact assignment widths")
