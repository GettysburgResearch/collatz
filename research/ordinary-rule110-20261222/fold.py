"""Actual one-orbit Boolean aggregation from four.cpp --paths (standard input)."""
import sys
from functools import cache
from itertools import product
from random import Random
from cells import run, atom, rule, score
from selector import constants

# Function index is sum 2**(2*a+b) * f(a,b), table is k,q,x,y.
GATES = [(8,3,98,11),(7,3,89,20),(10,4,881,71),(5,2,2,2),
         (8,3,148,17),(16,7,48202,1610),(8,3,176,20),(10,4,918,74),
         (10,4,197,17),(11,5,3,2),(10,4,917,74),(11,4,1837,74),
         (11,4,1762,71),(12,5,11,2),(13,5,3360,101),(8,3,98,12)]
P4 = (0,1,3,4)
EDGES = {}

def seed(rows,target,h):
    # Clear all ternary denominators together, then invert once.
    num,den=target,1
    for k,q,x,y in reversed(rows):
        num=(num-y*den)<<k
        den*=3**q
        num+=x*den
        h+=k
    return num*pow(den,-1,1<<h)%(1<<h) + (1<<h)


def truth(mask,a,b):
    return (mask >> (2*a+b)) & 1


def adjust(x,k,diffs):
    y,q=run(x,k)
    out=[]
    for d in diffs:
        z,t=run(x+d,k)
        if q!=t:
            return None
        out.append(z-y)
    if len(set(out))<4:
        return None
    return (k,q,x,y),tuple(out)


@cache
def compressed(diffs):
    rows=[]
    while diffs!=P4:
        height=max(map(abs,diffs))
        if height<=24:
            k,x=EDGES[diffs[1:]]
            row,diffs=adjust(x,k,diffs)
        else:
            # An actual contraction for the current signed values suffices.
            def find():
                for length in range(1,18):
                    for start in range(1<<length):
                        a=adjust(start,length,diffs)
                        if a and max(map(abs,a[1]))<height and 3**a[0][1]<2**length:
                            return a
                raise AssertionError("missing contraction")
            row,diffs=find()
        rows.append(row)
        assert len(rows)<200000
    return tuple(rows)


