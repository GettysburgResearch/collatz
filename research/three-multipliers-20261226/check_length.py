"""Length-window reductions. Python 3.10+. Run beside check_broadcast.py."""
from itertools import product
from check_broadcast import arrange, G, T, eval_sum, residue


def addend(h,D):
    n=9*h+8
    m=1<<n
    q=residue(512,27,2*m)
    S=sum(pow(q,d,2*m) for d in D)%(2*m)
    b=(1<<14)*m+(1-17*residue(S//2,3,m))%m
    b+=((1-b)*pow(m,-1,3)%3)*m
    assert b%3==1 and (b-1)%(1<<(9*min(D)-1))==0
    assert (18*(b-1)+51*S)%m==0
    return b


def possible(s):
    if s%4:return False
    z=s-17*pow(9,-1,128)%128
    for _ in range(6):s,z=T(s),T(z)
    return s%2 and not z%2


def launch(graph,data,stretch=4):
    h,t,D,paired=arrange(graph,stretch)
    n=9*h+8
    b=addend(h,D)
    m=1<<(n+1)
    q=residue(512,27,m)
    co=[-194 if i in paired else -97 for i in range(h)]
    for j in range(0,h,2):
        co[j]=(-46 if j<h-1 else -97)+51*sum(d<=j for d in D)
    for idx,j in enumerate(t[:-1]):
        co[j]=-46 if graph[idx] or data[idx] else -97
    z=eval_sum(co,q,m)
    ref=residue(4*z-27*(3*b+2),243,m)
    d=1<<(9*h+2)
    for c in range(32,64):
        x=(ref%d)+c*d
        r=(x-ref)//d
        s=(r*pow(3,3*h+2,128))%128
        if possible(s):
            assert x%4==3 and x.bit_length()==n
            return x,b,n,t,s
    raise AssertionError('No high lift')


def pilot(graph,data,stretch=4):
    x,b,n,t,s=launch(graph,data,stretch)
    ans=[]
    for i,inc in enumerate(graph):
        ans.append(not any(ans[j] for j in inc) if inc else bool(data[i]))
    h=t[-1]
    y=x;lo=None
    counts=[];bitlog=[]
    for i in range(n):
        assert n-10<=y.bit_length()<=n+21
        if i==2+9*h:
            assert x<y<4*x and lo>x
            assert (y-s+int(not ans[-1])*17*pow(9,-1,128))%128==0
            terminal=y
        if 2<=i<2+9*h:
            j=(i-2)//9
            if (i-2)%9==0:
                if j%2==0: fire=j!=h-1
                else:fire=j in t and ans[t.index(j)]
                counts.append((int(fire),[]))
            if y%4==3:counts[-1][1].append((i-2)%9)
        bitlog.append(y%2);y=G(y,b)
        lo=y if lo is None else min(lo,y)
    for j,(fire,seen) in enumerate(counts):
        assert seen==([1] if fire else [])
        assert sum(bitlog[2+9*j:2+9*(j+1)])==3
    assert (lo<x)==ans[-1]==bool(y%2)
    return n,b,lo<x,y%2,terminal*10000//x


def target(m,s):
    """Representative at length m, s transitions before release."""
    assert m%192==27
    if s==0:
        y=((1<<(m+1))-1)//3
        assert y.bit_length()==m and y%4==1 and y%3==2 and T(y)==1<<m
        return y
    base=1<<(m-3)
    if s is None or s+1>=m-3:low=base-1
    else:low=((pow(pow(3,s+1,base),-1,base)<<(s+1))-1)%base
    y=4*base+low
    y+=((2-y)*pow(base,-1,3)%3)*base
    assert y.bit_length()==m and y%4==3 and y%3==2
    return y


def track_check():
    cases=0
    for j in (1,2,4,5,13,22):
        m=192*j+27
        step=384*(j&-j)
        for s in (1,2,3,5,23,m-5,m-4,m-3,m,m+4,None):
            x=target(m,s)
            y=target(m+step,None if s is None else s-1)
            b=2*y-3*x
            assert 0<b<(1<<(m+step+1))
            assert (b-1)%(3*(1<<(m-3)))==0
            assert G(x,b)==y
            cases+=1
    # Five adjacent launches beyond the growth cutoff.
    j=769
    m=192*j+27
    assert m>=384**2 and j%2==1
    x=target(m,5)
    for s in range(5,0,-1):
        y=target(m+384,s-1)
        b=2*y-3*x
        assert (b-1)%(3*(1<<(m-3)))==0 and G(x,b)==y
        x=y;m+=384
    assert T(x)==1<<m
    print('Track identities',cases,'plus five consecutive transitions to a release at',m,'bits')


def main():
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    hits=[x for x in range(128) if possible(x*pow(3,-1,128))]
    print('Good high lifts',hits)
    assert max(y-x for x,y in zip(hits,hits[1:]+[128+hits[0]]))<=32
    for k in range(128):
        assert any(possible((k+c)*pow(3,-1,128)) for c in range(32,64))
    greedy=[
      ((),(0,)),
      ((),(),(0,1),(2,)),
      ((),(0,),(0,),(1,2),(3,)),
      ((),(),(0,),(0,),(1,2),(3,4),(5,)),
      ((),(),(0,),(0,),(1,),(1,),(2,4),(3,5),(6,7),(8,))]
    cnt=largest=0
    for graph in greedy:
        b0=None
        for bits in product((0,1),repeat=sum(not row for row in graph)):
            n,b,d,p,r=pilot(graph,bits)
            if graph==greedy[1]:
                print(bits,'n',n,'descent',d,'parity',p,'floor(10000*S/X)',r)
            assert b0 is None or b==b0
            b0=b;cnt+=1;largest=max(n,largest)
    print('Checked both questions on',cnt,'full launches through',largest,'bits')
    track_check()


if __name__=='__main__':main()
