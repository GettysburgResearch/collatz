#!/usr/bin/env python3
"""Fixed 3-multiplier generalized Collatz map, with a finite residue selector.
Self-contained except for the short PROG table from collatz_tag.py. Standard Python 3.10+.
No internet, no giant lookup table, no arguments required. All coordinates are zero based.
The proof is in the accompanying paper. A finite verification is not a universality proof.
"""
from itertools import product
from collections import deque, defaultdict
from functools import lru_cache
from math import prod
from collatz_tag import PROG, DEC, INC, TST, HALT, step

REG_PRIMES=(2,3,5,7,11,13,17,19)
TERMINAL='terminal'
TICK={1,4,7,16}
CLOCK_PRIME=23
def check_clock():
    # Removing the clocked labels leaves an acyclic graph.
    remaining=set(PROG)-TICK
    while remaining:
        sinks={i for i in remaining if not (set(PROG[i][2:]) & remaining)}
        assert sinks
        remaining-=sinks

# A counter instruction is a tuple of length one or two, each member an edge
# (delta_X,delta_Y,destination). For two exits use the first for nonzero,
# second for zero. The nonzero exit always decrements the tested counter.
def counter_program():
    V={}
    start=lambda i: ('pc',i)
    def put(v,*edges):
        assert v not in V
        V[v]=edges
    for i,(kind,r,yes,no) in PROG.items():
        p=REG_PRIMES[r]
        x=(i,'loop')
        if i in TICK:
            # Every infinite path marks infinitely many ticks. Multiply by
            # an unused prime without affecting any tested prime exponent.
            loop=(i,'tick')
            put(start(i),(0,0,loop))
            put(loop,(-1,0,(i,'tick',0)),(0,0,(i,'restore_tick')))
            for j in range(CLOCK_PRIME):
                dest=loop if j+1==CLOCK_PRIME else (i,'tick',j+1)
                put((i,'tick',j),(0,1,dest))
            put((i,'restore_tick'),(0,-1,(i,'tick_unit')),(0,0,x))
            put((i,'tick_unit'),(1,0,(i,'restore_tick')))
        else:
            put(start(i),(0,0,x))
        if kind==INC:
            # Consume X by units, put p units per unit in Y, then move back.
            put(x,(-1,0,(i,'add',0)),(0,0,(i,'back')))
            for j in range(p):
                put((i,'add',j),(0,1,(i,'add',j+1) if j+1<p else x))
            put((i,'back'),(0,-1,(i,'unit')),(0,0,start(yes)))
            put((i,'unit'),(1,0,(i,'back')))
        else:
            # Divide by p with remainder stored in finite control.
            grab=lambda j: x if j==0 else (i,'grab',j)
            for j in range(p):
                if j==0 and kind==DEC: end=(i,'success')
                elif j==0: end=(i,'restore',True)
                else: end=(i,'rem',j)
                put(grab(j),(-1,0,grab(j+1) if j+1<p else (i,'quot')),(0,0,end))
                if j:
                    put((i,'rem',j),(1,0,(i,'rem',j-1) if j>1 else (i,'restore',False)))
            put((i,'quot'),(0,1,x))
            if kind==DEC:
                put((i,'success'),(0,-1,(i,'return')),(0,0,start(yes)))
                put((i,'return'),(1,0,(i,'success')))
            for ok in ([False] if kind==DEC else [False,True]):
                put((i,'restore',ok),(0,-1,(i,'copy',ok,0)),(0,0,start(yes if ok else no)))
                for j in range(p):
                    put((i,'copy',ok,j),(1,0,(i,'copy',ok,j+1) if j+1<p else (i,'restore',ok)))
    # On halt both counters are cleared before entering the terminal tile.
    x=start(HALT)
    put(x,(-1,0,x),(0,0,('clear',)))
    put(('clear',),(0,-1,('clear',)),(0,0,TERMINAL))
    return V

def machine_step(V,v,x,y):
    edges=V[v]
    index=0
    if len(edges)==2:
        test=x if edges[0][0]==-1 else y
        index=int(test==0)
    dx,dy,dest=edges[index]
    assert min(x+dx,y+dy)>=0
    return dest,x+dx,y+dy,index

def machine_test(V):
    total=0
    for i,(op,r,_,_) in PROG.items():
        for k in (0,1,2):
            registers=[0]*8
            registers[r]=k
            for j in range(1):
                if j!=r: registers[j]=1
            number=lambda a: prod(p**t for p,t in zip(REG_PRIMES,a))
            pc2,rs=step(i,registers)
            state=('pc',i)
            x,y=number(registers),0
            for _ in range(10000000):
                state,x,y,_=machine_step(V,state,x,y)
                if state[0]=='pc':break
            assert (state,x,y)==(("pc",pc2),number(rs)*(CLOCK_PRIME if i in TICK else 1),0),(i,k,state,x,y,pc2,number(rs))
            total+=1
    return total


