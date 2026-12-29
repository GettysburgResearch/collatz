"""Two unpromising pressure parameter choices in Further.md."""
from fractions import Fraction as Q
from pathlib import Path
from verify_pressure import logs


def interval_costs(name, slots, headers):
    data=iter(Path(__file__).with_name(name).read_text().splitlines())
    co=[Q(1)]
    for s in slots[::-1]:
        tau=co[0]/s+sum(co[1:])
        co=[(1-tau)/2,co[0]/(2*s)]+[w/2 for w in co[1:]]
    ans=[]
    for header in headers:
        assert next(data)==header
        rows=[list(map(int,next(data).split())) for _ in co]
        bounds=[logs(row[s]) for row,s in zip(rows,[1]+slots)]
        ans.append([sum(w*x[j] for w,x in zip(co,bounds)) for j in (0,1)])
    assert not list(data)
    return ans


def main():
    (lo,hi),=interval_costs('binary_control.txt',[3,3]+[2]*10,
                           ['binary 14 16384 987'])
    print("No consecutive evens, 14 bits",float(lo/14),float(hi/14))
    assert Q(5688,10000)<lo/14<=hi/14<Q(569,1000)
    costs=interval_costs('calendar.txt',[3]+[2]*11,
         ['1ABAB 1 1 30','1ABAB 1 2 30','1ABAB2ABABAB 1 1 4141','2ABAB2ABABAB 2 1 6766'])
    gl,gh=logs(3)
    vl,vh=logs(Q(113,80))
    ul,uh=2-gh,2-gl
    dl,dh=2*gl-3,2*gh-3
    al,ah=ul-2*dh,uh-2*dl
    el,eh=vl-uh-ah,vh-ul-al
    assert 0<el<=eh<dl-2*ah and dh-2*al<al and uh<vl<=vh<1-uh
    freq=[dl-2*ah-eh,el,al-eh,el]
    lo=sum(f*p[0] for f,p in zip(freq,costs))/gh
    print("Calendar at 5.65, lower bound on the chosen cost",float(lo))
    assert lo>Q(1,2)


if __name__=='__main__':
    main()
