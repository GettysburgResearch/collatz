"""Integer checks for the translated survival estimate in README.md.

The default verifies the scalar comparisons, the small recurrences and
the exact comparison using the reported integer. Pass --full to reconstruct
that integer including the depth-26 valuation tables. Python 3.10+.
"""
import argparse
from array import array
from collections import Counter
from fractions import Fraction as F
from itertools import product

P = F(497, 800)
K = 10
R = 26
SCALE = 100_000_000
BINS = 100_000
RAW = 54370021215950851937672974074377995846489393572446356678
COEFFICIENT = F(8102, 1_000_000)
LAMBDA = F(100684, 100000)


def tables(n, a, b, scale, storage):
    """Round down the scaled density for 3**d X - Y modulo 2**n.

    Here p=a/b. Keep only as many adjacent exponents d as the next
    iteration needs. No significant digits from an FFT enter the bound.
    """
    aa = 2 * a * a
    ab = 2 * a * (b-a)
    bb = 2 * (b-a) * (b-a)
    b2 = b * b
    data = [[scale] for d in range(n+1)]
    error = 0
    for depth in range(1, n+1):
        new = []
        width = 1 << (depth-1)
        mask = width-1
        for d in range(n-depth+1):
            eq = data[d]
            high = data[d+1]
            shift = (3**d - 1)//2
            out = storage([0]) * (2*width)
            if d:
                low = data[d-1]
                plus = (3**(d-1) + 1)//2
                for u in range(width):
                    out[2*u] = (bb*eq[u] + aa*eq[(3*u+shift) & mask]) // b2
                    out[2*u+1] = ab*(high[(3*u+1) & mask] + low[(u+plus) & mask]) // b2
            else:
                for u in range(width):
                    out[2*u] = (bb*eq[u] + aa*eq[(3*u) & mask]) // b2
                    out[2*u+1] = ab*(high[(3*u+1) & mask] + high[(-3*u-2) & mask]) // b2
            new.append(out)
        data = new
        error = (error*(aa+bb)+b2-1)//b2 + 1
    return data[0], error


def normalized(values):
    return array("I", values)


def paired_counts(hist1, hist2):
    """Yield the pairs in common increasing order with multiplicities."""
    assert sum(hist1.values()) == sum(hist2.values())
    left, right = iter(sorted(hist1.items())), iter(sorted(hist2.items()))
    i = j = 0
    while True:
        if i == 0:
            h, i = next(left, (0, 0))
        if j == 0:
            d, j = next(right, (0, 0))
        if not i or not j:
            assert i == j == 0
            break
        count = min(i, j)
        yield h, d, count
        i -= count
        j -= count


def valuation_numerator(v, error):
    """Upper numerator with denominator len(v)*BINS**K."""
    n = len(v)//2
    assert n >= 1 and n & (n-1) == 0
    assert 2*SCALE % BINS == 0
    den = 2*SCALE//BINS
    numerator = 0
    # Work on the first half. The two entries above x have the same
    # H and |D|. They have equal valuation unless x is zero. The pair
    # over zero forms the single class for the reduced modulus.
    for start in [0] + [1 << j for j in range(n.bit_length()-1)]:
        hist_h = {}
        hist_d = {}
        for x in range(start, n, 2*start if start else n):
            u, w = v[x], v[x+n]
            h = (u+w+2*error+den-1)//den
            d = (abs(u-w)+error+den-1)//den
            hist_h[h] = hist_h.get(h, 0)+1
            hist_d[d] = hist_d.get(d, 0)+1
        for h, d, count in paired_counts(hist_h, hist_d):
            numerator += count*((h+d)**K + (h-d)**K - 2*h**K)
    return numerator


def direct(n):
    """Enumerate biased parity words via their ordinary binary residues."""
    a, b = P.numerator, P.denominator
    weights = []
    for x in range(1 << n):
        weight = 1
        for _ in range(n):
            if x & 1:
                x = (3*x+1)//2
                weight *= a
            else:
                x //= 2
                weight *= b-a
        weights.append(weight)
    assert sum(weights) == b**n
    res = [0]*len(weights)
    for x, y in product(range(len(weights)), repeat=2):
        res[x-y] += weights[x]*weights[y]*len(weights)
    return res


def brute_val(n, arr):
    """Sort full precision arrays directly for an independent check."""
    m = 1 << (n-1)
    scale = P.denominator**(2*n)
    hh, dd = {}, {}
    for x in range(m):
        key = x & -x
        hh.setdefault(key, []).append(arr[x]+arr[x+m])
        dd.setdefault(key, []).append(abs(arr[x]-arr[x+m]))
    total = 0
    for key in hh:
        for h, d in zip(sorted(hh[key]), sorted(dd[key])):
            total += (h+d)**K + (h-d)**K - 2*h**K
    return F(total, 2*m*(2*scale)**K)


def small():
    moments = [F(1)]
    coefficients = [None]
    for n in range(1, 9):
        a, b = P.numerator, P.denominator
        scale = b**(2*n)
        exact = direct(n)
        fast, _ = tables(n, a, b, scale, list)
        assert fast == exact
        v, error = tables(n, a, b, SCALE, normalized)
        for x, y in zip(v, exact):
            assert x*scale <= y*SCALE <= (x+error)*scale
        c = brute_val(n, exact)
        assert c <= F(valuation_numerator(v, error), len(v)*BINS**K)
        coefficients.append(c)
        moments.append(F(sum(x**K for x in exact), len(v)*scale**K))
        for r in range(1, n+1):
            assert moments[n]-moments[n-1] <= coefficients[r]*moments[n-r]
    lhs, rhs = Counter([3, 3, 4, 5, 7]), Counter([2, 3, 3, 7, 7])
    pairs = [(x, y) for x, y, n in paired_counts(lhs, rhs) for _ in range(n)]
    assert pairs == list(zip(sorted(lhs.elements()), sorted(rhs.elements())))


def log_bounds(x):
    """Two rational bounds for the natural logarithm on [1,3]."""
    assert 1 <= x <= 3
    z = (F(x)-1)/(x+1)
    terms = 30
    lo = 2*sum(z**(2*i+1)/(2*i+1) for i in range(terms))
    return lo, lo+2*z**(2*terms+1)/((2*terms+1)*(1-z*z))


def scalars():
    assert F(RAW, (1 << R)*BINS**K) < COEFFICIENT
    assert COEFFICIENT < (LAMBDA-1)*LAMBDA**(R-1)
    log2_low, _ = log_bounds(2)
    log3_low, log3_high = log_bounds(3)
    price_low, price_high = log_bounds(P/(1-P))
    d_low = price_low/log3_high
    d_high = price_high/log3_low
    assert d_high < 1
    rho, theta = F(2*K, K+1), F(K-1, 2*K)
    assert d_low*(1-rho/2000) > theta
    B_high = (log_bounds(1/(1-P))[1] + log_bounds(LAMBDA)[1]/(2*K))/log2_low - d_low
    assert rho*(1-B_high) - F(2, 10_000_000) > F(8957, 100000)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full", action="store_true")
    options = parser.parse_args()
    small()
    scalars()
    print("small exact rows, valuation bounds and scalar inequalities passed")
    if options.full:
        row, error = tables(R, P.numerator, P.denominator, SCALE, normalized)
        assert error == 85
        c = valuation_numerator(row, error)
        print("depth 26 upper numerator", c)
        assert c == RAW
    else:
        print("full table reconstruction requires --full")


if __name__ == "__main__":
    main()

