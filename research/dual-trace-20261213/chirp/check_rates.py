"""Exact entropy bounds for the dyadic h log h test. No numerical logs."""
from fractions import Fraction as F
from functools import lru_cache

# (lower, upper, required exponent), in thousandths. Draw parameters / 10^5.
CASES = (
    (2544, 2560, 546, 1177, 16, 161, 883),
    (2560, 2610, 550, 1705, 32, 267, 1246),
    (2610, 2700, 561, 3259, 107, 641, 2278),
    (2700, 2840, 573, 5763, 321, 1381, 3913),
    (2840, 3010, 585, 9092, 799, 2555, 6119),
)


def check(b):
    if not b:
        raise ArithmeticError("certificate check failed")


def ln_unit(q):
    check(1 <= q <= 2)
    y = (q - 1) / (q + 1)
    # 2 sum_{j>=0} y^(2j+1)/(2j+1)
    v = 2 * sum(y**j / j for j in range(1, 27, 2))
    return v, v + 2*y**27 / (27*(1-y*y))


L, U = ln_unit(F(2))
SCALE = 10**11


@lru_cache(None)
def lg(q):
    check(q > 0)
    k = q.numerator.bit_length() - q.denominator.bit_length()
    if q < F(2)**k:
        k -= 1
    a, b = ln_unit(q/F(2)**k)
    return k + F(a*SCALE//U, SCALE), k + F(-(-b*SCALE//L), SCALE)


def costs(params, points):
    a, b, c, d = [F(t, 100000) for t in params]
    if len(points) == 2:
        A, = points[1:]
        laws = ({0: 1-a, A: a/2, -A: a/2}, {0: F(1,2), A: F(1,2)})
    else:
        A, B = points[1:]
        laws = ({0: 1-b-2*c, A-B: b/2, B-A: b/2,
                 A: c/2, -A: c/2, B: c/2, -B: c/2},
                {0: (1-d)/2, A: (1-d)/2, A-B: d/2, B: d/2},
                {0: (1-d)/2, B: (1-d)/2, B-A: d/2, A: d/2})
    m = len(points)
    marg = {}
    tlo = 0
    for z, law in zip(points, laws):
        check(sum(law.values()) == 1)
        for x, w in law.items():
            check(w > 0 and law[z-x] == w)
            tlo += w * lg(1/w)[0] / m
            marg[x] = marg.get(x, 0) + w / m
    check(sum(marg.values()) == 1)
    hhi = sum(w * lg(1/w)[1] for w in marg.values())
    return hhi, tlo


def main():
    from itertools import permutations
    for lo, hi, t, *params in CASES:
        g, G = lg(F(3))
        mass = mean = F(0)
        for D, u, v in [((0,1), 2*g-3, 2*G-3), ((0,2,5), 2-G, 2-g)]:
            ans = {costs(params, tuple(x-c[0] for x in c)) for c in permutations(D)}
            check(len(ans) == 1)
            h, l = ans.pop()
            check(0 < u <= v and h > l)
            mass += (2*h-l)*v/g
            mean += (h-l)*v/g
        check(lo * mass < lo - 1000 - F(7,10))
        check(lo * mean < 1000 - t - F(1,10))
        check(t-500 > 45 and 1000*(t-500) > 81*(hi-2000))
        # Upward rounding to millionths. The comparisons above use exact rationals.
        print(lo, hi, "beta*mass <=", -(-lo*mass*1000//1),
              "beta*mean <=", -(-lo*mean*1000//1), "millionths")


if __name__ == "__main__":
    main()
