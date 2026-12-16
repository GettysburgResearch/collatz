"""Reproducible, resumable first-intersection experiment. No external packages."""
import argparse
from collections import defaultdict
import csv
from math import asin, erfc, isqrt, log2, pi, sqrt
from pathlib import Path
import subprocess

if not __debug__:
    raise RuntimeError("Run with assertions enabled. Remove -O and unset PYTHONOPTIMIZE.")

plan = {256:10000, 1024:10000, 4096:5000, 16384:3000, 65536:200}
rounds = 64
d = 2-log2(3)
fields = 'n,m,h,b,trials,seed,meet,land,unknown'.split(',')
totals = 'n,m,h,b,trials,meet,land,unknown'.split(',')


def jobs():
    return [(n,size,n*10000+i) for i in range(rounds) for n,size in plan.items()]


def check(job, rows):
    n, size, seed = job
    r = isqrt(n)
    slopes = [r//2,r,2*r,4*r,8*r,-1,-2]
    levels = [3*n//4,n//2,n//4,n//8]
    assert len(rows)==len(slopes)*len(levels)
    k=0
    for m in slopes:
        last = 0
        for b in levels:
            h = (3**m).bit_length()-1 if m>0 else (n//2 if m==-1 else n//4)
            row=rows[k]
            k+=1
            assert row[:6]==[n,m,h,b,size,seed]
            joint,land,unknown=row[6:]
            # Entry from above is always the even step 2z -> z.
            assert 0<=joint==land<=size-unknown<=size
            assert last<=joint+unknown
            last=joint


def reference(n,m,h,b):
    if m>0:
        return erfc(abs(2*m-h)*sqrt(d/(8*(n-b))))
    return 2/pi*asin(sqrt(max(0,1-h/(n-b))))


def parse(s):
    return [list(map(int,row)) for row in csv.reader(s.splitlines())]


def tabulate(rows):
    print("n m b trials met landed unknown prediction gap se")
    for (n,m,h,b,trials,meet,land,unknown) in rows:
        p=meet/trials
        pred=reference(n,m,h,b)
        print(n,m,b,trials,meet,land,unknown,
              "%.6f %.6f %.6f"%(pred,p-pred,sqrt(p*(1-p)/trials)))


def validate_table(rows):
    merged={}
    for row in rows:
        n,m,h,b,trials,meet,land,unknown=row
        assert n in plan and 0<=meet==land<=trials-unknown<=trials
        assert trials==plan[n]*rounds
        merged.setdefault(n,[]).append([n,m,h,b,trials,0,meet,land,unknown])
    assert merged.keys()==plan.keys()
    for n,rr in merged.items():
        check((n,plan[n]*rounds,0),rr)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('path',type=Path)
    parser.add_argument('--exe',type=Path)
    parser.add_argument('--save',type=Path)
    a=parser.parse_args()
    if a.path.is_file():
        with a.path.open() as f:
            assert f.readline().strip().split(',')==totals
            rows=parse(f.read())
        validate_table(rows)
        tabulate(rows)
        return
    a.path.mkdir(exist_ok=True,parents=True)
    sums=defaultdict(lambda:[0,0,0,0])
    count=0
    for i,job in enumerate(jobs()):
        f=a.path/('batch-%d.csv'%job[2])
        if f.exists():
            rows=parse(f.read_text())
        elif a.exe:
            data=subprocess.check_output([str(a.exe.resolve())]+list(map(str,job)),text=True)
            rows=parse(data)
            check(job,rows)
            tmp=f.with_suffix('.tmp')
            tmp.write_text(data)
            tmp.replace(f)
            print("completed",i+1,"of",len(jobs()),job,flush=True)
        else:
            continue
        check(job,rows)
        count+=1
        for row in rows:
            values=sums[tuple(row[:4])]
            for j,x in enumerate([row[4]]+row[6:]):
                values[j]+=x
    print("validated",count,"of",len(jobs()),"batches")
    rows=[list(k)+v for k,v in sums.items()]
    if a.save:
        assert count==len(jobs())
        validate_table(rows)
        with a.save.open("w") as f:
            w=csv.writer(f,lineterminator='\n')
            w.writerow(totals)
            w.writerows(rows)
    tabulate(rows)


if __name__=='__main__':
    main()
