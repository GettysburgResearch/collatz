"""One pass through an unbounded row. All sampled bits belong to one orbit."""
from itertools import product
from random import Random
from cells import rule, run, seed

# k, q, sample time, memory offsets, input anchors, output anchors
TABLES = [
    (10,4,2,(0,-6,-7),(441,355),(35,35)),
    (17,11,3,(0,-18,-14),(131042,114342),(177146,154561)),
]


def state(a,b):
    return b*(1+a)


def launch(bits, table, guard, anchor):
    k,q,_,p,x,y=table
    rows=[(k,q,x[c],y[c]) for c in bits[2:]]
    base=seed(rows,anchor,guard)
    n=k*len(rows)+guard
    return (base+p[state(*bits[:2])])%(1<<n)+(1<<n)


def verify():
    assert __debug__
    rng=Random(110)
    for table in TABLES:
        k,q,s,p,x,y=table
        for a,b,c in product(range(2),repeat=3):
            i=state(a,b)
            z=x[c]+p[i]
            assert run(z,k)==(y[c]+p[state(b,c)],q)
            assert run(z,s)[0]%2==1-rule(a,b,c)
        count=0
        for w in [1,2,3,4,5,6,7,8,9,10,73,512]:
            words=(product(range(2),repeat=w+2) if w<=10 else
                   [tuple(rng.randrange(2) for _ in range(w+2)) for _ in range(3)])
            for bits in words:
                anchor=rng.randrange(2**19)
                z=launch(bits,table,19,anchor)
                warm=launch((0,0)+bits,table,19,anchor)
                # Here the starting register is fixed and the launch is affine.
                warm,t=run(warm,2*k)
                assert t==2*q and (warm-z)%2**(w*k+19)==0
                for j in range(w):
                    v=rule(*bits[j:j+3])
                    assert run(z,s)[0]%2==1-v
                    z,t=run(z,k)
                    assert t==q
                    count+=1
                assert (z-anchor-p[state(*bits[-2:])])%2**19==0
        print(f"{k}-step table: {count} cells, including width 512")
    # The two distinct rows leave exactly the same terminal residue.
    for table in TABLES:
        k,q,*_=table
        vals=[]
        for word in [(0,0,0,0,0),(0,0,1,0,0)]:
            z=launch(word,table,64,0)
            outputs=[1-run(z,k*j+table[2])[0]%2 for j in range(3)]
            vals.append((outputs,run(z,k*3)[0]%2**64))
        assert vals==[([0,0,0],0),([1,1,0],0)]
    print("Endpoint collision passed")


if __name__=='__main__':
    verify()
