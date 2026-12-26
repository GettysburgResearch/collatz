"""Exact pilots for ThreeUnits.md. Python 3.10+."""
def block(z,b):
    assert z%4==1
    l=h=z
    for _ in range(8):
        l=(3*l)//2
        h=(3*h+1)//2
    y=l+((1-l)%4)+4*b
    assert y<=h
    seq=[z]
    for t in range(8):
        a=(3*seq[-1])//2
        cap=a
        for _ in range(7-t):
            cap=(3*cap+1)//2
        if cap<y:a+=1
        seq.append(a)
    assert seq[-1]==y
    return seq

def T(x):
    return (3*x+1)//2 if x%2 else x//2

def check_case(b,pairs):
    P=16
    L=P**2
    N=8*L+1
    v=int('10'+'0'+str(b)+'0'*12,2)
    z=(1<<(N-3))+4*v+1
    ys=[z]
    for t in range(L):
        ys.extend(block(ys[-1],b if t<P-1 else 0)[1:])
    x=6*z-1
    assert x.bit_length()==N
    for t,y in enumerate(ys):
        q=6*y-1
        r=6*ys[t+1]-1 if t<8*L else T(q)+3*b
        assert abs(T(q)-r) in (0,3)
        if r!=T(q):
            h=(2*r-1)//3
            assert q not in pairs and h not in pairs and abs(q-h)==2
            pairs[q]=h
            pairs[h]=q
        if t%8==0:
            j=8*L-t
            assert abs((ys[-1]<<j)-y*3**j)<3**j
    return x,N,b

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    pairs={}
    cases=[check_case(i,pairs) for i in range(2)]
    for x,n,b in cases:
        for _ in range(n):
            x=T(pairs.get(x,x))
        assert x%2==b
    print('Exact 2049-bit YES and NO pilots, swaps',len(pairs)//2)
