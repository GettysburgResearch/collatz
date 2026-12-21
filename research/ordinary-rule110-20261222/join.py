"""Check local compression, merging, and terminal decoding in JOIN.md."""
from cells import run, rule
from itertools import product


def verify():
    assert __debug__
    for r,y in zip((0,1,3,4),(236,236,238,242)):
        assert run(246+r,8)==(y,5)
    for r,y in zip((0,-3,-9),(2,1,1)):
        assert run(26+r,11)==(y,4), (r,run(26+r,11))
    for bit in (0,1):
        assert run(13-bit,4)==(8,2)
        assert run(3-bit,4)==(2,2)
        assert run(18-bit,4)==(11-bit,2)
    for q in range(100):
        n=32+5*pow(3,-q,16)%16
        d=n*3**q
        j=(d-5)//16
        assert d==5+16*j and j>=1
        # To stay on positive inputs use a common 16*H shift.
        H=2*j+8
        tags=[8,2-18*j,11+9*j,10+9*j]
        assert len(set(tags))==4
        for a,b,c in product(range(2),repeat=3):
            m=b+c
            state=13+(0,-2*d,d)[m]-a+16*H
            tag=m if m<2 else 2+a
            assert run(state,4)==(tags[tag]+9*H,2)
            assert rule(a,b,c)==(0,1,1,0)[tag]
    print("Four-to-three, branch erasure, four labels and final truth table passed")


if __name__=='__main__':
    verify()
