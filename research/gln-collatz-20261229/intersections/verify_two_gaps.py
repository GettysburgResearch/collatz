"""Check the numerical pressure bounds in TwoGaps.md from two_gaps.cpp."""
from fractions import Fraction as Q
from pathlib import Path
from verify_pressure import logs
import sys


def entropy(x):
    assert 0 < x < 1
    return -x*logs(x)[0]-(1-x)*logs(1-x)[0]


def main(path):
    gl,gh = logs(3)
    depth = 5
    coeffs = [Q(1)]
    for s in [2]*(depth-1)+[3]:
        tau = coeffs[0]/s + sum(coeffs[1:])
        coeffs = [(1-tau)/2, coeffs[0]/(2*s)] + [v/2 for v in coeffs[1:]]
    origins = [1,3]+[2]*(depth-1)
    omega = sum((1<<r)*s*w for r,(w,s) in enumerate(zip(coeffs,origins)))
    assert omega == Q(31,12)
    lam = Q(1,10000)
    h = entropy(lam)+4*entropy(lam/2)+12*lam
    assert h < Q(582,100000)
    lines = iter(Path(path).read_text().splitlines())
    for b in (2,3):
        assert next(lines) == f"{b} 12 531441 4096"
        table = [list(map(int,next(lines).split())) for _ in range(13)]
        assert all(row[0] == r for r,row in enumerate(table))
        assert all(y[1] == x[2] for x,y in zip(table,table[1:]))
        assert table[0][1]==4096
        base = sum(w*logs(row[s])[1] for w,s,row in zip(coeffs,origins,table))/(12*gl)
        total = base+omega*h/gl
        print("b",b,"base",f"{float(base):.9f}","added",f"{float(omega*h/gl):.9f}",
              "total",f"{float(total):.9f}")
        assert base < Q(485,1000) and total < Q(495,1000)
    assert not list(lines)
    wide = (entropy((gh-1)/3)+entropy(lam)+2*entropy(lam/2))/gl
    print("b >= 4",f"{float(wide):.9f}")
    assert wide < Q(46,100)


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("two_gaps.txt"))
