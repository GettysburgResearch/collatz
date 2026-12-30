"""Check the finite coherent winner matrix and a strict spectral bound."""
from fractions import Fraction as F
from pathlib import Path
from verify_pressure import logs
import sys


def main(path):
    t=F(1431,2500)
    rows=Path(path).read_text().splitlines()
    assert len(rows)==13
    for j,line in enumerate(rows):
        d,q,k,*w=map(int,line.split())
        width=3*d+1
        assert d==j+1 and q==2*3**d and len(w)==4*width and sum(w)==k
        a,b,c,e=[sum(v*t**(i+d) for i,v in enumerate(w[h*width:(h+1)*width]))
                 for h in range(4)]
    gap=(1-a)*(1-e)-b*c
    print("At",t,"diagonal",float(a),float(e),"off diagonal",float(b),float(c))
    print("det(I-W)",float(gap),"upper exponent",float(-logs(t)[0]))
    assert 0 <= a < 1 and 0 <= e < 1 and gap>0
    assert -logs(t)[0] < F(805,1000)


if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("greedy_controls.txt"))
