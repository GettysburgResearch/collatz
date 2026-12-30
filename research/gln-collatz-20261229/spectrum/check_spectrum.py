"""Exact tests of the local rank claim plus floating diagnostics. Python 3.10+, NumPy."""
import numpy as np
def T(x): return (3*x+1)//2 if x&1 else x//2
def sign(x):return 2*(x&1)-1
def rank(bits,n):
    x=sum(int(f)<<k for k,f in enumerate(bits))
    mask=(1<<n)-1
    basis={}
    for j in range(n):
        v=(x>>j)&mask
        while v:
            k=v.bit_length()
            if k not in basis:
                basis[k]=v
                break
            v^=basis[k]
    return len(basis)
def run(n):
    grid=list(range(1,2*n)); t0=(n-1).bit_length()
    m=0; d=0; last=-1; mn=n
    for t in range(300):
        if t>=t0:
            for f in [lambda v:v>2, lambda v:sign(v)==sign(T(v)),
                      lambda v:v%3==0,lambda v:v>2 and v%13==10]:
                bits=list(map(f,grid))
                if any(bits[:n]):
                    r=rank(bits,n)
                    assert 128*r>=n
                    mn=min(mn,r)
                    m+=1
            if max(grid[:n])>2:last=t
            if n<=32 and t<=t0+2:
                choices=sorted(set(grid)-{1,2})
                if len(choices)<=17:
                    for v in range(1<<len(choices)):
                        f=dict(zip(choices,[(v>>l)&1 for l in range(len(choices))]))
                        z=[f.get(x,0) for x in grid]
                        if any(z[:n]):
                            r=rank(z,n)
                            assert 128*r>=n
                            d+=1
            if max(grid)<=2:break
        grid=list(map(T,grid))
    print('N',n,'terminal tests with witness',m,'min binary rank',mn,
          'exhaustive small label witnesses',d,'last miss',last)
    assert t<299
    return last
def matrix_witness(n,t):
    ys=[]
    for x in range(1,2*n):
        for _ in range(t):x=T(x)
        ys.append(x)
    vals=np.array(ys,dtype=np.int64)
    f=(vals>2).astype(float)
    assert f[:n].sum()>0
    i=np.arange(n)
    H=f[i[:,None]+i[None,:]]
    S=np.roll(np.eye(n),1,axis=0)
    J=1j*(S-S.T)
    D=J@H+H@J
    assert np.all(D[1:-1,1:-1]==0) and np.linalg.matrix_rank(D)<=4
    e,U=np.linalg.eigh(J)
    keep=(np.abs(e)>1e-10)
    e=e[keep]; U=U[:,keep]
    H2=U.T.conj()@H@U
    D2=U.T.conj()@D@U
    assert np.max(np.abs(D2-H2*(e[:,None]+e[None,:])))<1e-8
    opp=e[:,None]*e[None,:]<0
    ev=np.linalg.eigvalsh(H2*opp)
    assert abs(ev+ev[::-1]).max()<1e-8
    def inertia(H):
        eig=np.linalg.eigvalsh(H)
        return int(sum(eig<-0.5/n)),int(sum(eig>0.5/n))
    q=[]
    for theta in (np.arange(17)+0.123)/17:
        a=2-2*np.cos(2*np.pi*theta*(vals-1-(1-(vals%2))))
        q.append(inertia(a[i[:,None]+i[None,:]]))
    print('N',n,'t',t,'misses',int(f[:n].sum()),'binary rank',rank(f,n),
          '(-,+) at 1/(2N)',inertia(H),'min counts over 17 phases',np.min(q,axis=0))
if __name__=='__main__':
    for n in [8,16,31,32,64,128,256,512,1024,2048]:
        t=run(n)
        if n==256:
            for u in (8,40,72,t):matrix_witness(n,u)
