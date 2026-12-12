"""Check the shape of the three elementary DFS transcripts and count shared nodes once."""
from collections import Counter
from pathlib import Path
import sys

def main(directory):
    visits, pruned, hist = Counter(), Counter(), Counter()
    common = None
    latest, first, leaves = 0, 0, 0
    for t in range(3):
        lines = (directory / f"scan136-{t}.txt").read_text().splitlines()
        assert lines[0] == f"bits 136 split 36 index {t} modulus 3 prefix_tasks 130"
        if common is None:
            common = lines[1:37]
        assert common == lines[1:37]
        total = 0
        for k in range(136):
            label, depth, v, p = lines[k+1].split()
            assert label == "k" and int(depth)==k and 0<=int(p)<=int(v)
            total += int(v)
            if not t or k>=36:
                visits[k] += int(v)
                pruned[k] += int(p)
        hh = {}
        for line in lines[137:-1]:
            label, i, n = line.split()
            assert label=="h" and 0<=int(i)<512 and int(n)>0 and int(i) not in hh
            hh[int(i)] = int(n)
        hist.update(hh)
        row = lines[-1].split()
        assert row[0]=="OK" and row[1::2]==["nodes","leaves","latest","first"]
        v,n,d,x = map(int,row[2::2])
        assert v==total and n==sum(hh.values()) and d==max(hh)
        leaves += n
        if d>latest or (d==latest and x<first):
            latest,first=d,x
    assert visits[0]==1 and visits[1]==0
    for i in range(2,136):
        assert visits[i]==sum(visits[j]-pruned[j] for j in (i-2,i-3))
    x = first
    for _ in range(latest):
        assert x>=first
        if x%4==0:
            x=3*(x//4)
        else:
            assert x%8==7
            x=9*(x//8)+8
    assert x<first or (x%4!=0 and x%8!=7)
    print("nodes",sum(visits.values()),"symbolic drops",sum(pruned.values()),
          "leaves",leaves,"latest",latest,"number at latest",hist[latest],"first",first)

if __name__=="__main__":
    assert __debug__
    main(Path(sys.argv[1]) if len(sys.argv)>1 else Path("."))
