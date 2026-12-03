"""Three-grade source counts for physical odd widths 4.0001 and 4.1."""

from bisect import bisect_right
from fractions import Fraction
from functools import lru_cache
from math import gcd, prod
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "creative"))
import check_exact_finite_four as four
from check_bounded_interval import ceil_div, require


def calibrate():
    # log2(1+x) < x / ln 2. For x=1/40, use two further terms.
    narrow = Fraction(1,40000) / Fraction(693,1000)
    x = Fraction(1,40)
    wide = (x-x*x/2+x**3/3)/Fraction(693,1000)
    require(narrow < Fraction(361,10**7) and wide < Fraction(3564,100000),
            "true exceptional sectors")
    require(narrow + Fraction(1,2**24) < Fraction(365,10**7), "left trim")
    # Distances to the nearest integer for d gamma, with directed endpoints.
    for d in range(1,15601):
        a,b = d*four.LOG_LOW,d*four.LOG_HIGH
        floor=a.numerator//a.denominator
        require(a-floor>Fraction(6,100000) and floor+1-b>Fraction(6,100000),
                ("separated narrow visits",d))
    require(narrow + Fraction(15601,2**72) < Fraction(6,100000), "narrow drift")
    require(gcd(665,1054)==1 and abs(665*four.LOG_LOW-1054) < Fraction(65,10**6) and
            abs(665*four.LOG_HIGH-1054) < Fraction(65,10**6), "wide grid")
    require(narrow+Fraction(1,65536)+Fraction(1,10**8) < Fraction(6,100000),
            "narrow extended cell")
    require((12**1000) < 5**1000 * 2**1264, "lost-pair cost")
    require((wide+Fraction(1,4096)+Fraction(1,10**8)+Fraction(130,10**6))*665 < 24,
            "at most twenty-four grid hits")
    # Small-octave factor-of-two deletion, retaining all full two-grade windows.
    for z in range(71,512):
        n=four.log3_ceiling(1<<(z+4))
        t=max(0,414*(n-1)//1000-1)
        require(2*(n+1)<15601 and 2*(n+1)*3**t*2**(n-2*t) < (1<<(z-23)),
                ("coarse small-period bound",z))
    require(Fraction(1,2*Fraction(694,1000))-Fraction(1,2*15601) > Fraction(72,100),
            "reciprocal average at the new grade")
    require(Fraction(999,1000)**2*Fraction(72,100) > Fraction(694,1000),
            "lower drift exceeds one sixth")


def lower_cells():
    covered=1<<71
    counts={}
    for line in (four.ROOT/"exact_four_parameters.txt").read_text().splitlines():
        if not line or line.startswith("#"):
            continue
        mode,*data=line.split()
        z,a,b,div,n,left,right,*parameters=map(int,data)
        low,high=(a<<z)//div,(b<<z)//div
        require(covered==low,"lower join")
        covered=high
        if z==196:
            require(mode=="four" and n==41 and parameters==[70],"replaced cell")
            n,parameters=42,[72]
        clean_left=left+36500000
        # Same untrimmed calendar, now through the altered terminal date.
        calendar,_=four.fixed_calendar(low,4*n if mode=="four" else n,left,right)
        require(all(Fraction(clean_left,four.PHASE)+i*four.LOG_LOW-b_i >=
                    Fraction(36500000,four.PHASE) for i,b_i in enumerate(calendar)),
                ("true physical grade through terminal",z))
        if mode=="short":
            ok,receipt=four.short_result(low,high,n,clean_left,right,parameters)
        else:
            ok,receipt=four.four_result(low,high,n,clean_left,right,parameters[0])
        require(ok,(z,receipt))
        counts[mode]=counts.get(mode,0)+1
    require(covered==1<<512,"lower endpoint")
    print("trimmed three-grade cells",counts,flush=True)


def middle(low,high):
    _,(length,lists)=four.coarse_result(low,high)
    n=4*length
    require(2*(n+1)<=15601,"clean majority of actual starts")
    t=max(0,415*(length-1)//1000-1)
    energy=6**(length-2*t)*15**t
    return (12*(n+1)*energy)**4*prod(lists)<(1<<(2*low-32))


@lru_cache(maxsize=665)
def wide_remainder(length):
    if length == 0:
        return 0
    scale=10**12
    step=584962500721
    err=max(abs(four.LOG_LOW-1-Fraction(step,scale)),
            abs(four.LOG_HIGH-1-Fraction(step,scale)))
    require(2*665*err + Fraction(3564,100000)+Fraction(1,4096)+Fraction(1,10**8)
            < Fraction(359,10000), "partial-block enclosure")
    points=sorted((j*step)%scale for j in range(length))
    ring=points+[v+scale for v in points]
    return max(bisect_right(ring,v+359*scale//10000)-i for i,v in enumerate(points))


def high_trial(low,high,wide):
    import check_long_exact_four as long_four
    _,(length,lists,upper,threshold)=long_four.bounds(low,high)
    require(4*length < 2**27 and 2**27*10**8 < 2**low, "full-window drift")
    if wide:
        extra=24*(length//665)+wide_remainder(length%665)
    else:
        # Any time in a bin of width 1/65536 when some start could be high.
        # At most two of every 15601, by the separation checked above.
        extra=2*ceil_div(length,15601)
    bits=(12 if wide else 16)+1+4*extra+ceil_div(1264*extra,1000)
    return upper+bits<threshold,(length,lists,extra,upper+bits,threshold)


def cover(start,stop,trial,stride):
    low=start
    count=0
    last=None
    while low<stop:
        high=min(stop,max(low+1,low*stride//100))
        while True:
            ok,rc=trial(low,high)
            if ok: break
            require(high>low+1,("uncovered octave",low,high,rc))
            high=(low+high)//2
        count+=1
        print(low,high,rc,flush=True)
        low=high
        last=rc
    print("joined slabs",start,stop,count,"last",last,flush=True)


def main():
    mode=sys.argv[1] if len(sys.argv)>1 else "lower"
    calibrate()
    if mode=="lower":
        lower_cells()
        cover(512,8192,lambda a,b:(middle(a,b),()),106)
    elif mode=="wide":
        cover(8192,70000000,lambda a,b:high_trial(a,b,True),104)
    elif mode=="narrow":
        cover(70000000,77000000,lambda a,b:high_trial(a,b,False),105)
    else:
        raise ValueError("expected lower, wide, or narrow")


if __name__=="__main__":
    main()
