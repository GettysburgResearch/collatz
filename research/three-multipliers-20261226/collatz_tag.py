#!/usr/bin/env python3
"""An independent family of fixed two-branch tag maps.
Python 3.10+, standard library. Queue order is LSB first.
Run without options for checks. Use --write to save a packed C.
The large time/space cost of a universal simulation is genuine.
"""
from __future__ import annotations
import argparse, hashlib, itertools, random
from pathlib import Path

# I. Korec, Theoretical Computer Science 168 (1996) 267–301, Table 4.
# INC, DEC (guarded, truncated) and TST. Each record is (mode, register,
# next if positive, next if zero). INC ignores the test.
DEC, INC, TST = 0, 1, 2
HALT = 33
PROG = {
    1: (DEC,1,3,6),     3: (INC,7,1,1),    4: (DEC,5,6,7),
    6: (INC,6,4,4),     7: (DEC,6,9,4),    9: (INC,5,10,10),
    10:(DEC,7,12,13),   12:(INC,1,7,7),    13:(TST,6,14,1),
    14:(DEC,4,1,16),    16:(DEC,5,18,23),  18:(DEC,5,20,27),
    20:(DEC,5,22,30),   22:(INC,4,16,16),  23:(DEC,2,32,25),
    25:(DEC,0,1,32),    27:(DEC,3,32,29),  29:(INC,0,1,1),
    30:(INC,2,31,31),   31:(INC,3,32,32),  32:(DEC,4,1,HALT),
}
# "G" is padding. None means kill. Physical phase advances by the fixed
# weight of the token, independently of the incoming phase q.
def program():
    weights, action = {}, {}
    def add(name,weight,phases,fn):
        assert name not in weights
        weights[name] = weight % 8
        for q in phases:
            action[name,q] = fn(q)
    allq = range(8)
    flags = (0,1,2,4,5,6)
    for i,(op,r,p,z) in PROG.items():
        add(f'H{i}',r,[0],lambda q:[f'I{i}'])
        add(f'I{i}',op-r,[r],lambda q:[f'J{i}'])
        def jump(q):
            dest = z if q>=4 else p
            if dest == HALT: return None
            return ([f'K{q}'] if q else []) + [f'H{dest}']
        add(f'J{i}',0,[op,op+4],jump)
    for q in flags[1:]:
        add(f'K{q}',-q,[q],lambda q:[])
    # Data tokens, then a separator per register (including the last one).
    add('R',0,allq,lambda q:['S' if q==0 else 'B'])
    add('L',-1,allq,lambda q:['M'])
    add('M',0,flags,lambda q:['N'])
    add('N',0,flags,lambda q:['L'])
    add('B',0,flags,lambda q:['A'])
    def active(q):
        if q%4 == INC: return ['U','U']
        if q%4 == DEC and q>=4: return []
        return ['A']
    add('S',4,flags,active)
    add('A',0,flags,lambda q:['R'])
    add('U',4,[1,5],lambda q:['R'])
    add('Y',0,allq,lambda q:['Y'])
    return weights, action

WEIGHT, ROW = program()

def symbols(registers,pc=1):
    assert len(registers)==8 and all(isinstance(k,int) and k>=0 for k in registers)
    return [f'H{pc}'] + [x for k in registers for x in ['R']*(1<<k)+['L']]

def sweep(word,q=0):
    out=[]
    for a in word:
        y = ROW[a,q]
        if y is None: return None,None
        out.extend(y)
        q = (q+WEIGHT[a])%8
    return out,q

def one_instruction(word):
    q=0
    for _ in range(3):
        word,q=sweep(word,q)
        if word is None: return None
    if q:
        assert word.pop(0)==f'K{q}'
    return word

def step(pc,registers):
    mode,r,p,z=PROG[pc]
    v=list(registers)
    dest = z if v[r]==0 else p
    v[r] = max(v[r]+(1 if mode==INC else -1 if mode==DEC else 0),0)
    return dest,v

def assign(D):
    """First-fit prefix assignment. Column (1 - (D//8)*q - p) mod D."""
    assert D%16 == 0
    b=D//8
    phase={q:(1-b*q)%D for q in range(8)}
    used=set(phase.values()) # G
    phases={a:tuple(q for x,q in ROW if a==x) for a in WEIGHT}
    total={a:b*(w or 8) for a,w in WEIGHT.items()}
    prefix={}
    for a in sorted(WEIGHT,key=lambda a:(-len(phases[a]),total[a],a)):
        for p in range(2,total[a],2):
            tracks={(phase[q]-p)%D for q in phases[a]}
            if not (used&tracks):
                prefix[a]=p
                used.update(tracks)
                break
        else:
            raise ValueError(f'D={D}: no space for {a}')
    return phase,total,prefix

