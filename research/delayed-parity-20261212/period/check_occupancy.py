"""Integer checks for OCCUPANCY.md, using Python 3.10+ and assertions."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

from check_period import LO, HI
from check_projected import SCALE, power_up
from check_rises import upward

LAM = F(3, 5)
DEPTH = 4
T_FIXED = [0, 0, 0, 0, 40, 71, 30, 100, 58, 27]
TAGS = [
    ([-153, -162, -171, -177, 44, 40, 44, 82, 74, 81, 37, 33, 37,
      121, 110, 119, 76, 68, 75, 37, 35, 37],
     [124, 152, 177, 198, 41, 61, 41, 78, 114, 78, 37, 54, 37,
      117, 163, 117, 76, 103, 76, 39, 48, 39]),
    ([-155, -170, -182, -191, 47, 44, 36, 87, 82, 68, 40, 38, 30,
      128, 121, 102, 80, 77, 65, 39, 38, 34],
     [124, 152, 177, 198, 40, 40, 60, 77, 77, 115, 36, 36, 55,
      116, 116, 164, 75, 75, 104, 39, 39, 49]),
    ([-155, -171, -184, -193, 39, 46, 49, 71, 84, 92, 31, 39, 42,
      106, 123, 133, 66, 77, 83, 34, 38, 40],
     [123, 151, 176, 197, 60, 40, 39, 114, 76, 76, 54, 36, 36,
      164, 115, 115, 104, 75, 75, 48, 39, 39]),
]
HARMONIC = [
    ([-31, -37, -42, -47, 38, 57, 49, 71, 107, 93, 32, 50, 44,
      106, 153, 136, 68, 97, 86, 35, 46, 42],
     [-25, -34, -43, -51, 41, 76, 35, 109, 67, 32]),
    ([27, 32, 37, 42, 57, 37, 45, 108, 71, 84, 51, 33, 39,
      155, 108, 124, 98, 69, 79, 46, 36, 39],
     [22, 29, 37, 44, 41, 75, 34, 107, 65, 31]),
]


def exp_up(x):
    return power_up(2, x)


def collision(j, a, scores, h, z):
    # R tags are in order 00, 01, 11 with digit values 0, 2, 5.
    pairs = [(0, 1)] if a == 2 else [(0, 1), (1, 2), (0, 2)]
    digits = (0, 1) if a == 2 else (0, 2, 5)
    mod = 3 if a == 2 else 9
    assert len(z) == j*len(pairs)
    choices = {}
    zero = (0,)*j
    common = sum(exp_up(2*h*x) for x in scores)
    if j == DEPTH:
        common = -(-(common*power_up(a, F(1, 3)))//SCALE)
    choices[zero] = common
    for i in range(j):
        for k, (x, y) in enumerate(pairs):
            val = z[i*len(pairs)+k] + h*(scores[x] + scores[y])
            w = exp_up(val)
            for d in (digits[x]-digits[y], digits[y]-digits[x]):
                t = zero[:i] + (d % mod,) + zero[i+1:]
                assert t not in choices
                choices[t] = w
    hist = Counter()
    for (x, u), (y, v) in product(choices.items(), repeat=2):
        hist[tuple((l-r) % mod for l, r in zip(x, y))] += u*v
    assert sum(hist.values()) == sum(choices.values())**2
    e = upward(F(sum(b**3 for b in hist.values()), SCALE**6))
    assert e >= 0
    return e


def price(arr, scores, target, factor=F(1)):
    a = len(scores)
    n = 1 if a == 2 else 3
    assert len(arr) == 4+6*n
    # Tilt exponents rounded to hundredths, ties to even. Force the sum
    # of all tilt coefficients to be exactly target using the root.
    h = [F(round(x*factor), 100) for x in arr[:4]]
    h0 = 2*(target - h[0]/2 - h[1]/4 - (h[2]+h[3])/8)
    assert h0/2 + sum(v/F(2**min(j, 3)) for j, v in enumerate(h, 1)) == target
    root = upward(F(sum(exp_up(h0*x) for x in scores), SCALE))
    cost = LAM*root/2
    old = []
    pos = 4
    for j in range(1, DEPTH+1):
        current = old + [F(0)]*n
        if j < DEPTH:
            old = [F(x, 100) for x in arr[pos:pos+j*n]]
            pos += j*n
            z = [2*x-y for x, y in zip(current, old, strict=True)]
        else:
            z = current
        e = collision(j, a, scores, h[j-1], z)
        cost += LAM*e/(6*2**(1+j-(j == DEPTH)))
    assert pos == len(arr) and cost >= 0
    return cost


def verify():
    assert 2**1584962 < 3**1000000 < 2**1584963
    assert LAM == 6*(1-LAM)/4
    t = price(T_FIXED, [0, 0], F(0))
    limits = [(257, 2645), (279, 2634), (263, 2629)]
    assert len(limits) == len(TAGS) == 3
    for i, rows in enumerate(TAGS):
        scores = [int(x == i) for x in range(3)]
        for target, arr in zip((F(-3), F(12, 5)), rows):
            r = price(arr, scores, target)
            bounds = [((2-g)*r + (2*g-3)*t - g/3)/(LAM*target) for g in (LO, HI)]
            print("Tag", i, "slope", target, "bounds", [float(b) for b in bounds])
            if target < 0:
                assert min(bounds) > F(limits[i][0], 10000)
            else:
                assert max(bounds) < F(limits[i][1], 10000)
    # ln 2 = 2 atanh(1/3), bounding the tail by a geometric series.
    loglo = 2*sum(F(1, (2*k+1)*3**(2*k+1)) for k in range(10))
    loghi = loglo + F(2, 3**21)*F(9, 8)
    for target, (r, t) in zip((F(-7, 10), F(3, 5)), HARMONIC):
        cost = F(0)
        for left, right, arr, scores, center in (
                (32, 36, t, [0, 3], 34), (36, 48, r, [0, 2, 5], 42)):
            prices = {i: price(arr, scores, target*F(i, 48), F(i, center))
                      for i in range(left, right+1)}
            for i in range(left, right):
                # Integrate linear interpolation in y against dy/(y ln 2).
                diff = prices[i+1]-prices[i]
                coeff = prices[i]-i*diff
                h = F(i+1, i)
                step = upward(h**64)/64 if coeff >= 0 else -upward(h**-64)/64
                cost += coeff*step + diff/(loglo if diff >= 0 else loghi)
        z = (cost-LO/3)/(LAM*target)
        log = loghi if target < 0 else loglo
        h = 1/(4*log)+z/6
        drift = h/(3*log)
        if target < 0:
            assert z > 0 and h > F(4511, 10000) and drift > F(2169, 10000)
        else:
            assert z > 0 and h < F(6125, 10000) and drift < F(2946, 10000)
        print("Harmonic slope", target, "Z, H, drift", float(z), float(h), float(drift))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    verify()
