#!/usr/bin/env python3
"""Exact finite checks for CONTACTS.md. No statistical or infinite claim."""
from collections import defaultdict
from fractions import Fraction
from math import gcd
import argparse


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def run(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = step(x)
    return x, q


def v2(x):
    return (x & -x).bit_length()-1


def odd_part(x):
    return x >> v2(x)


def v3(x):
    a = 0
    while x % 3 == 0:
        x //= 3
        a += 1
    return a


def require(test, message):
    if not test:
        raise ArithmeticError(message)


def stopped_inverses(y):
    # g = 3**q / 2**t. Append the inverse of one chronological step.
    todo = [(y, 0, 0, 1)]
    visited = set()
    while todo:
        v, t, q, pow3 = todo.pop()
        require(t == 0 or v < y, "proper suffix did not reduce its launch")
        require(v not in visited, "duplicate intermediate vertex")
        visited.add(v)
        require(t < y, "path exceeded y")
        if pow3 <= 1 << (t+1):
            x = v*2
            beta = Fraction(y * (1 << (t+1))-pow3*x, 1 << (t+1))
            yield x, t+1, q, beta
        else:
            todo.append((v*2, t+1, q, pow3))
        if v % 3 == 2:
            todo.append(((2*v-1)//3, t+1, q+1, pow3*3))


def check_y(y):
    results = defaultdict(list)
    seen = set()
    for x,t,q,beta in stopped_inverses(y):
        require(1 <= x <= 2*y and x not in seen, "start range/uniqueness")
        seen.add(x)
        g = Fraction(3**q, 2**t)
        require(Fraction(1,2) <= g < 1 and beta >= 0, "multiplier/offset")
        require(run(x,t) == (y,q), "stopped inverse failed forward replay")
        if beta:
            require(beta.denominator == 2**(t-v2(x)), "odd numerator")
        results[beta].append((x,t,q))
    for beta, paths in results.items():
        require(len({q for x,t,q in paths})==len(paths), "duplicated grade")
        require(len({q+v3(x) for x,t,q in paths}) == 1, "3-order")
        require(len({odd_part(x)//3**v3(x) for x,t,q in paths})==1, "core")
        if beta:
            require(len({t-v2(x) for x,t,q in paths})==1, "odd clock")
    for h in range(max(map(len,results.values()))+1):
        count = sum(len(paths)>h for paths in results.values())
        require(count*3**h <= 2*y, "contact count")
    return results


def paired_choice(b,t,h):
    # Choose and freeze bits of X=b+2**t*z, synchronizing X,3**h X.
    scale = 3**h
    while True:
        u, p = run(b,t)
        v, q = run(scale*b,t)
        q += h
        if p != q:
            if p > q:
                u, v, p, q = v, u, q, p
            slope, other = 3**p, 3**q
            # Select a mismatch, then force the lower grade's odd departure.
            z = 0
            if v == u or v2(abs(v-u)) > v2(other-slope):
                z = 1
            r = v2(abs(v-u+(other-slope)*z))
            z &= (1 << r) - 1
            if run(u + slope*z, r)[0] % 2 == 0:
                z += 1 << r
            b += z << t
            t += r+1
        else:
            if u == v:
                return b,t
            u, v = sorted((u,v))
            d = v-u
            if d == 1:
                r, a = 3, 4
            elif d % 2 == 0:
                r, a = 1, 0
            elif d % 4 == 1:
                r, a = 2, 1
            else:
                r, a = 2, 2
            z = ((a-u)*pow(3**p,-1,1 << r)) % (1 << r)
            b += z << t
            t += r


def check_merge(height):
    b, t = 1, 1
    rows = []
    for h in range(1,height+1):
        last = t
        b,t = paired_choice(b,t,h)
        require(t<=30*last+24*height+3, "merger time budget")
        y, q = run(b,t)
        require(q>0 and gcd(y,3)==1 and b%2==1, "center/unit")
        for i in range(h+1):
            require(run(b*3**i,t)==(y,q-i), "merged class")
        rows.append((h,b,t,y,q))
    return rows


def connect(row, m):
    h,b,t,y,q = row
    mod = 3**q
    z0 = pow(2,2*t+2,mod)*m % mod
    for l in range(2*t+2,2*t+2+2*3**(q-1)):
        if z0 == y % mod:
            z = ((m << l)-y)//mod
            x = b+(z << t)
            for i in range(h+1):
                require(run(x*3**i,t)==(m << l,q-i), "routing to target")
            return x,t+l,q
        z0 = 2*z0 % mod
    raise ArithmeticError("missing trit routing")


def forward_contacts(ybound):
    # Independent exact replay. The path ends at a strict running high
    # after the first halving, while the slope is still below one.
    out = defaultdict(set)
    for x in range(2,2*ybound+1,2):
        v, t, q, a = x,0,0,1
        best, previous = 0, set()
        while v not in previous:
            previous.add(v)
            if v % 2:
                q += 1
                a *= 3
            best <<= 1
            v = step(v)
            t += 1
            if a >= 1 << t:
                break
            if a > best:
                if v <= ybound:
                    out[v].add((x,t,q))
                best = a
    return out


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-y',type=int,default=20000)
    parser.add_argument('--forward-y',type=int,default=1000)
    parser.add_argument('--arms',type=int,default=12)
    args=parser.parse_args()
    check_limit=min(args.forward_y,args.max_y)
    direct=forward_contacts(check_limit)
    best = 0
    records = []
    total = 0
    for y in range(1,args.max_y+1):
        groups=check_y(y)
        if y<=check_limit:
            require(direct[y]=={item for l in groups.values() for item in l},
                    f"inverse enumeration mismatch at y={y}")
        total += sum(map(len,groups.values()))
        for b,paths in groups.items():
            if b and len(paths)>best:
                best=len(paths)
                records.append((y,str(b),sorted(paths)))
    print(f"checked {total} stopped segments at y<= {args.max_y}")
    print(f"forward and inverse tables agree through y={check_limit}")
    print("positive-intercept multiplicity records")
    for row in records:
        print(row)
    rows=check_merge(args.arms)
    print("constructed arm classes (H, low bits, adjusted odd count)")
    print([(h,t,q) for h,b,t,y,q in rows])
    for row in rows:
        if row[-1] <= 10:
            h=row[0]
            for m in (1,5,17,101):
                x,t,q=connect(row,m)
                print("routed (H, target, bits of X, time, Q)",(h,m,x.bit_length(),t,q))

if __name__=='__main__':
    main()
