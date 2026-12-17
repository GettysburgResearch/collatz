"""Integer check for the clock cases of LAURENT.md."""
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

class Row(tuple):
    def __add__(self, v):
        return Row(x+y for x,y in zip(self,v))
    def __sub__(self, v):
        return Row(x-y for x,y in zip(self,v))
    def __rmul__(self, c):
        return Row(c*x for x in self)
    def __neg__(self):
        return (-1)*self

def unit(i):
    return Row(int(i==j) for j in range(17))

L=[unit(i) for i in range(6)]
K=[unit(i+6) for i in range(6)]
M=[unit(i+12) for i in range(5)]
T=[100*K[i]-63*L[i] for i in range(6)]
H=[L[i]-K[i] for i in range(6)]
S=2*K[5]-L[0]
zero=unit(-1)

def W(i,j,m):
    return L[j]-K[i]-m

def cases():
    base=[-unit(i) for i in range(17)]+[K[5]-L[0]]
    for i in range(6):
        base.extend([-H[i], -T[i]])
        if i<5:
            base.extend([L[i]-L[i+1],T[i]-T[i+1],
                         37*L[i]-T[i+1]-100*M[i], M[i]-H[i]])
    for mask in range(1,8):
        active=[2*i for i in range(3) if mask & (1<<i)]
        m=M[active[0]]
        I=[j for i in active for j in (i,i+1)]
        rows=base+[M[i]-m for i in active]+[m-M[i] for i in (0,2,4)]
        if len(active)==2:
            i,j=active
            g=37*L[i+1]-T[j]
            C=100*(L[j]-K[i+1])-g
            yield f'cross{mask}',rows+[g-100*m,
                   100*(S-W(i,i+1,m))-C,100*(S-W(j,j+1,m))-C]
        if len(active)==3:
            g,h=M[1],M[3]
            yield 'first',rows+[g-m,g-h,S-W(0,1,m)-W(1,2,g)]
            yield 'last',rows+[h-m,h-g,S-W(4,5,m)-W(3,4,h)]
            yield 'both',rows+[h-m,h-g,g-h,
                 S-W(0,1,m)-W(1,2,g)-W(1,4,g),
                 S-W(4,5,m)-W(3,4,g)-W(1,4,g)]
        if len(active)==3:
            for name,U in [('drop1',[0,3,4,5]), ('drop3',[0,1,2,5]), ('drop13',[0,5])]:
                extra=[m-M[1], m-M[3]]
                for i in U:
                    extra.append(S-sum((W(min(i,j),max(i,j),m)
                                      for j in U if i!=j),zero))
                yield name, rows+extra
        for i in (I if len(active)==3 else (I[0],I[-1])):
            rows.append(S-sum((W(min(i,j),max(i,j),m)
                               for j in I if i!=j),zero))
        if len(active)<3:
            yield f'direct{mask}', rows
            continue
        for bits in (1,3,4,5,6,7):
            B=W(0,5,m) if bits==7 else W(1,4,m)
            extra=[m-M[1], m-M[3], S-3*B]
            for i in active:
                if bits & (1<<(i//2)):
                    extra.append(S-2*B-W(i,i+1,m))
            yield f'cubic{bits}',rows+extra

if __name__=='__main__':
    table=json.loads(Path(__file__).with_name('laurent.json').read_text())
    terms=count=0
    for name,rows in cases():
        coeffs=table.pop(name)
        assert all(type(w) is int and w>0 and 0<=i<len(rows) for i,w in coeffs)
        result=sum((w*rows[i] for i,w in coeffs),zero)
        assert result[5]>0 and result==result[5]*L[5]
        count+=1
        terms+=len(coeffs)
    assert not table
    print(f'Verified {count} clock cases with {terms} terms.')
