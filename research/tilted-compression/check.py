"""Exact finite inequalities in Three.md, Tilt.md, Recycling.md and Omission.md. No asymptotic checks."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product

B = Q(31, 20)
THRESHOLD = Q(".9298")
FUTURE = Q(".623")
ROWS = [  # lower v, reference p, activation lambda, cap, radix
    ("-1",    ".48",  "0",    None, 0),
    ("-.25",  ".53",  ".98",  2,    2),
    ("-.16",  ".545", ".97",  5,    2),
    ("-.13",  ".555", ".966", 6,    2),
    ("-.115", ".56",  ".96",  7,    2),
    ("-.106", ".564", ".955", 8,    2),
    ("-.098", ".57",  ".946", 9,    2),
    ("-.088", ".575", ".939", 10,   2),
    ("-.08",  ".58",  ".931", 11,   2),
    ("-.065", ".59",  ".913", 14,   2),
    ("-.03",  ".61",  ".874", 25,   2),
    ("0",     ".636", ".816", None, 2),
    (".02085",".635", "29/60",None, 3),
]


@lru_cache(None)
def ln(x):
    """Rational enclosures via the odd power series and a geometric tail."""
    t = (Q(x) - 1) / (Q(x) + 1)
    z = 2 * sum(t**i / i for i in range(1, 100, 2))
    e = 2 * abs(t)**101 / (101 * (1 - t*t))
    den = 10**18
    return Q((z-e)*den // 1, den), Q((z+e)*den // 1 + 1, den)


def ratio(x, y):
    values = [a/b for a, b in product(ln(x), ln(y))]
    return min(values), max(values)


def upper_cross(p, v):
    assert 1 + v >= 0
    return ratio(1/(1-p), 2)[1] - (1+v)*ratio(p/(1-p), 3)[0]


def trit(p):
    # Distribution of sum_{j=1}^3 3^{j-1} 2^{-G_1-...-G_j} modulo 27.
    # The three independent gaps need only be known modulo 18, 6, 2.
    def gap(m):
        return [p*(1-p)**j/(1-(1-p)**m) for j in range(m)]

    assert all(pow(2, 2*3**(j-1), 3**j) == 1 for j in (1, 2, 3))
    prob = [Q(0)]*27
    for (a, wa), (b, wb), (c, wc) in product(
            enumerate(gap(18), 1), enumerate(gap(6), 1), enumerate(gap(2), 1)):
        z = (pow(2, -a, 27) + 3*pow(2, -a-b, 27) + 9*pow(2, -a-b-c, 27)) % 27
        prob[z] += wa*wb*wc
    assert sum(prob) == 1
    assert 3**11 < 2**20 and Q(".95")**31 * 4 < 1
    r = 3/B
    d = B*(B-1)
    f = d*(2-B)/3
    k = r*(r-1)/2 * Q(".95") * (d-f)**2
    margins = []
    for j in range(9):
        mass = sum(prob[j::9])
        if j % 3 == 0:
            assert mass == 0
            continue
        x, y, z = [w/mass for w in prob[j::9]]
        s = (3*(x*x+y*y+z*z)-1)/2
        real = (3*x-1)*(3*y-1)*(3*z-1)/2
        size2 = (r*f)**2 + 4*r*f*real + 4*s**3
        a = r*d - 6*s
        margin = 4*k*a - size2
        assert a > 0 and margin > Q(".006")
        margins.append(margin)
    print("trit conditioning cases", len(margins), "least margin", float(min(margins)))


def omission():
    eps = Q(".0000001")
    for horizon, p, lam, target in [
            (100, ".622", ".88761", ".08953"),
            (170, ".621", ".88935", ".08957"),
            (2000, ".6201", ".89090", ".08959")]:
        p, lam = Q(p), Q(lam)
        assert (2/(1-lam)-1)*(1-2*p)**2 < 1
        rho = 1/(1-lam/2)
        d, upper = ratio(p/(1-p), 3)
        assert 0 < d and upper < 1
        assert d*(1-rho/horizon) > lam/2
        saving = rho*(1-upper_cross(p, 0))-2*eps
        assert saving > Q(target)
        print("omission", horizon, "rho", float(rho), "saving", float(saving))


def recycling():
    p = Q(".618")
    lam = Q(".89445")
    assert (2/(1-lam)-1)*(1-2*p)**2 < 1
    upper = 1 - 2*(1-upper_cross(p, 0))/(2-lam)
    assert upper < Q(".9104")
    print("stationary upper", float(upper))


def schedule():
    a, b = ratio(3, 2)
    assert Q("1.584962") < a <= b < Q("1.584963")
    # Critical cross entropy and slope as in Hybrid §1.
    assert ratio(b, 2)[1] - (1-1/b)*ratio(a-1, 2)[0] < Q(".95")
    assert -ratio(b-1, 3)[1] > Q(".487")
    eps = Q(".00001")
    assert (Q(".95")-THRESHOLD)/Q(".487") + eps < Q(".042")
    assert Q(".25")*Q(".585")-Q(".75")*Q(".25") < -eps
    assert Q(".25")*Q(".48") > Q(".11")

    f0 = upper_cross(FUTURE, Q(0))
    m0, m1 = ratio(FUTURE/(1-FUTURE), 3)
    assert f0 < 1 and 0 < m0 <= m1 < Q(".5")
    ends = [Q(row[0]) for row in ROWS] + [Q(".585")]
    bounds = []
    assert ends == sorted(ends) and ends[0] == -1 and ends[-1] > b-1
    for i, (lo, ref, lam, cap, radix) in enumerate(ROWS):
        left, right = ends[i:i+2]
        p, lam = Q(ref), Q(lam)
        assert Q(lo) == left and left < right and left*right >= 0
        if radix == 2:
            q = B/(1-lam)
            assert q > 2 and (q-1)*(1-2*p)**2 <= B-1
        elif radix == 3:
            assert lam == 1-B/3 and left > 0
            trit(p)
        else:
            assert right == Q("-.25") and lam == 0
        if cap is None:
            mass = lam
            assert left >= 0 or lam == 0
        else:
            assert right <= 0 and 1+(cap+1)*left >= Q(".019")
            mass = (lam-lam**(cap+1))/(1-lam**(cap+1))
        if radix:
            assert Q(".48") <= mass and mass*(1+max(right, 0)) < Q(".89")
        row_bounds = []
        for v in (left, right):
            u = max(v, 0)
            val = upper_cross(p, v) + (max(m0*v, m1*v)
                  - mass*((1-f0)*(1+u) - u*(radix == 2)))/B
            assert val < Q(".929781")
            row_bounds.append(val)
        bounds.extend(row_bounds)
        print(str(lo).rjust(7), "upper", f"{float(max(row_bounds)):.9f}")
    assert max(bounds) + m1*eps/B < THRESHOLD
    print("final upper including tolerance", float(max(bounds) + m1*eps/B))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enforce all checks.")
    schedule()
    recycling()
    omission()
