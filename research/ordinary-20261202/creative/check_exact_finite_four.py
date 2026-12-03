"""Finite endpoint four: exact native counting, source localization and CF arithmetic."""
from fractions import Fraction
from functools import lru_cache
from math import prod
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parent / "coordinator"))
from check_bounded_interval import (ceil_div, log3_ceiling, log_bracket, require,
                                    smallest_denominator, verify_partial_quotients)

PHASE = 10**12
TICKS = 1 << 54
LOG_LOW, LOG_HIGH = (Fraction(*pair) for pair in log_bracket(1024))


@lru_cache(maxsize=None)
def period_floor(low, high):
    left = LOG_LOW + Fraction(1, 6*high)
    right = LOG_HIGH + Fraction(7, 20*low)
    return smallest_denominator(left.numerator, left.denominator,
                                right.numerator, right.denominator)


def fixed_calendar(low, n, left, right):
    width = Fraction(right-left, PHASE)
    require(0 <= left < right <= PHASE, "phase cell")
    lower, upper = Fraction(left, PHASE), Fraction(right, PHASE)
    outer = LOG_HIGH + Fraction(1, 2*low)
    cumulative = []
    for t in range(n+1):
        x = lower+t*LOG_LOW
        y = upper+t*outer
        m = x.numerator//x.denominator
        require(m == y.numerator//y.denominator, "certified common calendar")
        cumulative.append(m)
    return cumulative, width


def physical_diameter(high, width, right):
    # z sorted labels start at exactly 2s; their angular errors differ by p/(2s).
    # Geometric-series majorant of exp(x) after its term of degree eight.
    ln_upper = Fraction(694,1000)
    x = ln_upper*(Fraction(right, PHASE)+Fraction(1,1<<24))
    total = term = Fraction(1)
    for i in range(1,9):
        term *= x/i
        total += term
    total += Fraction(10,9)*term*x/9
    raw = 2*high*total*ln_upper*(width+Fraction(1,1<<23))
    return ceil_div(raw.numerator, raw.denominator)


def native_blocks(clock):
    """Contributions of optional tag bits to the exact initial residue."""
    n = len(clock)-1
    modulus = 1<<clock[-1]
    weights = [(-pow(3,-i-1,modulus)*(1<<clock[i]))%modulus for i in range(n)]
    groups = []
    i = 0
    while i < n:
        if i+1 < n and clock[i+1]-clock[i] == 1:
            groups.append((0,weights[i+1],(weights[i]+weights[i+1])%modulus))
            i += 2
        else:
            groups.append((0,weights[i]))
            i += 1
    return groups


def cyclic_spacing(groups, modulus, count):
    # All frequencies and projections are integers. The optional ndarray only
    # speeds up the finite sorting step; its fixed-width sums stay below 2^55.
    try:
        import numpy as np
    except ImportError:
        points = [0]
        for group in groups:
            points = [(x+d*TICKS//modulus)%TICKS for d in group for x in points]
        points.sort()
        ring = points+[x+TICKS for x in points[:count]]
        return min(ring[i+count]-x for i,x in enumerate(points))
    points = np.array([0],dtype=np.int64)
    for group in groups:
        points = np.concatenate([points+(d*TICKS//modulus) for d in group])%TICKS
    points.sort()
    ring = np.concatenate([points,points[:count]+TICKS])
    return int((ring[count:]-points).min())


def short_result(low, high, n, left, right, indices):
    clock, width = fixed_calendar(low,n,left,right)
    groups = native_blocks(clock)
    require(len(set(indices)) == len(indices) and all(0 <= i < len(groups) for i in indices),
            "selected native blocks")
    sub = [groups[i] for i in indices]
    full, retained = prod(map(len,groups)), prod(map(len,sub))
    target = (period_floor(low,high)*width-1)*retained/full
    count = ceil_div(target.numerator,target.denominator)-1
    if not 1 <= count < retained:
        return False, (count,retained)
    modulus = 1<<clock[-1]
    ticks = ceil_div(physical_diameter(high,width,right)*TICKS,modulus)+len(sub)
    spacing = cyclic_spacing(sub,modulus,count)
    return spacing > ticks, (spacing,ticks,count,retained)


def floor_sum(n,m,a,b):
    """Sum of floor((a*i+b)/m) for 0<=i<n, allowing signed a and b."""
    result = 0
    while True:
        q,a = divmod(a,m)
        result += n*(n-1)//2*q
        q,b = divmod(b,m)
        result += n*q
        height = a*n+b
        if height < m:
            return result
        n,b = divmod(height,m)
        m,a = a,m


def lattice_list(m,v,h,diam,exact):
    modulus, threes = 1<<m, 3**v
    boundary = 0 if m <= h else (1<<(m+1-h))-1
    length = 2*boundary+1
    amax = (threes*boundary+diam)//modulus
    if amax == 0:
        # 3^v divides D and v >= the segment length, so the terminal
        # ternary digit decoder gives D=0.
        return 1
    if length == 1:
        return 1+2*(diam//modulus)
    if exact:
        return (floor_sum(length,modulus,threes,diam-threes*boundary)
                - floor_sum(length,modulus,threes,-diam-1-threes*boundary))
    cap = min((2*amax+1)*(1+2*diam//threes),length*(1+2*diam//modulus))
    if cap <= 64:
        return cap
    residue = threes%modulus
    convergent = Fraction(residue,modulus).limit_denominator(length)
    q,a = convergent.denominator,convergent.numerator
    error = abs(q*residue-a*modulus)
    return min(cap,ceil_div(length,q)*(1+q*(2*diam+2*error)//modulus))


def four_result(low,high,length,left,right,h):
    n = 4*length
    clock,width = fixed_calendar(low,n,left,right)
    require(h >= 1,"positive source resolution")
    diameter = physical_diameter(high,width,right)
    require(diameter < (1<<clock[-1]), "located source word identifies the label")
    shells = 1+(diameter*(1<<h))//(1<<clock[-1])
    bound = 1
    lists = []
    for j in range(0,n,length):
        m = clock[-1]-clock[j]
        if h<m:
            shells += 1
        limit = sum(3**(length-1-i)*(1<<(1+clock[j+i]-clock[j]))
                    for i in range(length))
        count = lattice_list(m,j+length,h,limit,True)
        pairs = 2*(length-1)-(clock[j+length-1]-clock[j])
        native_energy = 6**(length-2*pairs) * 15**pairs
        bound *= count*native_energy
        lists.append(count)
    capacity = period_floor(low,high)*width-1
    require(capacity > 0, "positive required cell population")
    ok = shells**4 * bound * capacity.denominator**4 < capacity.numerator**4
    return ok,(shells,lists)


@lru_cache(maxsize=512)
def coarse_result(low_bits,high_bits):
    length = (log3_ceiling(1<<high_bits)+2)//3+2
    n = 4*length
    h = (3**n).bit_length()-1-high_bits-1
    require(h > 0 and 4*n < (1<<low_bits),"coarse calendar range")
    limit = 5*length*3**(length-1)
    t = max(0,415*(length-1)//1000-1)
    energy = 6**(length-2*t)*15**t
    lists = []
    for i in range(4):
        v = (i+1)*length
        base = (3**((4-i)*length)).bit_length()-1
        lists.append(max(lattice_list(m,v,h,limit,False) for m in range(base,base+3)))
    upper_fourth = (6*(n+1)*energy)**4*prod(lists)
    return upper_fourth < (1<<(2*low_bits-32)),(length,lists)


def coarse_cover(start=512,stop=65536):
    slabs = []
    while start < stop:
        end = min(stop,max(start+1,start*106//100))
        passed,_ = coarse_result(start,end)
        while not passed and end>start+1:
            end = (start+end)//2
            passed,_ = coarse_result(start,end)
        require(passed,("coarse slab",start,end))
        slabs.append((start,end))
        start = end
    return slabs


def main():
    counts = {"short":0,"four":0}
    covered = 1<<71
    for line in (ROOT/"exact_four_parameters.txt").read_text().splitlines():
        if not line or line.startswith("#"):
            continue
        mode,*data = line.split()
        z,a,b,div,n,left,right,*args = map(int,data)
        require(0<=a<b and div>0,"height endpoints")
        low=(a<<z)//div
        high=(b<<z)//div
        require(low==covered and high>low,"connected finite height intervals")
        covered=high
        if mode=="short":
            passed,receipt=short_result(low,high,n,left,right,args)
        elif mode=="four":
            require(len(args)==1,"one four-segment resolution")
            passed,receipt=four_result(low,high,n,left,right,args[0])
        else:
            raise ValueError(mode)
        require(passed,(mode,z,receipt))
        counts[mode] += 1
    require(covered==1<<512,"short to coarse join")
    print("located native-source intervals",counts,flush=True)
    slabs=coarse_cover()
    print("coarse lattice-source slabs",len(slabs),slabs[0],slabs[-1],flush=True)
    print("convergent partial quotients",verify_partial_quotients(65536))


if __name__=="__main__":
    main()
