"""Replay native thresholds and ordinary CRT lifts on the 23 ternary branch."""
from fractions import Fraction as F

def shortcut(z):
    z = F(z)
    assert z.denominator % 2
    return (3*z+1)/2 if z.numerator % 2 else z/2

def advance(z, steps):
    for _ in range(steps):
        z = shortcut(z)
    return z

def trace(z, target):
    steps = odd = 0
    while z != target:
        assert steps < 500
        odd += F(z).numerator % 2
        z = shortcut(z)
        steps += 1
    return steps,odd

def core(z):
    z = int(z)
    assert z>0
    for p in (2,3):
        while z%p==0:
            z//=p
    return z

small_good = {0:(1,7,4),1:(0,4,3),2:(-1,4,2),3:(-1,6,2),
              5:(-1,14,5),6:(-1,14,4),12:(-1,117,63)}
negative17 = {4:(2,1),7:(21,10),8:(21,9),9:(21,8),
              10:(59,31),11:(59,30)}
negative5 = {13:(37,13),14:(37,12)}
signed_payment = 73649*3**37 - 1

def verify_signs():
    for j,(end,steps,odd) in small_good.items():
        assert trace(-F(23,81)*3**j,end)==(steps,odd)
    for j,expected in negative17.items():
        assert trace(-F(23,81)*3**j,-17)==expected
    for j,expected in negative5.items():
        assert trace(-F(23,81)*3**j,-5)==expected
    assert trace(-signed_payment,-17)==(310,151)
    assert advance(-17,11)==-17

def verify_lift(h,depth,t):
    mod = 3**depth
    W = 2**h * ((24*pow(2,-h,mod))%mod + t*mod)
    w = W-1
    assert w%mod==23 and W%2**h==0
    U=(256*W-69)//243
    assert 243*U==256*W-69
    for j,(steps,_) in negative5.items():
        assert advance(3**j*U,steps)==advance(6*w+1,30)
    assert core(3**13*U)==core(U)
    for j,(signed,steps,odd) in small_good.items():
        if h+8 < steps:
            continue
        z=advance(3**j*U,steps)
        expected=F(2)**(8-steps)*F(3)**(j-5+odd)*W+signed
        assert z==expected and z.denominator==1 and z>0
        assert core(z-signed)==core(W)<w
    if h>=51:
        y=48*W-17
        assert core(y-1)<w
        for j in (10,11):
            assert advance(y,55)==advance(3**j*U,59)
    if h>=288 and depth>=15:
        y=2**22*3**36*W-signed_payment
        assert core(y-1)<w
        for j in (7,8,9):
            assert advance(y,310)==advance(3**j*U,296)
    assert advance(3**4*U,2)==64*W-17

if __name__=='__main__':
    verify_signs()
    for h,depth in ((29,5),(51,5),(109,5),(288,15)):
        for t in (1,2,3,7):
            verify_lift(h,depth,t)
    print('signed traces and 16 positive CRT trajectories checked')