@cache
def wire_data():
    # PR 249's 14-step difference alphabet.
    K,Q=14,9
    B,M=1<<K,3**Q
    cs=constants(K,Q)
    by_residue={c%M:c for c in cs}
    inverse={}
    for i,c in by_residue.items():
        for j,d in by_residue.items():
            inverse[(j-i)%M]=(c,d)
    assert len(inverse)==M and max(cs)-min(cs)<200*(M-B)
    # Signed difference -1 to every integer in [-200,200].
    paths={-1:()}
    by_binary={c%B:c for c in cs}
    for _ in range(6):
        for e,path in list(paths.items()):
            for c in cs:
                d=by_binary.get((c-M*e)%B)
                if d is not None:
                    paths.setdefault((M*e+d-c)//B,path+((c,d),))
    assert all(i in paths for i in range(-200,201))
    return B,M,inverse,paths


@cache
def wire(k,q):
    # Hide the accumulator for exactly the duration of the new child.
    if k==8 and q>=1:
        return ((26,19,61865968,1071459791),),-1
    return displacement(4<<k),4


@cache
def displacement(target):
    B,M,inverse,paths=wire_data()
    d=target
    suffix=[]
    while abs(d)>200:
        c,f=inverse[(B*d)%M]
        suffix.append((c,f))
        d=(B*d+c-f)//M
    rows=[]
    e=-1
    for c,f in paths[d]+tuple(reversed(suffix)):
        x=(-c*pow(M,-1,B))%B
        y=(M*x+c)//B
        e2=(M*e+f-c)//B
        assert run(x,14)==(y,9) and run(x+e,14)==(y+e2,9)
        e=e2
        rows.append((14,9,x,y))
    assert e==target
    return tuple(rows)


def append(rows,child,mask):
    k=sum(z[0] for z in child)
    q=sum(z[1] for z in child)
    delay,m=wire(k,q)
    d=m*3**q
    rows.extend(delay)
    rows.extend(child)
    rows.extend(compressed((0,-1,d,d-1)))
    rows.append(GATES[mask])


def parity(rows):
    k=sum(z[0] for z in rows)
    u=1<<k
    a=seed(rows,0,1)%(2*u)
    a+=((9*u//2-a+2*u-1)//(2*u))*(2*u)
    if a%3==0:
        a+=2*u
    b,c=divmod(a,9)
    x=64*b+{1:4,2:8,4:24,5:34,7:49,8:48}[c]
    assert run(x,6)==(a,2) and x.bit_length()==k+6
    return x


def descent(rows):
    # Answer one -> endpoint 0, answer zero -> endpoint 1.
    k=sum(z[0] for z in rows)
    s=1+sum(z[1] for z in rows)
    m=k+2
    p=8*m
    a=seed(rows,1,p)
    mod=1<<(m+p)
    y=2*(2*a-1)*pow(3,-1,mod)%mod
    r=0
    v=3**s
    while 2*v < 1<<(r+m+p):
        r+=1
        v*=3
    z=(y+1)*pow(3,-r,mod)%mod+mod
    x=(z<<r)-1
    assert x.bit_length()==r+m+p+1
    return x


def verify(rows,answer):
    a=parity(rows)
    assert run(a,a.bit_length())[0]%2==answer
    x=descent(rows)
    n=x.bit_length()
    y=x
    t=0
    for j in range(1,n+1):
        y=(3*y+1)//2 if y&1 else y>>1
        if y<x:
            t=j
            break
    assert t==(n-1 if answer else 0)
    if not answer:
        assert y>x<< (n//8)
    return a.bit_length(),n


def load_edges():
    assert __debug__
    for line in sys.stdin:
        if line.startswith("edge "):
            a,b,c,k,x=map(int,line.split()[1:])
            EDGES[(a,b,c)]=k,x
    assert len(EDGES)==103775


def main():
    load_edges()
    for k,q,x,ys in [(11,4,26,(2,1,1)),(10,4,541,(43,44,44)),(9,3,205,(11,11,11))]:
        for p,y in zip((0,-3,-9),ys):
            assert run(x+p,k)==(y,q)
    for mask,(k,q,x,y) in enumerate(GATES):
        for a,b in product(range(2),repeat=2):
            assert run(x+P4[2*a+b],k)==(y-truth(mask,a,b),q)
    for mask,a,b in product(range(16),range(2),range(2)):
        rows=[(0,0,1-a,1)]
        append(rows,[(0,0,1-b,1)],mask)
        verify(rows,truth(mask,a,b))
    print("16 gates, all 64 cases on both unpadded problems")
    rng=Random(110)
    for n in (3,10,32):
        data=[rng.randrange(2) for _ in range(n+2)]
        masks=[rng.randrange(1,15) for _ in range(n-1)]
        rows=[]
        for j in range(n):
            triple=data[j:j+3]
            row=atom(score(*triple))
            if j:
                append(rows,[row],masks[j-1])
            else:
                rows.append(row)
        # Evaluate the expected answer separately after constructing the program.
        val=rule(*data[:3])
        for j,mask in enumerate(masks,1):
            val=truth(mask,val,rule(*data[j:j+3]))
        lengths=verify(rows,val)
        print(f"{n} overlapping cells, answer {val}, F and G lengths {lengths}")
    # Use a nontrivial right child requiring a displacement beyond the base square.
    rows=[atom(3)]
    child=[atom(4)]
    append(child,[atom(0)],6)
    append(rows,child,8)
    print("nested clean join lengths",verify(rows,1))


if __name__=='__main__':
    main()