def short_codes(D):
    phase,d,p=assign(D)
    codes={a:bytes(p[a])+b'\1'+bytes(d[a]-p[a]) for a in WEIGHT}
    return phase,d,p,codes

def make_tracks(D,s):
    phase,d,p,codes=short_codes(D)
    tracks={phase[q]:bytes([1])*s for q in range(8)}
    for (a,q),out in ROW.items():
        z=phase[q]
        j=(z-p[a])%D
        lead=int(z<p[a])
        tail=int(p[a]<=z<d[a])
        assert j%2==1 and j not in tracks
        if out is None:
            # One zero changes the phase parity.
            assert lead+tail==1
            track=bytes([1])*s
        else:
            core=b''.join(codes[x] for x in (out or ['Y']))
            slack = s+lead+tail-len(core)
            assert slack>=0,(a,q,slack)
            filler=bytes([1])*slack
            whole = (filler+core) if tail else (core+filler)
            if lead: assert whole[0]==0
            if tail: assert whole[-1]==0
            track=whole[lead:len(whole)-tail]
        assert len(track)==s
        tracks[j]=track
    return tracks

def build(D,s):
    """Return the LSB-first binary word P as one byte per bit and C as int."""
    assert s>=D
    P = bytearray(D*s)
    for j,track in make_tracks(D,s).items():
        P[j::D] = track
    packed=bytes(sum(P[t+i]<<i for i in range(8)) for t in range(0,len(P),8))
    val=int.from_bytes(packed,'little')
    C=(1<<len(P))-1+val
    assert C.bit_length()==D*s+1
    return bytes(P),C

def encode(bits):
    return int('1'+''.join('1' if x else '0' for x in reversed(bits)),2)

def F(n,D,C):
    q=n>>D
    if not q: return 0
    return q+((C if n&1 else 1)<<(q.bit_length()-1))

def seed(registers, D, P, pc=1):
    """Direct enormous launch. Cost grows exponentially in register contents."""
    _,_,_,codes=short_codes(D)
    code=b''.join(codes[a] for a in symbols(registers,pc))
    return encode(b''.join(P if x else b'\0' for x in code)[1:])

def test_program():
    count=0
    for pc in PROG:
        for rs in itertools.product(range(3),repeat=8):
            dest,vs=step(pc,rs)
            expect=None if dest==HALT else symbols(vs,dest)
            assert one_instruction(symbols(rs,pc))==expect
            count+=1
    return count

def test_columns(D,s,P,C):
    phase,d,p,codes=short_codes(D)
    assert all(not x for x in P[::2])
    assert C-(1<<len(P))+1==int(''.join('1' if x else '0' for x in reversed(P)),2)
    assert F(0,D,C)==F((1<<D)-1,D,C)==0
    assert all(P[z::D]==bytes([1])*s for z in phase.values())
    for (a,q),out in ROW.items():
        block=bytes(p[a])+P+bytes(d[a]-p[a])
        z=phase[q]
        actual=block[z::D]
        assert (z-len(block))%D==phase[(q+WEIGHT[a])%8]
        if out is None:
            assert actual.count(0)==1 and actual.count(1)==s
        else:
            core=b''.join(codes[x] for x in (out or ['Y']))
            assert actual.strip(b'\1')==core
        assert not any(block[::2])
    return len(ROW)

def test_integer():
    rng=random.Random(184)
    total=0
    for D in range(1,9):
        for length in range(1,12):
            P=bytes(rng.randrange(2) for _ in range(length))
            C=encode(P)-1
            for m in range(17):
                w=bytes(rng.randrange(2) for _ in range(m))
                n=encode(w)
                expected=0 if m<D else encode(w[D:]+(P if w[0] else b'\0'))
                assert F(n,D,C)==expected
                total+=1
    return total

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--D',type=int,default=2048)
    parser.add_argument('--s',type=int)
    parser.add_argument('--write',type=Path,help='write C as minimal unsigned little-endian bytes')
    args=parser.parse_args()
    D=args.D
    s=args.s or 2*D
    if not __debug__: raise RuntimeError('Checks require Python without -O')
    P,C=build(D,s)
    raw=C.to_bytes((C.bit_length()+7)//8,'little')
    print('D',D,'s',s,'C bits',C.bit_length(),'P ones',sum(P))
    print('SHA256 of little-endian C',hashlib.sha256(raw).hexdigest())
    print('permitted token/phase cases',test_columns(D,s,P,C))
    print('register cases',test_program(),'short queue cases',test_integer())
    if args.write:
        with args.write.open('xb') as out: out.write(raw)
if __name__=='__main__':
    main()
