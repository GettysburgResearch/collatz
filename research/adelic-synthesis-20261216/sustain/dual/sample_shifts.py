"""Run, resume and summarize the binary-period experiment in shift_count.cpp."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor, as_completed
import csv
from math import sqrt, pi, log2
from pathlib import Path
from subprocess import check_output
from io import StringIO

if not __debug__:
    raise RuntimeError("Run with assertions enabled. Remove -O and unset PYTHONOPTIMIZE.")

sizes = {256: 20000, 1024: 15000, 4096: 8000, 16384: 4000, 32768: 1500}
batches = 64
names = "octave two near three five half split".split()
fields = "l,kind,t,samples,seed,abs_gap,gap_sq,ties,merged".split(",")
summary = fields[:4] + fields[5:]


def dates(l):
    n = round(l/(1-log2(3)/2))
    return (l, n//2, n, 5*n//4, 3*n//2, 2*n)


def jobs(rounds=batches):
    for j in range(rounds):
        for l, size in sizes.items():
            yield l, size, 10000*l+j+7


def verify(rows, settings):
    for l in settings:
        for name in names:
            prev = 0
            for t in dates(l):
                s, a, b, tied, merged = rows[l,name,t]
                assert s == settings[l]
                assert 0 <= prev <= merged <= tied <= s
                assert s-tied <= a <= (s-tied)*t
                assert a*a <= s*b and a <= b <= t*a
                assert (b-a)%2 == 0
                if t == l and name == "two":
                    assert (a,b,tied,merged) == (0,0,s,0)
                prev = merged
    assert len(rows) == len(settings)*len(names)*6


def parse(data, job=None, *, rounds=batches):
    rows = {}
    for raw in csv.reader(StringIO(data)):
        if job is not None:
            l,size,seed = job
            assert len(raw)==len(fields)
            assert [int(raw[i]) for i in (0,3,4)]==[l,size,seed]
            del raw[4]
        elif raw==summary:
            continue
        assert len(raw)==len(summary)
        key=(int(raw[0]),raw[1],int(raw[2]))
        assert key not in rows
        rows[key] = list(map(int,raw[3:]))
    verify(rows, {job[0]: job[1]} if job else {l:rounds*s for l,s in sizes.items()})
    return rows


def compute(path, exe, job):
    saved = path/("batch-%d.csv"%job[2])
    if not saved.exists():
        text=check_output([exe]+list(map(str,job)),text=True)
        parse(text,job)
        tmp=saved.with_suffix(".tmp")
        tmp.write_text(text)
        tmp.replace(saved)
    return parse(saved.read_text(),job)


def collect(path, exe, workers, *, rounds=batches):
    path.mkdir(parents=True,exist_ok=True)
    total={}
    with ThreadPoolExecutor(workers) as pool:
        tasks=[pool.submit(compute,path,exe,job) for job in jobs(rounds)]
        for task in as_completed(tasks):
            for key, scores in task.result().items():
                old=total.setdefault(key,[0]*5)
                total[key]=[x+y for x,y in zip(old,scores)]
    verify(total,{l:rounds*s for l,s in sizes.items()})
    return total


def report(rows):
    print("l kind t samples normalized_gap gap_se tie_rate merger_rate merger_se")
    for l in sizes:
        for name in names:
            for t in dates(l):
                s,a,b,tied,merged=rows[l,name,t]
                norm=sqrt(pi*(1-log2(3)/2)/l)
                gap=a/s
                err=sqrt(max(0.,b/s-gap**2)/(s-1))
                p=merged/s
                print(l,name,t,s,"%.6f %.6f %.6f %.6f %.6f"%(
                    gap*norm,err*norm,tied/s,p,sqrt(p*(1-p)/(s-1))))


if __name__=="__main__":
    parser=ArgumentParser()
    parser.add_argument("path",type=Path)
    parser.add_argument("--exe")
    parser.add_argument("--workers",type=int,default=2)
    parser.add_argument("--save",type=Path)
    parser.add_argument("--rounds", type=int, default=batches,
                        help="Use the first N batches per size (default 64)")
    args=parser.parse_args()
    if not 1 <= args.rounds <= batches:
        parser.error("--rounds must be between 1 and 64")
    if args.path.is_file():
        total=parse(args.path.read_text(), rounds=args.rounds)
    else:
        if not args.exe:
            parser.error("directory argument requires --exe")
        total=collect(args.path,args.exe,args.workers, rounds=args.rounds)
    if args.save:
        with args.save.open("w") as f:
            wr=csv.writer(f,lineterminator="\n")
            wr.writerow(summary)
            for key in sorted(total):
                wr.writerow(list(key)+total[key])
    report(total)
