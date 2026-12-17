"""Integer certificate for QUARTIC.md. Run with Python 3.10+ and g++.

The masks are generated afresh in a temporary directory. The certificate
uses check_six for the elementary estimates, active mask and power envelope.
All upper bounds in this script use rational or integer arithmetic.
"""
from array import array
from bisect import bisect_right
from fractions import Fraction
from functools import lru_cache
from math import comb, isqrt
from pathlib import Path
from subprocess import check_output, run
from tempfile import TemporaryDirectory
import sys

HERE = Path(__file__).resolve().parent
BANDS = HERE.parent / 'bands'
if not (BANDS / 'check_six.py').is_file():
    BANDS = HERE.parent / 'binary'
sys.path.insert(0, str(BANDS))
import check_six as six

S = 10**15
U = 1 << 29
N = 1 << 20
H = 4096
CUT = 16384
LAG = 16
LAST = 10**12
assert S == six.ONE and U == six.UNIT


def up(a, b):
    assert a >= 0 and b > 0
    return (a+b-1)//b


def fourth(a, b=1):
    """Least nonnegative integer k with b*k^4 >= a."""
    if a == 0:
        return 0
    return isqrt(isqrt((a-1)//b))+1


def four_thirds(n, d):
    """Upper bound on (n/d)^(4/3) in units 1/S."""
    lo, hi = 0, S
    assert 0 < n <= d
    while hi-lo > 1:
        mid = (lo+hi)//2
        if mid**3*d**4 >= n**4*S**3:
            hi = mid
        else:
            lo = mid
    return hi


def checks():
    def atan(n):
        return sum(Fraction((-1)**i, n**(2*i+1)*(2*i+1)) for i in range(21))

    p = 8*atan(5)-2*atan(239)
    err = Fraction(10, 5**43)
    assert (1 << 51)*(p-err) > 3537118876014220
    assert (1 << 51)*(p+err) < 3537118876014221
    assert Fraction(157, 50) < 2*(p-err) < 2*(p+err) < Fraction(22, 7)

    # Input second moments for linear interpolation through length 28.
    mass, first, second = [Fraction(1)], [Fraction()], [Fraction()]
    for t in range(28):
        for row in mass, first, second:
            row.append(Fraction())
        for k in range(t+1, 0, -1):
            z = Fraction(2**t, 3**k)
            second[k] = (2*second[k]+second[k-1]+2*z*first[k-1]+z*z*mass[k-1])/3
            first[k] = (2*first[k]+first[k-1]+z*mass[k-1])/3
            mass[k] = (2*mass[k]+mass[k-1])/3
        mass[0] *= Fraction(2, 3)
        assert sum(second) < 107000000000
    # Useful constants in the binomial kernel and remote tail estimates.
    assert (2*Fraction(157, 50)*Fraction(217, 1000))**3 > Fraction(12, 5)
    assert 2048**2 * 1000 < 2**(2048//40)
    assert 63*CUT**2*7**CUT < 100*9**CUT
    assert 3*CUT**2 < 2**(CUT//5)
    assert 2**3 * 10**20 > 11**20
    assert 11**18 * 5**5 < (3**4 * 1000)**5
    assert 8**18 * 27**5 < (3**4 * 1000)**5


def helper(stem):
    with TemporaryDirectory() as tmp:
        exe = str(Path(tmp)/stem)
        run(['g++', '-std=c++17', '-O3', str(HERE/(stem+'.cpp')), '-o', exe],
            check=True)
        return check_output([exe], text=True).splitlines()


def short_bounds(rows):
    """Short cumulative left and right fourth-power upper bounds, scaled by S^4."""
    left = [0]*21
    right = [0]*21
    # q=0, using the numbers of lifts in a short arc or one trit class.
    for h in range(21):
        left[h] = fourth((S*2**20)**4 * (N >> h), 3**80)
    for r in range(1, 21):
        right[r] = fourth((S*2**20)**4 * up(N, 3**r), 3**80)
    # q>=16, via modulus and Parseval on all lifts.
    omitted = sum(fourth((S*2**(20-q))**4*N*comb(20, q)**3, 3**80)
                  for q in range(16, 21))
    assert omitted < 102*S//10**6
    assert len(rows) == 15
    for i, row in enumerate(rows, 1):
        q, error, *values = map(int, row.split())
        assert i == q and len(values) == 42
        rem = fourth(error*S**4, U**4)
        for h in range(21):
            left[h] += fourth(values[h]*S**4, U**4) + rem
        for r in range(1, 21):
            right[r] += fourth(values[21+r]*S**4, U**4) + rem
    left = [(x+omitted)**4 for x in left]
    right = [0]+[(x+omitted)**4 for x in right[1:]]
    print('Short amplitudes at h=0 and r=1 in units 10^-6',
          up(fourth(left[0])*10**6, S), up(fourth(right[1])*10**6, S))
    return left, right


def pure_bounds(rows):
    """Peak and sum-of-grade maxima in units 1/S."""
    table = {'trit': {}, 'real': {}}
    for row in rows:
        name, length, peak, grades = row.split()
        # For the real phase use interpolation with mesh width 2^-24.
        # The error is summed over grades once for either estimate.
        rem = up(5*107000000000*S, 2**48) if name == 'real' else 0
        table[name][int(length)] = tuple(up(int(x)*S, U)+rem for x in (peak, grades))
    assert set(table['trit']) == {22, 27}
    assert set(table['real']) == set(range(16, 29, 2))
    assert table['trit'][27][1] < 4*S//1000
    assert table['real'][28][1] < 26*S//1000
    print('Pure trit and real peak and grade bounds in units 10^-6',
          *[up(x*10**6, S) for x in table['trit'][27]+table['real'][28]])

    # A fresh application of SIX (9) to the improved initial estimates.
    mesh = [16]
    while mesh[-1] < 2*CUT:
        mesh.append(mesh[-1]+max(1, mesh[-1]//30))
    real, trit = [], []
    for n in mesh:
        j = n-12
        a, b = real[-1][0] if real else S, trit[-1][0] if trit else S
        c, d = real[-1][1] if real else S, trit[-1][1] if trit else S
        if n in table['real']:
            x, y = table['real'][n]
            a, c = min(a, x), min(c, y)
        if n in table['trit']:
            x, y = table['trit'][n]
            b, d = min(b, x), min(d, y)
        high = six.tail(89*j, 300, j)
        for i, (rk, _), (wk, _) in zip(mesh, real, trit):
            if i > j:
                break
            low = six.tail(5000*j-3*631*(5*i-4), 15000, j)
            other = six.tail(3*63*(j-i+3)-100*j, 300, j)
            a = min(a, up(37*rk+63*(low+high), 100))
            b = min(b, up(37*wk+63*other, 100))
        real.append((a, c))
        trit.append((b, d))
    return mesh, real, trit


def budgets(short, pure):
    a, b = short
    mesh, real, trit = pure
    left = []
    right = [0]
    delta = up(63*S, 100)
    for h in range(CUT+1):
        upper = a[min(20, h)]
        if h >= 22:
            peak, grades = trit[bisect_right(mesh, h)-1]
            upper = min(upper, (peak+delta)**3*(grades+delta))
        delta = up(7*delta, 9)
        left.append(min(upper, left[-1]) if left else upper)
    for r in range(1, CUT+1):
        upper = b[min(20, r)]
        t = 3*r//2
        if t >= 16:
            peak, grades = real[bisect_right(mesh, t)-1]
            if t < 90:
                tail = up(S*sum(comb(t, q)*2**(t-q) for q in range(r+1, t+1)), 3**t)
            else:
                tail = six.exp_minus(2*t, 9)
            upper = min(upper, (peak+tail)**3*(grades+tail))
        right.append(min(upper, right[-1]) if r > 1 else upper)
    return left, right


def groups(bounds, weights):
    """Partition adjacent inputs so that total budget drop / weight decreases."""
    stack = []
    assert len(bounds) == len(weights)
    for i, (z, w) in enumerate(zip(bounds, weights)):
        z -= bounds[i+1] if i+1 < len(bounds) else 0
        assert z >= 0 and w > 0
        count = 1
        while stack and stack[-1][0]*w <= z*stack[-1][1]:
            a, b, k = stack.pop()
            z, w, count = z+a, w+b, count+k
        stack.append((z, w, count))
    assert stack[-1][0] > 0
    return stack


def trial(bounds):
    """One positive test vector for the linear upper bound in (Q7)."""
    result = []
    for z, _, k in groups(bounds, [1]*len(bounds)):
        result.extend([fourth(z, k)]*k)
    assert min(result) > 0
    return result


def support(bounds, weights):
    """Weighted first moment. Weights dominate the 4/3 power in units 1/S."""
    return sum(fourth(z*w**3, S**3) for z, w, _ in groups(bounds, weights))


def dual_cost(bounds, seed, adjoint):
    """Charge prefix maxima of the dual coefficients to budget drops."""
    assert len(bounds) == len(seed) == len(adjoint)
    worst = cost = 0
    for i, (z, x, g) in enumerate(zip(bounds, seed, adjoint)):
        worst = max(worst, up(S*g, x**3))
        cost += worst*(z-(bounds[i+1] if i+1 < len(bounds) else 0))
    return up(cost, S**4)


def finite_heat(left, right, dates):
    """Forward and transpose heat sweeps with upward integer rounding."""
    births = set(dates[1:])
    a = left[:H]
    b = right[1:bisect_right(dates, H-1)]
    c, d = trial(a), [0]+trial(b)
    rows = []
    row = []
    for h in range(H):
        row = [c[h]]+[(2*x+y+2)//3 for x, y in zip(row[1:], row)]
        if h in births:
            assert dates[len(row)] == h
            row.append(d[len(row)])
        rows.append(array('Q', row))
    gl, gr = [0]*H, [0]*len(d)
    v = [0]*len(row)
    for h in range(H-1, -1, -1):
        assert len(v) == len(rows[h])
        v = [x+y**3 for x, y in zip(v, rows[h])]
        gl[h] = v[0]
        v[0] = 0
        if h in births:
            gr[len(v)-1] = v[-1]
            v.pop()
        v = [(2*x+y+2)//3 for x, y in zip(v, v[1:]+[0])]
    x = dual_cost(a, c, gl)
    y = dual_cost(b, d[1:], gr[1:])
    print('Finite heat charges in units 10^-6', up(x*10**6, S), up(y*10**6, S))
    return x+y


@lru_cache(maxsize=None)
def survival(births):
    """Column sum after LAG steps, starting at a right boundary input."""
    row = [1]
    for birth in births:
        row = [2*x+y for x, y in zip(row, [0]+row)]
        if birth:
            row.append(0)
    # The displayed recurrence is valid because all columns to the left
    # of this injection stay zero, and each new right endpoint is reset.
    n = sum(row)
    assert 5*n < 3**(LAG+1)
    return four_thirds(n, 3**LAG)


def tail_heat(left, right, dates):
    births = set(dates[1:])
    left_weights = [four_thirds(1, 3)]*(CUT+1)
    right_weights = [0]+[
        survival(tuple((dates[r]+j) in births for j in range(1, LAG+1)))
        for r in range(1, CUT+1)]
    # A bound for the first moment up to each of the two index cutoffs.
    x = support(left, left_weights)
    y = support(right[1:], right_weights[1:])
    assert x+y < 3*S
    print('Weighted mass through index', CUT, 'in units 10^-6', up((x+y)*10**6, S))
    total = 0
    t = H
    while t < LAST:
        end = min(t+t//10, LAST)
        cutoff = min(CUT-1, isqrt(25*t)//2)
        k = bisect_right(dates, cutoff)-1
        mass = support(left[:cutoff+1], left_weights[:cutoff+1])
        mass += support(right[1:k+1], right_weights[1:k+1])
        n = t-cutoff-LAG
        assert n >= 2048
        early = fourth(mass**4, 3*n*isqrt(n))
        late = fourth(left[cutoff+1]+right[k+1])
        total += (end-t)*(early+late)**4
        t = end
    cost = up(total, S**3)
    remote = up(2*13**4*S, isqrt(LAST-1))
    print('Tail charges before and from', LAST, 'in units 10^-6',
          up(cost*10**6, S), up(remote*10**6, S))
    return cost+remote


def verify(short, pure):
    left, right = budgets(short, pure)
    dates = [0]
    p = 1
    for _ in range(CUT+LAG+1):
        p *= 3
        dates.append(p.bit_length())
    value = finite_heat(left, right, dates)+tail_heat(left, right, dates)
    print('Quartic heat upper bound in units 10^-6', up(value*10**6, S))
    assert value < S


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    checks()
    six.elementary_checks()
    six.masks()
    six.pure_profiles()
    verify(short_bounds(helper('quartic_masks')), pure_bounds(helper('quartic_pure')))
