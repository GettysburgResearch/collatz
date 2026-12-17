"""Integer certificate for SIX.md. Python 3.10+ and g++ with C++17.

No numerical integration or uncontrolled floating point is used. The C++
part uses one floating point seed for a square root, then corrects it by
integer comparisons. By default the certificate compiles its own C++ helper.
"""

from bisect import bisect_right
from fractions import Fraction
from pathlib import Path
from subprocess import check_output, run
from tempfile import TemporaryDirectory

UNIT = 1 << 29
ONE = 10**15
DEN = 10**8
LIMIT = 200000
H = 4096


def up(a, b):
    return (a+b-1)//b


def exp_minus(a, b):
    """Upper bound in units ONE for exp(-a/b)."""
    if a <= 0:
        return ONE
    # (1+a/(256 b))^(-256) by repeated squaring.
    x = up(ONE*256*b, 256*b+a)
    for _ in range(8):
        x = up(x*x, ONE)
    return x


def tail(displacement, denominator, n):
    """Hoeffding bound with displacement from n/3 in count units."""
    if displacement <= 0:
        return ONE
    return exp_minus(2*displacement**2, n*denominator**2)


def sixth_up(a, b):
    """Ceiling of DEN times (a/b)^(1/6)."""
    lo, hi = -1, DEN
    assert 0 <= a <= b
    while hi-lo > 1:
        mid = (lo+hi)//2
        if mid**6*b >= a*DEN**6:
            hi = mid
        else:
            lo = mid
    return hi


