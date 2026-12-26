"""DensitySwitch.md, finite pilots on ordinary positive integers. Python 3.10+."""


def T(x):
    return (3*x+1)//2 if x%2 else x//2


def a(m):
    return (m+15)//16


def aux(x):
    if x%6!=3:return None
    w=((x//6)&((1<<a(x.bit_length()))-1))
    if w.bit_length()<=a(x.bit_length())//2:return w
    return None


def G(x):
    return x%6==5 and ((x//6)&((1<<a(x.bit_length()))-1))==0


def grid_delta(x,step):
    # x mod (6*2^j), using only one division by a small integer.
    j=step.bit_length()-3
    return (((x>>j)%6)<<j)+(x&((1<<j)-1))


def grow(x,w=None):
    m=x.bit_length()
    step=6<<a(m+5)
    t=T(x)
    r=5 if w is None else 6*w+3
    y=t+grid_delta(r-t,step)
    assert G(y) if w is None else aux(y)==w
    assert x<y and t<=y<t+step and y.bit_length()<=m+5
    return y


def release(x):
    if x<4096:return 2
    step=6<<a(x.bit_length()+5)
    z=(T(x)+1)//2
    d=z+grid_delta(3-z,step)
    assert aux(d)==0 and 3*x<=4*d and 10*d<=9*x
    return 2*d


def marked(x,budget):
    if x==1 or x%2==0:return False
    t=T(x)
    if t & (t-1)==0:return True
    m=x.bit_length()
    L=m if budget is None else min(m,budget*m.bit_length())
    y=x
    for _ in range(L):
        y=T(y)
        if y<x:return False
    return True


def width(z,l):
    assert 0<=z<1<<l
    return format(z,'0'+str(l)+'b')


def circuit_step(w):
    v=bin(w)[3:-1]
    k=v.find('0')
    if k<65 or not k%2:return None
    d=k.bit_length()
    if len(v)!=k*(6+2*d)+11:return None
    l=k+1
    h=l+k*(2+2*d)
    progress=v[h:h+k]
    j=progress.count('1')
    if progress!='1'*j+'0'*(k-j):return None
    vals=v[h+k:h+2*k]
    c=int(v[h+2*k:],2)
    rows=[]
    for i in range(k):
        u=l+(2+2*d)*i
        op=int(v[u:u+2],2)
        p=int(v[u+2:u+2+d],2)
        q=int(v[u+2+d:u+2+2*d],2)
        if not ((0<p<=i if op>=2 else p==0) and (0<q<=i if op==3 else q==0)):
            return None
        rows.append((op,p,q))
    if j==k:
        if vals[-1]=='1' or not c:return None
        return w-2
    op,p,q=rows[j]
    ans=(op==1 or op==2 and vals[p-1]=='0'
         or op==3 and vals[p-1]=='1' and vals[q-1]=='1')
    vals=vals[:j]+str(int(ans))+vals[j+1:]
    out=v[:h]+'1'*(j+1)+'0'*(k-j-1)+vals+width(c,k+10)
    return int('1'+out+'0',2)


def F(x,e=None,P=None,budget=None):
    # e and P[i] are stipulated halt times. None denotes never.
    if x==1:return 2
    if x%2==0:return x//2
    w=aux(x)
    time=x.bit_length().bit_length()-1
    if w is not None:
        if not w:return release(x)
        if w%2:
            tau=None if P is None else P.get(w//2)
            if tau is not None and tau<=time:return release(x)
            return grow(x,w)
        out=circuit_step(w)
        return release(x) if out is None else grow(x,out)
    if G(x) or marked(x,budget):
        return release(x) if e is not None and e<=time else grow(x)
    return T(x)


def start(w,n):
    ref=1<<(n-1)
    x=ref+(6*w+3-ref)%(6<<a(n))
    assert x.bit_length()==n and aux(x)==w
    return x


def circuit(ans):
    k=65;d=k.bit_length()
    regs=width(ans,2)+'0'*(2*d)
    for i in range(1,k):
        if i<=2:regs+='10'+width(i,d)+'0'*d
        else:regs+='11'+width(i,d)*2
    payload='1'*k+'0'+regs+'0'*(2*k)+'1'*(k+10)
    S=len(payload)
    assert S==k*(6+2*d)+11
    n=128*(S+10)
    w=int('1'+payload+'0',2)
    x=start(w,n);y=x;drop=None
    for j in range(1,n+1):
        y=F(y)
        if drop is None and y<x:drop=j
    assert (drop is not None)==bool(ans) and y%2==1-ans
    print('Circuit',ans,'bits',n,'first drop',drop,'parity',y%2,
          'endpoint length',y.bit_length(),flush=True)


def small():
    for budget in (None,1):
        count=marks=0
        for x in range(2,65537):
            if x&(x-1)==0:continue
            y=x
            while y%2==0:y//=2
            if aux(y) is not None:continue
            count+=1
            for j in range(1000):
                assert y>1 and aux(y) is None
                if G(y) or marked(y,budget):
                    marks+=int(not G(y))
                    z=F(y,budget=budget)
                    assert G(z) and z>y
                    u=F(y,e=0,budget=budget)
                    for _ in range(200):
                        if u==1:break
                        u=F(u,e=0,budget=budget)
                    assert u==1
                    break
                y=T(y)
            else:raise AssertionError('entrance')
        print('Budget',budget,'entrances',count,'via mark outside G',marks)
    for m in range(13,2400):
        for z in (1<<(m-1),(1<<m)-2):
            x=z+1
            release(x)
            grow(x)
            grow(x,(1<<(a(m)//2))-1)
    for i in (0,1,123):
        x=start(2*i+1,512)
        y=x
        for _ in range(250):
            y=F(y,e=0)
            assert aux(y)==2*i+1 and y>x
        y=x
        for j in range(10000):
            if y==1:break
            y=F(y,P={i:10})
        assert y==1
        print('Auxiliary code',i,'250 growing transitions, halt pilot reached 1 at',j)
    y=5
    for j in range(5000):
        if y==1:break
        y=F(y,e=8)
    assert y==1
    print('Delayed global switch from 5 reached 1 at',j,flush=True)


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Keep assertions enabled')
    small()
    circuit(1)
    circuit(0)
