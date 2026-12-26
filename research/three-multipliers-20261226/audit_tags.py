"""Replay the packed constants and physical sampling with no call to build().
Uses standard Python, reads C*.bin from this folder. Run with assertions on.
The actual appended queue is compressed as a list of 0 and P productions.
"""
from pathlib import Path
from collatz_tag import short_codes, ROW, WEIGHT

def audit(D,s):
    raw=Path(__file__).with_name(f'C{D}.bin').read_bytes()
    C=int.from_bytes(raw,'little')
    assert C.bit_length()==s*D+1
    val=C+1-(1<<(D*s))
    assert 0<val<1<<(D*s)
    octets=val.to_bytes(D*s//8,'little')
    expand=[bytes((i>>j)&1 for j in range(8)) for i in range(256)]
    P=b''.join(expand[i] for i in octets)
    assert not any(P[::2])
    z,d,p,codes=short_codes(D)
    # Give each admitted case its own physical sampling, including both
    # fringes around P. Check the complete production, without stripping.
    for (a,q),row in ROW.items():
        physical=bytes(p[a])+P+bytes(d[a]-p[a])
        sampled=physical[z[q]::D]
        assert not any(physical[::2])
        if row is None:
            assert (a,q)==('J32',4)
            assert sampled in (bytes([1])*s+b'\x00',b'\x00'+bytes([1])*s)
        else:
            want=b''.join(codes[k] for k in row or ['Y'])
            filler=b'\x01'*(len(sampled)-len(want))
            assert len(filler)>=1
            assert sampled==(filler+want if p[a]<=z[q]<d[a] else want+filler)
        assert (z[q]-len(physical))%D==z[(q+WEIGHT[a])%8]
    for q in z:
        assert P[z[q]::D]==b'\x01'*s
    # Test each adjacent pair of admitted block types when its phases
    # fit. A single sampling schedule crosses the seam, never reset there.
    # Fetch only the window around the seam to keep this test small.
    def at(a,k):
        if a=='G':return P[k]
        return P[k-p[a]] if p[a]<=k<p[a]+D*s else 0
    lengths={a:D*s+d[a] for a in d};lengths['G']=D*s
    rows=list(ROW)+[('G',q) for q in range(8)]
    edges=0
    for a,q in rows:
        after=(q+WEIGHT.get(a,0))%8
        for b,phase in rows:
            if phase!=after:continue
            i=z[q]+((lengths[a]-1-z[q])//D)*D
            j=i+D-lengths[a]
            assert i<lengths[a] and j==z[phase]
            assert i%2==j%2==1
            # If a literal zero is interposed, the new offset is even.
            assert j>=1 and at(b,j-1)==0
            edges+=1
    print(f'D={D}, {len(rows)} column cases and {edges} adjacent phase pairs verified')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    audit(384,674)
    audit(2048,4096)
