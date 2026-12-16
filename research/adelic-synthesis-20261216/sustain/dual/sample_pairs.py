"""Schedule reproducible two_pair.cpp batches locally, reusing full CSV rows only."""
import argparse
import csv
from concurrent.futures import ThreadPoolExecutor, as_completed
from math import isqrt, sqrt
from pathlib import Path
import subprocess
import os

columns = "n,m,h,samples,seed,tries1,tries2,n00,n01,n10,n11,cpu".split(",")
plan = {256: (10,100000), 1024: (20,50000), 4096: (30,25000), 16384: (32,10000)}


def settings(n):
    r = isqrt(n)
    for j, m in enumerate([1,r//8,r//2,r,2*r,4*r,8*r]):
        yield n,m,j


def jobs():
    for i in range(max(x[0] for x in plan.values())):
        for n,(batches,size) in plan.items():
            if i<batches:
                for _,m,j in settings(n):
                    yield (n,m,size,100000*n+1000*j+i)


def key(row):
    return tuple(int(row[c]) for c in ("n","m","samples","seed"))


def check(row):
    n,m,s,_ = key(row)
    assert int(row["h"]) == (3**m).bit_length()-1 <= n
    assert sum(int(row[c]) for c in columns[7:11]) == s
    assert min(int(row[c]) for c in ("tries1","tries2")) >= s
    assert float(row["cpu"]) >= 0


def read(path):
    rows = {}
    for f in path.glob("batch-*.csv"):
        with f.open() as r:
            [a] = list(csv.DictReader(r,fieldnames=columns))
        check(a)
        assert key(a) not in rows
        rows[key(a)] = a
    assert rows.keys() <= set(jobs())
    return rows


def run(executable, path, job):
    raw = subprocess.check_output([executable]+list(map(str,job)),text=True)
    [a] = list(csv.DictReader(raw.splitlines(),fieldnames=columns))
    check(a)
    assert key(a)==job
    f = path/("batch-%d.csv"%job[-1])
    tmp = f.with_suffix(".tmp")
    tmp.write_text(raw)
    os.replace(tmp,f)
    return job


def table(rows):
    print("n m samples conditional control ratio paired_se")
    for n in plan:
        for _,m,_ in settings(n):
            group = [a for (i,j,_,_),a in rows.items() if i==n and j==m]
            if not group:
                continue
            x,y,z,w = [sum(int(a[c]) for a in group) for c in columns[7:11]]
            total = x+y+z+w
            joint,control = (z+w)/total,(y+w)/total
            if not control:
                raise ValueError("empty control")
            ratio = joint/control
            # Delta method from the sample second moment of J-ratio*C.
            se = sqrt(z+y*ratio**2+w*(1-ratio)**2)/(total*control)
            print(n,m,total,"%.6f %.6f %.6f %.6f"%(joint,control,ratio,se))
    print("batches",len(rows),"of",len(list(jobs())))


if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("path",type=Path)
    p.add_argument("--exe")
    p.add_argument("--workers",type=int,default=2)
    args=p.parse_args()
    args.path.mkdir(parents=True,exist_ok=True)
    rows=read(args.path)
    if args.exe:
        with ThreadPoolExecutor(args.workers) as pool:
            active=[pool.submit(run,args.exe,args.path,j) for j in jobs() if j not in rows]
            for i,task in enumerate(as_completed(active)):
                print(i+1,task.result(),flush=True)
        rows=read(args.path)
    table(rows)
