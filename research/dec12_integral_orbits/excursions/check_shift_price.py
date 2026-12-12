"""Certify lower endpoints for SHIFT_PRICE using integer series arithmetic."""
from fractions import Fraction as F

# m, a tangent point to binary entropy, a lower bound for B_m.
rows = (
    (1, "0.39442924422", "7.488638"),
    (F(3, 2), "0.41059851961", "8.881577"),
    (F(4, 3), "0.40579695271", "8.418679"),
    (2, "0.42243151536", "10.264128"),
    (3, "0.43862309443", "13.011508"),
    (4, "0.44919971569", "15.745671"),
    (5, "0.45665783285", "18.472532"),
    (6, "0.46220214608", "21.194926"),
)


def ln(x):
    """Lower and upper bounds for natural log, x rational >= 1."""
    assert x >= 1
    u = (x - 1) / (x + 1)
    n = 36
    s = 2*sum(u**j/j for j in range(1, 2*n, 2))
    return s, s + 2*u**(2*n+1)/((2*n+1)*(1-u*u))


lo, hi = ln(F(2))
cl, ch = ln(F(3, 2))
assert cl > F("0.5849")*hi and ch < F("0.585")*lo
for m, v, lower in rows:
    x = F(v)
    # Natural log form. z = lower * c * delta.
    z = F(lower)*(ch/lo)*ch/(cl+lo)
    assert z*ln(1/(1-x))[1] < cl*(m+1)
    assert z*ln(1/x)[1] < cl*(m+1)+lo
    print("Certified", m, lower)


# Elementary auxiliary inequalities used in the proof.
def entropy_upper(x):
    x = F(x)
    return (x*ln(1/x)[1]+(1-x)*ln(1/(1-x))[1])/lo


assert entropy_upper("0.18") < F("0.7")
assert entropy_upper("0.8") < F("0.8")
assert F("0.18")*ln(F(50, 9))[1] < F("0.45")*lo
assert F("0.82")**50 * 3**9 < 1
assert ln(F(3))[0] > 1

# Lower bounds for MERGED_MASK. A tangent estimate for H(1/gamma)
# at 0.631 bounds its reciprocal from below.
x = F("0.631")
alpha_hi = hi/(hi + cl)
alpha_lo = lo/(lo + ch)
h0 = lo / ((1-alpha_lo)*ln(1/(1-x))[1] + alpha_hi*ln(1/x)[1])
delta_hi = ch/(lo+ch)
base = [F(b) for m, _, b in rows if isinstance(m, int)]
merged = ("7.4886", "10.3408", "13.1163", "15.8637", "18.5979", "21.3247")
floor = ("7.5298", "10.3865", "13.1620", "15.9093", "18.6435", "21.3704")
for i, (r, f) in enumerate(zip(merged, floor)):
    add = 1/(delta_hi*(ch/lo)) if i == 0 else base[i-1]
    assert max(base[i], add + h0/delta_hi) > F(r)
    assert add + 1/F("0.935")/delta_hi > F(f)
    print("Merged masks", i+1, r, f)
