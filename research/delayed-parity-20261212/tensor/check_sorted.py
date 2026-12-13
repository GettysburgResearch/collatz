"""Exact checks for SORTED.md, BALANCE.md and GAPS.md with the standard library."""

from fractions import Fraction as Q
from pathlib import Path
import subprocess
import tempfile

from check_fourier import angle_bounds, log_bounds, require


# power, increment over 1, upper price at zero, usable slope, ternary fraction
BINARY = {
    550: (32, 200, 96935, 18266, 1616),
    570: (24, 2410, 96112, 25656, 3756),
    580: (20, 5050, 95792, 29381, 4834),
    600: (12, 2600, 95302, 36908, 7013),
    645: (6, 3310, 95098, 12686, 0),
}
GAPS = {621: (9, 5560, 0, 0, 0)}
TERNARY = (2, 2090, 95048, 47227, 0)
BILLIONTHS = {550: 166523, 570: 2514493, 580: 5549300, 600: 2718991, 645: 3520737, 621: 6164330}


def check_increment(out):
    rows = {**BINARY, **GAPS}
    sizes = dict.fromkeys(rows, 0)
    numerators = dict.fromkeys(rows, 0)
    for row in out.splitlines():
        p, b, a, count = map(int, row.split())
        k = rows[p][0]
        require(min(a, b, count) > 0, "histogram")
        sizes[p] += count
        numerators[p] += count * ((b+a)**k + (b-a)**k - 2*b**k)
    for p, (k, increment, *_) in rows.items():
        require(sizes[p] == 2**19, "number of entries")
        coeff = Q(numerators[p], 2**20 * 100000**k)
        rate = 1 + Q(increment, 10**6)
        require(coeff <= Q(BILLIONTHS[p], 10**9) < (rate-1)*rate**19, "moment coefficient")
        print("Power", k, "at", p, "per mille, upper increment coefficient in billionths",
              -(-coeff.numerator*10**9//coeff.denominator))


def check_precision():
    # Recheck the constant for the first seed angle.
    left, right = angle_bounds(Q(1, 5))
    small, large = angle_bounds(Q(1, 239))
    wanted = 226375608064910088
    require((16*left-4*large)*2**56 > wanted and
            (16*right-4*small)*2**56 < wanted+1, "circle constant")
    s = 2**45
    root = Q(1, 5*10**10)
    require(Q(18*2**20, 2**60) + Q(2, s) < root, "root bound")
    err = 20*(2*root + Q(4, s))
    require(err < Q(1, 10**9), "transform bound")
    size = 2**20
    require((1 + Q(29, 100)**2)**20 < 6, "Parseval bound")
    sq = 2*err*2510 + size*(err**2 + Q(1, s))
    require(size*6 < 2510**2 and sq < Q(1, 200000), "sum of square errors")
    total = (sq + Q(2*size, s))*(1+root)**20 + 6*((1+root)**20-1)
    require(total < Q(1, 100000), "final error")


def check_prices():
    ln_two_lo, ln_two_hi = log_bounds(Q(2))
    ln_three_lo, ln_three_hi = log_bounds(Q(3))
    for p, (k, inc, b, slope, z) in {**BINARY, 627: TERNARY}.items():
        price = log_bounds(Q(1000, 1000-p))[1]/ln_two_lo
        u, v = log_bounds(Q(p, 1000-p))
        growth = log_bounds(1+Q(inc, 10**6))[1]/(2*k)
        if p == 627:
            u -= growth
        else:
            price += growth/ln_two_lo
        require(price-u/ln_three_hi < Q(b, 10**5), "price at zero")
        if p in (627, 645):
            charge = Q(5, 12) if p == 645 else 0
            require(u/ln_three_hi - charge > Q(slope, 10**5), "positive slope")
        else:
            require(v/ln_three_lo < Q(slope, 10**5), "negative slope")
            require((10000-z)*BINARY[645][3] + z*TERNARY[3] >= 10000*slope,
                    "slope order")

    # Low grades.
    require(log_bounds(Q(5, 4))[1] < Q(322, 1000)*ln_two_lo, "tangent")
    require(ln_three_lo > Q(158, 100)*ln_two_hi, "gamma")
    require(log_bounds(Q(3, 2))[1] < Q(585, 1000)*ln_two_lo, "log 1.5")
    require(Q(585, 1000) + Q(1, 2)/Q(158, 100) < Q(903, 1000),
            "entropy bound using the tangent at 1/3")
    a, g = Q(322, 1000), Q(158, 100)
    require(a + (2-a*g)**2/(8*g) < Q(1, 2), "entropy times 1-gamma q")


def check_mixing():
    d, b = Q(9, 41), Q(95382, 100000)
    profiles = []
    for k, _, price, _, z in BINARY.values():
        if k == 6:
            continue
        w = Q(z, 10**4)
        down = Q(1, k), Q(price, 100000)
        up = w/2+(1-w)/6, (w*TERNARY[2]+(1-w)*BINARY[645][2])/100000
        profiles.append((down, up))

    def point(i, t):
        (u, v), (x, y) = profiles[i]
        return u+(x-u)*t, v+(y-v)*t

    def crossing(i):
        p, q = point(i, 0)[0], point(i, 1)[0]
        require(p < d < q, "capacity crossing")
        return (d-p)/(q-p)

    def quadratic_minimum(f, left, right):
        c = f(0)
        a = (f(1)+f(-1))/2-c
        slope = f(1)-c-a
        minimum = min(f(left), f(right))
        if a > 0 and left < -slope/(2*a) < right:
            minimum = min(minimum, c-slope**2/(4*a))
        return minimum

    require(point(0, Q(99, 100))[0] <= d, "top covered")
    for i in range(3):
        def gap(t):
            x, y = point(i, t)
            u, v = point(i+1, t)
            return (u-x)*b - (u-d)*y - (d-x)*v
        require(all(point(i, t)[0] < point(i+1, t)[0] for t in (0, 1)),
                "profile order")
        left, right = crossing(i+1), crossing(i)
        require(left < right and quadratic_minimum(gap, left, right) > 0,
                "interpolated price")

    require(max(point(3, t)[1] for t in (0, 1)) < b, "bottom price")
    require(Q(1, 100)+Q(99, 100*6) < d and
            Q(1, 100)+Q(99, 100)*Q(BINARY[645][2], 10**5) < b,
            "top price")
    saving = Q(41, 25)*(1-b)-Q(1, 10**7)
    require(saving > Q(7570, 10**5), "saving")
    print("BALANCE lower saving before sublinear losses", saving)


def check_gaps():
    ln_two_lo, _ = log_bounds(Q(2))
    _, ln_three_hi = log_bounds(Q(3))
    for p, k, inc, horizon, target in (
            (621, *GAPS[621][:2], 170, Q(".08873")),
            (645, *BINARY[645][:2], 8, Q(".0840"))):
        length = Q(2*k, k+1)
        slope = log_bounds(Q(p, 1000-p))[0]/ln_three_hi
        charge = Q(k-1, 2*k)
        upper = (log_bounds(Q(1000, 1000-p))[1]
                 + log_bounds(1+Q(inc, 10**6))[1]/(2*k))/ln_two_lo
        require(slope < 1 and slope*(1-length/horizon) > charge,
                "slope pays for selected drops")
        saving = length*(1+slope-upper)-2*Q(1, 10**7)
        require(saving > target, "GAPS saving")
        print("GAPS lower saving in billionths at horizon", horizon,
              saving.numerator*10**9//saving.denominator)


def run_control():
    src = Path(__file__).with_suffix(".cpp")
    with tempfile.TemporaryDirectory() as work:
        exe = Path(work) / "sorted"
        subprocess.run(["c++", "-std=c++17", "-O3", str(src), "-o", str(exe)],
                       check=True)
        out = subprocess.check_output([str(exe)])
    check_increment(out)


if __name__ == "__main__":
    check_precision()
    run_control()
    check_prices()
    check_mixing()
    check_gaps()
