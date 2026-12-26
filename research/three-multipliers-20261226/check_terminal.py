"""Exact same-start comparison in Terminal.md. Requires check_broadcast.py."""
from fractions import Fraction as F
from itertools import product
from check_broadcast import arrange, eval_sum, residue, T


def tail(s):
    g=low=F(1)
    for _ in range(6):
        g*=F(3 if s%2 else 1,2)
        low=min(low,g)
        s=T(s)
    return s%2,low


delta=residue(17,9,128)
good={s for s in range(128) if tail(s)[0] and not tail((s-delta)%128)[0]
      and 18*tail(s)[1]<5 and 11*tail((s-delta)%128)[1]>5}


def program(h,D):
    m=1<<(9*h+7)
    q=residue(512,27,2*m)
    S=sum(pow(q,d,2*m) for d in D)%(2*m)
    b=(1-17*residue(S//2,3,m))%m
    b+=((4-b)*pow(m,-1,9)%9)*m
    assert b%9==4 and 1<b<9*m and (18*(b-1)+51*S)%m==0
    assert ((b-1)>>(9*min(D)-1))%2==1
    return b


def schedule(h,start):
    for qp in (start+(-start)%32,start+(-start)%32+64):
        p=qp-3*h
        z=3**qp
        n=z.bit_length()-2+6
        e=n-6-9*h-p
        if (11<<(n-6))<=5*z<=(18<<(n-6)):
            assert e>0 and pow(3,qp,128)==1
            return n,p,e
    raise AssertionError('rotation')


def launch(graph,data,stretch=4):
    h,t,D,paired=arrange(graph,stretch)
    b=program(h,D)
    n,p,e=schedule(h,60*h)
    m=1<<(9*h+7)
    q=residue(512,27,m)
    co=[-194 if i in paired else -97 for i in range(h)]
    for idx,j in enumerate(t[:-1]):
        co[j]=-46 if graph[idx] or data[idx] else -97
    y=residue(eval_sum(co,q,m),27,m)
    # R+1 has p trailing zeros. Compute the quotient at smaller precision.
    u=residue((y<<e)+1,3**p,1<<(n+1-p))
    R=((u<<p)-1)%(1<<(n+1))
    d=1<<(n-6)
    for c in range(32,64):
        x=(R%d)+c*d
        s=((x-R)//d)%128
        if s in good:
            assert x.bit_length()==n
            return x,b,n,p,e,t,s
    raise AssertionError('lift')


def trial(graph,data,stretch=4):
    x,b,n,p,e,t,s=launch(graph,data,stretch)
    h=t[-1]
    ans=[]
    for i,inc in enumerate(graph):
        ans.append(not any(ans[j] for j in inc) if inc else bool(data[i]))
    y=w=x
    first=None
    K=3**p
    base=(-pow(2,-e,K))%K
    shift=(b-1)//3
    def eligible(v):
        if v%24!=19 or not n<=v.bit_length()<=n+9*h+5:return False
        # Exact distance to one of H rational progressions.
        scale=1
        for j in range(h):
            diff=((v<<(9*j+1))-base*scale)%(K*scale)
            if min(diff,K*scale-diff)<=(b<<(9*j+1)):return True
            scale*=27
        return False
    def edit(v):
        if v%8!=3:return 0
        return int(eligible(v))-int(eligible(v-shift))
    for i in range(p+e):
        assert not edit(y) and y%2==int(i<p)
        y=T(y)
        assert y>x
    w=y
    for j in range(h):
        fire=[];oy=ow=0
        for u in range(9):
            assert n<=w.bit_length()<=n+9*h+5
            oy+=y%2;ow+=w%2
            y=T(y)
            if edit(w):
                assert edit(w)==1 and edit(w+shift)==-1
                if first is None:first=p+e+9*j+u
                fire.append(u)
                w=T(w)+(b-1)//2
            else:
                w=T(w)
            assert min(y,w)>x
        assert oy==ow==3 and abs(y-w)<b
        assert fire==([1] if j in t and ans[t.index(j)] else [])
    assert y%128==s and w%128==(s-delta*(not ans[-1]))%128
    val1=val2=None
    for i in range(1,7):
        y=T(y)
        w=T(w)+edit(w)*((b-1)//2)
        if y<x and val1 is None:val1=n-6+i
        if w<x and val2 is None:val2=n-6+i
    assert val1 and y%2 and (val2 is not None)==bool(w%2)==ans[-1]
    return n,b.bit_length(),p+e,first,val1,val2,y%2,w%2


def main():
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    assert good=={4,36,64,88,106,112,116,120}
    assert all(any((c-a)%128 in good for c in range(32,64)) for a in range(128))
    assert max(tail(s)[1] for s in good)==F(3,16)
    assert min(tail((s-delta)%128)[1] for s in good)==F(9,16)
    print('All 128 lifts covered. Tail residues',sorted(good))
    for a in range(1000,5000,32):schedule(63,a)
    cases=[
        ((),(0,)),
        ((),(),(0,1),(2,)),
        ((),(0,),(0,),(1,2),(3,)),
        ((),(),(0,),(0,),(1,2),(3,4),(5,))]
    print('inputs, n, B bits, prefix, first edit, drops T and W, parities T and W')
    count=largest=0
    for graph in cases:
        for data in product((0,1),repeat=sum(not v for v in graph)):
            row=trial(graph,data)
            print(data,*row)
            count+=1
            largest=max(largest,row[0])
    print(count,'pairs checked through',largest,'bits')


if __name__=='__main__':main()