# Physical exponent steps and compass directions
JUMP=(-2,-1)
E=(1,0);N=(0,1)
STEP=(E,N,JUMP)
VEC={'E':E,'W':(-1,0),'N':N,'S':(0,-1)}
OPP={'N':'S','S':'N','W':'E','E':'W'}
IN={'W':(0,4),'E':(6,4),'S':(4,0),'N':(4,7)}
OUT={'W':(0,5),'E':(7,4),'S':(6,0),'N':(4,7)}
def plus(p,d):return (p[0]+d[0],p[1]+d[1])
def minus(p,q):return (p[0]-q[0],p[1]-q[1])
def scale(p,m):return (m*p[0],m*p[1])
def inside(x,L=8):return all(0<=a<L for a in x)
def emit(site,pos,d):
    assert d in STEP
    assert site.setdefault(pos,d)==d
def flood(target):
    # Returns one deterministic shortest-path tree toward target.
    q=deque([target])
    route={target:None}
    while q:
        p=q.popleft()
        for d in STEP:
            r=minus(p,d)
            if inside(r) and r not in route:
                route[r]=d
                q.append(r)
    assert len(route)==64
    return route

def path_to(start,finish):
    v=start;route=flood(finish);path=[v]
    while v!=finish:
        v=plus(v,route[v])
        path.append(v)
    return path

# West-going path across a north-going one, in a square of side 8.
LEFT=[(6,4),(7,4),(7,5),(7,6),(7,7),(5,6),(5,7),(3,6),(3,7),(1,6),(2,6),(0,5)]
UP=[(4,k) for k in range(8)]

def tiny(site,cell,ports):
    paths=[]
    if len(ports)==2 and len({o for _,o in ports})==2:
        assert set(ports)=={('E','W'),('S','N')}
        paths=[('E','W',LEFT),('S','N',UP)]
    else:
        for i,o in ports:
            paths.append((i,o,path_to(IN[i],OUT[o])))
    for i,o,path in paths:
        assert path[0]==IN[i] and path[-1]==OUT[o]
        assert all(inside(p) for p in path)
        ext=plus(scale(VEC[o],8),IN[OPP[o]])
        for a,b in zip(path,path[1:]+[ext]):
            emit(site,plus(scale(cell,8),a),minus(b,a))

def arm(side,twist):
    # Outer side to center, excluding center. A turn moves to the next
    # smaller radius and rotates the port by one quarter of the square.
    index='WSEN'.index(side)
    path=[]
    if side in ('N','E'): path.append(scale(VEC[side],4))
    for r in (3,2,1):
        side_dir=VEC['WSEN'[index]]
        corner=scale(side_dir,r)
        path.append(corner)
        if r>abs(twist) and abs(twist)>0:
            sign=1 if twist>0 else -1
            new=(index+sign)%4
            toward=VEC['WSEN'[new]]
            path.extend(plus(corner,scale(toward,j)) for j in range(1,r))
            path.extend(plus(scale(toward,r-1),scale(side_dir,j)) for j in range(r-1,0,-1))
            index=new
            twist-=sign
    assert twist==0
    return [plus(x,(3,3)) for x in path]

def number_cell(side,arrive):
    port=IN[side] if arrive else OUT[side]
    return plus(scale(arm(side,False)[0],8),port)

@lru_cache(None)
def tile(ports):
    site={}
    if ports==(('N','H'),):
        # Halt at global tile (0,0). Walk to (0,0), which lies on a 4-cycle.
        a=number_cell('N',True)
        q=deque([(0,0)])
        rev={(0,0):None}
        while q:
            p=q.popleft()
            for d in STEP:
                r=minus(p,d)
                if inside(r,64) and r not in rev:
                    rev[r]=d;q.append(r)
        cyc=[(0,0),(1,0),(2,0),(2,1),(0,0)]
        for u,v in zip(cyc,cyc[1:]):emit(site,u,minus(v,u))
        while a not in site:
            emit(site,a,rev[a]);a=plus(a,rev[a])
        return site
    twist=0
    if len(ports)==2 and len({o for _,o in ports})==2:
        for spin in (0,1,-1,2):
            if {'WSEN'[('WSEN'.index(i)+spin)%4] for i,o in ports}=={'E','S'}:
                twist=spin
                break
        else:raise ValueError(ports)
    cellports=defaultdict(list)
    for i,o in ports:
        assert i!=o
        cells=[plus(arm(i,twist)[0],VEC[i])]+arm(i,twist)+[(3,3)]+arm(o,twist)[::-1]+[plus(arm(o,twist)[0],VEC[o])]
        for l,m,r in zip(cells,cells[1:],cells[2:]):
            source=next(k for k,v in VEC.items() if v==minus(l,m))
            dest=next(k for k,v in VEC.items() if v==minus(r,m))
            if (source,dest) not in cellports[m]:
                cellports[m].append((source,dest))
    for cell,pairs in cellports.items():
        tiny(site,cell,tuple(pairs))
    return site

