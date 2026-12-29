"""Upper sums for the cycle pressure. Every certificate comparison uses integers."""
from fractions import Fraction as Q

BITS = 72
UNIT = 1 << BITS
PRECISION = 34
DEN = 1 << PRECISION
SCALE = 1 << 40
GRID = 1024
TOP = 10


def ceil_div(a, b):
    return (a+b-1)//b


def log_upper(a, b):
    """For 1 <= a/b <= 2, return an upper bound on DEN log2(a/b)."""
    assert b <= a <= 2*b
    x = ceil_div(a*UNIT, b)
    if x == 2*UNIT:
        return DEN
    result = 0
    for _ in range(PRECISION):
        x = ceil_div(x*x, UNIT)
        result *= 2
        if x >= 2*UNIT:
            result += 1
            x = (x+1)//2
        assert UNIT <= x < 2*UNIT
    return result + 1


def pressure_log(x):
    """Upper bound on DEN log2(x / 2^TOP) for an integer x >= 2^TOP."""
    s = x.bit_length()-1
    assert s >= TOP
    return (s-TOP)*DEN+log_upper(x, 1 << s)


def powers():
    """Upper bounds on SCALE * 2^(i/GRID), 0 <= i <= 4 GRID."""
    a, b = SCALE, 2*SCALE
    target = 2*SCALE**GRID
    while b-a > 1:
        c = (a+b)//2
        if c**GRID >= target:
            b = c
        else:
            a = c
    assert b**GRID >= target
    out = [SCALE]
    for _ in range(4*GRID):
        out.append(ceil_div(b*out[-1], SCALE))
    return out


EXP = powers()


def fold(x):
    """Power-of-two normalization of a rational to [1,2)."""
    while x < 1:
        x *= 2
    while x >= 2:
        x /= 2
    return x


def cuts(d, threshold):
    pts = {Q(1), Q(2)}
    x = Q(1)
    for _ in range(d):
        if threshold:
            pts.add(fold(x*threshold))
        x = fold(2*x/3)
        pts.add(x)
    return sorted(pts)


def cell(d, tilt, threshold, left):
    # The phase ray is right-continuous. Every cost factor is maximized
    # at this left endpoint, and every height transition is constant.
    coeff = []
    a, b = left.numerator, left.denominator
    tn, td = tilt.numerator, tilt.denominator
    if threshold:
        assert td in (1, 2)
        power = EXP[GRID*tn//td] if td != 1 else (SCALE << tn)
        num, den = threshold.numerator, threshold.denominator
        assert threshold <= 4
    for _ in range(d):
        carry = int(3*a >= 4*b)
        if threshold:
            weights = [power if (a << h)*den < b*num else SCALE for h in (0,1)]
            weights += [SCALE]*TOP
        else:
            weights = [EXP[ceil_div(GRID*tn*b, (td*a) << h)] for h in range(TOP+2)]
        coeff.append((carry, weights))
        a *= 3
        b <<= 1+carry
        assert b <= a < 2*b
    # vector bounds the unnormalized partition sum with terminal weight 2^h.
    v = [1 << h for h in range(TOP+1)]
    sup = 1 << TOP
    for carry, weights in reversed(coeff):
        prefix = []
        s = 0
        for u in v:
            s += u
            prefix.append(s)
        if carry:
            prefix.append(s+2*sup)
        v = [ceil_div(weights[h]*prefix[h+carry], SCALE) for h in range(TOP+1)]
        tail = ceil_div(weights[TOP+1]*(sup << (1+carry)), SCALE)
        sup = max(tail, max(x << (TOP-h) for h, x in enumerate(v)))
    return pressure_log(sup)


def certified(d, tilt, threshold):
    pts = cuts(d, threshold)
    total = 0
    for left, right in zip(pts, pts[1:]):
        width = right/left
        weight = log_upper(width.numerator, width.denominator)
        total += weight*cell(d, tilt, threshold, left)
    return Q(total, DEN**2*d)


def rounded_up(x):
    return ceil_div(x.numerator*10**7, x.denominator)


if __name__ == "__main__":
    # Lower bound on log2(3) from log2(4/3) with outward rounding.
    entropy = (2-Q(log_upper(4, 3), DEN))/2
    print("B threshold tilt  pressure_upper_x10^7  occupation_upper_x10^7", flush=True)
    for length, cut, tilt in [
            (96, 2, Q(3, 2)), (96, Q(5, 2), 2), (96, 3, Q(5, 2)),
            (96, Q(7, 2), 4), (96, Q(15, 4), 7), (192, Q(19, 5), 10),
            (128, 0, Q(7, 2))]:
        p = certified(length, Q(tilt), Q(cut))
        print(length, cut or "reciprocal", tilt, rounded_up(p),
              rounded_up((p-entropy)/tilt), flush=True)
