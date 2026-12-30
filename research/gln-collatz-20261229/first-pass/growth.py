"""Certificate of slope 3/4 outside all short centers and internal long zero runs."""
from itertools import product
from collections import defaultdict

def N(w):
    c=0
    for i,b in enumerate(w):
        if b=='1': c=3*c+(1<<i)
    return c

def step(allowed,n):
    by_grade=defaultdict(set)
    for bits in product('01',repeat=n):
        w=''.join(bits)
        by_grade[w.count('1')].add(N(w))
    nxt=set()
    for prefix in allowed:
        for bit in '01':
            w=prefix+bit
            if w[1:] not in allowed or '000' in w: continue
            z=N(w)
            B=by_grade[w.count('1')]
            if not any(x<z and 2*z-x in B for x in B):
                nxt.add(w)
    return nxt

words={''}
for n in range(1,15): words=step(words,n)
V={w[:-1] for w in words}|{w[1:] for w in words}
p=dict.fromkeys(V,0)
for j in range(len(V)):
    q=p.copy()
    for w in words:
        v=w[:-1]
        q[v]=max(p[w[1:]] + 3-4*int(w[0]),q[v])
    if p==q:break
    p=q
assert len(V)==518 and len(words)==727
assert max(p.values())==13 and min(p.values())==0
assert all(3-4*int(w[0])<=p[w[:-1]]-p[w[1:]] for w in words)
print('potential verified at 518 vertices and 727 edges, range 0..13')
# Longer internal zero runs. Position numbers start at zero.
for a in range(5,101):
    w='1'+'0'*(a-2)+'1'
    t=-3+3*2**(a-3)
    assert N(w)-t==3*2+2**(a-3)
    assert N(w)+t==3*2**(a-3)+2**(a-1)