def check_tiles():
    for target in product(range(8),repeat=2):flood(target)
    from itertools import permutations
    cases=[((i,o),) for i,o in permutations(VEC,2)]
    cases+=[((a,c),(b,c)) for a,b,c in permutations(VEC,3)]
    cases+=[((i,OPP[i]),(j,OPP[j])) for i in 'EW' for j in 'NS']
    cases+=[(('N','H'),)]
    longest=0
    for case in cases:
        site=tile(case)
        for i,o in case:
            x=number_cell(i,True);seen=set()
            while inside(x,64) and not (o=='H' and x==(0,0)):
                assert x not in seen
                seen.add(x);x=plus(x,site[x])
            if o=='H':
                assert x==(0,0)
                for _ in range(4):x=plus(x,site[x])
                assert x==(0,0)
            else:assert x==plus(scale(VEC[o],64),number_cell(OPP[o],True))
            longest=max(longest,len(seen))
    return len(cases),longest


# A 4096 x 4096 torus of 64 x 64 tiles.
SIDE=4096
K=64*SIDE
MID=SIDE//2
P1=14155777
P2=5767169
def verify_addresses():
    from math import isqrt
    for p,h in [(P1,27),(P2,22)]:
        assert all(p%j for j in range(2,isqrt(p)+1))
        for a in (2,3):assert pow(a,h*K,p)==1
    assert pow(2,27*K//2,P1)==P1-1
    assert pow(3,27*K//2,P1)==P1-1
    assert pow(2,22*K//2,P2)==1 and pow(3,22*K//2,P2)==P2-1
    print('address periods',K,'verified')

def signature(x,y):
    # Fixed labels for tile coordinates. All are distinct for 0<=x,y<K.
    return tuple((pow(2,h*x,p)*pow(3,h*y,p))%p for p,h in [(P1,27),(P2,22)])

# Local, single-site guarded branches. A clockwise crossing of the
# exponent seam corresponds to a counter decrement only when legal.
def shortest(src,dst,avoid):
    todo=deque([src]);seen={src:None}
    while todo:
        v=todo.popleft()
        if v==dst:
            result=[]
            while v is not None:result.append(v);v=seen[v]
            return result[::-1]
        for d in STEP:
            w=plus(v,d)
            if inside(w,64) and w not in avoid and w not in seen:
                seen[w]=v;todo.append(w)
    raise AssertionError('no route')

@lru_cache(None)
def branch(axis):
    i,nonzero,zero=[('E','W','N'),('N','S','E')][axis]
    a=number_cell(i,True)
    b=number_cell(nonzero,False)
    c=number_cell(zero,False)
    tail=shortest(b,c,{a})
    front=shortest(a,b,set(tail[1:]))
    site={}
    path=front[:-1]+tail
    for p,q in zip(path,path[1:]):emit(site,p,minus(q,p))
    emit(site,c,minus(plus(scale(VEC[zero],64),number_cell(OPP[zero],True)),c))
    assert b[axis]==0
    assert plus(b,JUMP)==plus(scale(VEC[nonzero],64),number_cell(OPP[nonzero],True))
    assert len(set(path))==len(path)
    assert site[b]!=JUMP
    return site,b,len(front),len(tail)

class Layout:
    def __init__(self,V):
        self.V=V
        incoming={v:[] for v in V}
        self.edges=[]
        for v,exits in V.items():
            for i,(dx,dy,w) in enumerate(exits):
                self.edges.append((v,i))
                if w!=TERMINAL:incoming[w].append((v,i))
        self.center={};self.incol={};self.outcol={}
        self.bar={};self.guard={}
        pos=1
        for v in V:
            for j,e in enumerate(incoming[v]):
                self.incol[e]=pos
                self.bar[pos]=( ('S','E'), ) if j==0 else (('S','E'),('W','E'))
                pos+=1
            self.center[v]=pos
            self.bar[pos]=(('W','E'),)
            pos+=1
            self.outcol[v]=pos
            self.bar[pos]=(('W','N'),)
            pos+=1
        self.h=defaultdict(list);self.v=defaultdict(list);self.corners={}
        def trace(a,d,b):
            if d in 'EW':
                assert a[1]==b[1] and a[0]!=b[0]
                key=a[1];arr=self.h
            else:
                assert a[0]==b[0] and a[1]!=b[1]
                key=a[0];arr=self.v
            assert all(0<=value<SIDE for value in (*a,*b))
            start=a[0] if d in 'EW' else a[1]
            end=b[0] if d in 'EW' else b[1]
            sign=1 if d in 'EN' else -1
            length=((end-start)*sign)%SIDE
            if length>1 and (start,sign,length,d) not in arr[key]:
                arr[key].append((start,sign,length,d))
            return length
        self.lengths={}
        top=MID;bot=MID
        for v,exits in V.items():
            a=self.outcol[v];top+=1
            xbranch=len(exits)==2 and exits[0][0]==-1
            ybranch=len(exits)==2 and not xbranch
            first=top
            if xbranch:
                self.guard[0,first]=0
            elif ybranch:self.guard[pos,0]=1
            if len(exits)==2:top+=1
            for i,(dx,dy,w) in enumerate(exits):
                bot-=1;e=(v,i)
                L=[((a,MID),'N'),((a,first),'W' if xbranch else 'E')]
                if xbranch:
                    L.append(((0,first),'W' if i==0 else 'N'))
                    if i==1:L.append(((0,top),'E'))
                    u=pos+i
                    L.append(((u,first+i),'S'))
                elif ybranch:
                    L.extend([((pos,first),'S'),((pos,0),'S' if i==0 else 'E')])
                    if i==0:L.extend([((pos,top),'E'),((pos+2,top),'S')]);u=pos+2
                    else:L.append(((pos+1,0),'N'));u=pos+1
                else:
                    u=pos
                    L.append(((u,first),'N' if dy>0 else 'S'))
                L.append(((u,bot),'E' if dx>0 else 'W'))
                if w==TERMINAL:
                    assert (dx,dy)==(0,0)
                    L.extend([((0,bot),'S'),((0,0),'H')])
                else:
                    b=self.incol[e]
                    L.extend([((b,bot),'N'),((b,MID),'E')])
                delta=[0,0];length=0
                for r,((h,d),(k,dd)) in enumerate(zip(L,L[1:])):
                    m=trace(h,d,k)
                    for j in range(2):delta[j]+=m*VEC[d][j]
                    length+=m
                    if r+1<len(L)-1 and k not in self.guard:
                        assert self.corners.setdefault(k,(OPP[d],dd))==(OPP[d],dd)
                assert tuple(delta)==plus(minus(L[-1][0],L[0][0]),scale((dx,dy),SIDE))
                self.lengths[e]=length
            pos+=3 if ybranch else 2 if xbranch else 1
        assert pos<=SIDE
        self.width=pos
        self.top=top;self.bot=bot
        # Check that the interiors on a shared line are disjoint.
        for axis in (self.h,self.v):
            for segments in axis.values():
                if len(segments)>1:
                    seen=set()
                    for start,sign,length,d in segments:
                        line={(start+sign*i)%SIDE for i in range(1,length)}
                        assert seen.isdisjoint(line)
                        seen.update(line)
    @staticmethod
    def select(segments,coord):
        for first,sign,length,d in segments:
            if 0<((coord-first)*sign)%SIDE<length:return d
        return None
    def routes(self,cell,zero):
        x,y=cell
        if cell==(0,0):return (('N','H'),)
        if y==MID and x in self.bar:return self.bar[x]
        if cell in self.guard:
            axis=self.guard[cell]
            return ((('E','N' if zero[0] else 'W'),) if axis==0
                   else (('N','E' if zero[1] else 'S'),))
        if cell in self.corners:return (self.corners[cell],)
        h=self.select(self.h.get(y,()),x)
        v=self.select(self.v.get(x,()),y)
        return tuple((OPP[d],d) for d in [h,v] if d)
    def action(self,x,y,zero):
        cell=(x//64,y//64)
        spot=(x%64,y%64)
        if cell in self.guard:
            a=self.guard[cell]
            site,b,_,_=branch(a)
            if spot==b and not zero[a]:return JUMP
            return site.get(spot,E)
        ports=self.routes(cell,zero)
        return tile(ports).get(spot,E) if ports else E
    def address_start(self,v,X,Y):
        return plus((self.center[v]*64,64*MID+28),scale((X,Y),K))
    def initial(self,i,j):
        # The actual integer is 2**x * 3**y. i,j are Korec's first two inputs.
        return self.address_start(('pc',1),3**i*5**j,0)



def verify_all(layout):
    # Exhaust every edge between program points. Use checked local tiles
    # as the unit of execution. Verify both guards and nonnegative coordinates.
    pairs=0;crossings=0;longest=0
    tile_types=set()
    for v,i in layout.edges:
        edges=layout.V[v]
        high=[0,0]
        if len(edges)==2 and i==0: high[0 if edges[0][0]<0 else 1]=1
        w,X,Y,selected=machine_step(layout.V,v,*high)
        assert selected==i
        cell=(layout.center[v],MID)
        lifted=plus(cell,scale(high,SIDE))
        target=(0,0) if w==TERMINAL else plus((layout.center[w],MID),scale((X,Y),SIDE))
        source='W'
        guard_count=0
        for length in range(1,8*SIDE+1):
            cell=tuple(z%SIDE for z in lifted)
            routes=layout.routes(cell,(lifted[0]<SIDE,lifted[1]<SIDE))
            if cell not in layout.guard:tile_types.add(routes)
            else:
                axis=layout.guard[cell]
                assert cell[axis]==0 and len(edges)==2 and edges[0][axis]==-1
                assert lifted[axis]//SIDE==high[axis]
                guard_count+=1
            assert dict(routes).get(source) is not None,(v,i,w,source,cell,routes)
            dest=dict(routes)[source]
            if len(routes)==2 and len({o for _,o in routes})>1: crossings+=1
            old=lifted
            lifted=plus(lifted,VEC[dest])
            if (lifted[0]//SIDE<old[0]//SIDE or lifted[1]//SIDE<old[1]//SIDE):
                assert cell in layout.guard and i==0
            assert min(lifted)>=0
            source=OPP[dest]
            pairs+=1
            if lifted==target:
                assert source==('N' if w==TERMINAL else 'W')
                break
        else: raise AssertionError((v,i,w,lifted,target))
        assert guard_count==int(len(edges)==2)
        longest=max(length,longest)
    for ports in tile_types: assert tile(ports)
    print('nodes, edges, width',len(layout.V),len(layout.edges),layout.width)
    print('tile visits, crossing visits, longest edge',pairs,crossings,longest)
    print('types used before terminal',len(tile_types))

def F(n,layout,table):
    """Actual total integer map, given a finite signature -> (i,j) table.
    Use symbolic verification instead of constructing all 2**36 rows.
    A sparse subset of rows only evaluates F correctly where it is complete.
    """
    assert n>=1
    r=table.get((pow(n,27,P1),pow(n,22,P2)))
    if r is None:return 2*n
    d=layout.action(*r,(n%2!=0,n%3!=0))
    if d==N:return 3*n
    if d==JUMP and n%12==0:return n//12
    return 2*n

MODULUS=12*P1*P2

class FixedSelector:
    """Slow, constant-size enumeration defining the map for arbitrary n.
    The proof needs only finite equality tests against known public labels.
    No such enumeration is used in the certificate checks."""
    def get(self,key):
        if not all(key):return None
        a,b=1,1
        two1,two2=pow(2,27,P1),pow(2,22,P2)
        three1,three2=pow(3,27,P1),pow(3,22,P2)
        for i in range(K):
            c,d=a,b
            for j in range(K):
                if (c,d)==key:return i,j
                c,d=c*three1%P1,d*three2%P2
            a,b=a*two1%P1,b*two2%P2
        return None

def test_arithmetic(layout):
    # Literal nearby integer steps including the terminal cycle.
    # Each tested state comes with its correct known exponent label.
    count=0
    for init in [(0,0),number_cell('N',True),layout.initial(0,0)]:
        x,y=init
        n=2**x*3**y
        for _ in range(20):
            key=signature(x,y)
            assert (pow(n,27,P1),pow(n,22,P2))==key
            m=F(n,layout,{key:(x%K,y%K)})
            u,v=layout.action(x%K,y%K,(x==0,y==0))
            x+=u;y+=v
            assert min(x,y)>=0
            assert m==2**x*3**y
            n=m;count+=1
    return count

def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    check_clock()
    verify_addresses()
    print('period',MODULUS,'branch path lengths',[branch(i)[2:] for i in (0,1)])
    print('tile cases, longest local walk',check_tiles())
    V=counter_program()
    print('prime-register examples',machine_test(V))
    layout=Layout(V)
    for i,j in product(range(4),repeat=2):
        assert tuple(a//K for a in layout.initial(i,j))==(3**i*5**j,0)
    print('literal integer steps',test_arithmetic(layout))
    verify_all(layout)
if __name__=='__main__':main()