def elementary_checks():
    # Machin's identity, with alternating-series bounds.
    def atan(x):
        return sum(Fraction((-1)**k, x**(2*k+1)*(2*k+1)) for k in range(21))
    result = 8*atan(5)-2*atan(239)
    err = Fraction(10, 5**43)
    assert UNIT*(result-err) > 843314856
    assert UNIT*(result+err) < 843314857
    assert 3**63 < 2**100 and 3**631 > 2**1000
    assert (4**5)*16 < 7**5
    assert 3**158 > 2**250   # only the weaker 3^2>2^3 is needed
    # Exact moments of D/3^q. Append the last bit.
    p = [Fraction(1)]
    a = [Fraction()]
    b = [Fraction()]
    for t in range(22):
        for row in (p, a, b):
            row.append(Fraction())
        for k in range(t+1, 0, -1):
            z = Fraction(2**t, 3**k)
            b[k] = (2*b[k]+b[k-1]+2*z*a[k-1]+z*z*p[k-1])/3
            a[k] = (2*a[k]+a[k-1]+z*p[k-1])/3
            p[k] = (2*p[k]+p[k-1])/3
        p[0] *= Fraction(2, 3)
        assert sum(b) < (6827 if t < 12 else 214000000)
        assert sum(a) == (Fraction(14, 9)**(t+1)-1)/5
    # Inductive large-n estimate used after the finite mesh.
    assert Fraction(37, 100)**5 < Fraction(98, 100)**5*Fraction(45, 100)**6
    assert Fraction(63, 100)*(1-Fraction(451, 999))-Fraction(1, 3) > Fraction(1, 84)
    assert Fraction(1, 3)-Fraction(631, 1000)*Fraction(451, 999) > Fraction(1, 84)
    assert 2*Fraction(999, 1000)/84**2 > Fraction(1, 3600)
    assert 2*LIMIT**2 < 2**(LIMIT//3600)
    assert LIMIT**4 > 50**5


def masks():
    source = Path(__file__).with_name('certify_masks.cpp')
    with TemporaryDirectory() as tmp:
        exe = str(Path(tmp)/'masks')
        run(['g++', '-O3', '-std=c++17', str(source), '-o', exe], check=True)
        rows = check_output([exe], text=True).splitlines()
    profiles = {k: {} for k in ('active', 'real', 'trit', 'left', 'right')}
    for row in rows:
        name, level, value = row.split()
        profiles[name][int(level)] = int(value)
    assert profiles['active'][12]*100 < 37*UNIT
    assert profiles['real'][22]*1000 < 35*UNIT
    assert profiles['trit'][21]*10000 < 75*UNIT
    print('Upper masks in units 2^-29',
          profiles['active'][12], profiles['real'][22], profiles['trit'][21])
    return profiles


def pure_profiles():
    # Pure real and pure trit masks, starting from the verified 22-bit bounds.
    mesh = [22]
    while mesh[-1] < LIMIT:
        mesh.append(mesh[-1]+max(1, mesh[-1]//30))
    real, trit = [35*ONE//1000], [75*ONE//10000]
    for index, n in enumerate(mesh[1:], 1):
        j = n-12
        a, b = real[-1], trit[-1]
        high = tail((3*63-100)*j, 300, j)
        for k in range(index):
            i = mesh[k]
            if i > j:
                break
            low = tail(5000*j-3*631*(5*i-4), 15000, j)
            a = min(a, up(37*real[k]+63*(high+low), 100))
            tr = tail(3*63*(j-i+3)-100*j, 300, j)
            b = min(b, up(37*trit[k]+63*tr, 100))
        real.append(a)
        trit.append(b)
    # G_n <= (10/n)^(6/5) for n >= 22, by monotonicity until
    # LIMIT and by the analytic induction of SIX.md beyond LIMIT.
    for i in range(len(mesh)-1):
        assert max(real[i], trit[i])**5 * mesh[i+1]**6 <= ONE**5 * 10**6
    return mesh, real, trit


def bounds(m):
    grid, real, trit = pure_profiles()
    small_left = m['left']
    small_right = m['right']
    C, D = [], [0]
    for h in range(H+1):
        if h < 22:
            bound = sixth_up(small_left[h], UNIT)
        else:
            bound = DEN
        if h >= 12:
            pure = (up(m['trit'][h]*ONE, UNIT) if h < 22
                    else trit[bisect_right(grid, h)-1])
            value = pure + up(63*ONE*7**h, 100*9**h)
            bound = min(bound, sixth_up(value**5, ONE**5))
        C.append(bound)
    for r in range(1, H+1):
        bound = sixth_up(small_right[min(8, r)], UNIT)
        if r >= 10:
            pure = (up(m['real'][r]*ONE, UNIT) if r < 22
                    else real[bisect_right(grid, r)-1])
            bound = min(bound, sixth_up(pure**5, ONE**5))
        t = 3*r//2
        if t >= 22:
            value = real[bisect_right(grid, t)-1]+exp_minus(2*t, 9)
            bound = min(bound, sixth_up(value**5, ONE**5))
        D.append(bound)
    print('Initial left bounds in units 10^-8', C[:14])
    print('Initial right bounds in units 10^-8', D[1:14])
    assert min(C[:13]+D[1:13]) > DEN//100
    return C, D


def heat(C, D):
    # ceil(log2(3)*r) from exact integer bit lengths. For h<=H the
    # list of right boundary positions is sparse, with at most one per row.
    rows = {}
    p = 1
    for r in range(1, H+1):
        p *= 3
        h = p.bit_length()
        assert h not in rows
        rows[h] = r
    row = []
    mass = 0
    floor_mass = 0
    for h in range(H+1):
        if h:
            for r in range(len(row)-1, 0, -1):
                row[r] = up(2*row[r]+row[r-1], 3)
            row[0] = C[h]
        else:
            row = [C[0]]
        if h in rows:
            r = rows[h]
            assert r == len(row)
            row.append(D[r])
            floor_mass += D[r]**6
        if h < H:
            mass += sum(x**6 for x in row)
    last = len(row)-1
    assert last > 2000
    # For h>H, C_h <= 11/h. For r>last, D_r <= 10/r.
    # Use the inequality at H then sum 1/k^2 by integration.
    assert 63*H**2*7**H < 100*9**H
    assert (11**6-10**6)*H**4 > 100**5
    energy = Fraction(sum(x*x for x in row), DEN**2)
    residual = energy + Fraction(121, H)+Fraction(100, last)
    square_tail = Fraction(3, 2)*residual**3
    floor_tail = Fraction(10**6, 5*last**5)
    total = Fraction(mass+floor_mass, DEN**6)+square_tail+floor_tail
    print('Last right index', last)
    print('Millionths rounded up, through row H-1, separate floor, energy at H, '
          'heat tail, total including later floors',
          *[up(x.numerator*10**6, x.denominator) for x in
            [Fraction(mass, DEN**6), Fraction(floor_mass, DEN**6),
             energy, square_tail, total]])
    assert total*Fraction(1001, 1000)**6 < 1


if __name__ == '__main__':
    elementary_checks()
    heat(*bounds(masks()))
