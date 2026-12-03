"""Compile a positive neighbor certificate on a prescribed exact delayed slice."""
from collections import deque


def add_bit(arms, bit):
    next_arms = []
    for grade, intercept in arms:
        value = (3**grade)*bit + intercept
        odd = value & 1
        value = (3*value+1)//2 if odd else value//2
        next_arms.append((grade+odd, value))
    return next_arms


def select_block(arms, limit, condition):
    queue=deque([(arms,0,0)])
    while queue:
        current, word, length=queue.popleft()
        if length and condition(current):
            return current,word,length
        if length<limit:
            for bit in (0,1):
                queue.append((add_bit(current,bit),word+(bit<<length),length+1))
    raise ArithmeticError('promised steering block missing')


def compile_odd_seed(gap):
    """Choose odd m for (m,3^gap*m−1), retaining native counts on the tail."""
    arms = add_bit([(0,0),(gap,-1)],1)
    residue,length=1,1
    while arms[0][0]!=arms[1][0]:
        gap = arms[1][0]-arms[0][0]
        difference = 3**gap-1
        bound=(difference & -difference).bit_length()
        arms,word,used=select_block(arms,bound,
                           lambda a:a[1][0]-a[0][0]==gap-1)
        residue+=word<<length
        length+=used
    while arms[0][1]!=arms[1][1]:
        magnitude=abs(arms[0][1]-arms[1][1])
        arms,word,used=select_block(arms,3,lambda a:
                a[1][0]==a[0][0] and abs(a[0][1]-a[1][1])<magnitude)
        residue+=word<<length
        length+=used
    return residue,length


def exponent_class(h, u=1):
    if h<5 or u<=0 or u%8 not in (1,3):
        raise ValueError('h>=5 and positive u congruent to 1 or 3 mod 8 required')
    residue,length=compile_odd_seed(h-3)
    precision=h+length
    modulus=1<<precision
    target=((1<<h)*residue-5)*pow(u,-1,modulus)%modulus
    k=0 if target%8==1 else 1
    for i in range(3,precision):
        if pow(3,k,1<<(i+1))!=target%(1<<(i+1)):
            k+=1<<(i-2)
    assert pow(3,k,modulus)==target
    period=1<<(precision-2)
    return k,period,residue,length


def endpoint(start,clocks):
    grade=0
    for _ in range(clocks):
        odd=start&1
        grade+=odd
        start=(3*start+1)//2 if odd else start//2
    return start,grade


def main():
    small=lifted=0
    for h in range(5,101):
        for u in (1,3,17):
            k,P,m,L=exponent_class(h,u)
            for shift in (0,1,11):
                test_m=m+(shift<<L)
                dest,q=endpoint(3**(h-3)*test_m-1,L)
                lower,p=endpoint(test_m,L)
                assert p-q==h-3 and lower==dest
                test_k=k+shift*P
                assert (pow(3,test_k,1<<(h+L))*u+5)%(1<<(h+L))==m<<h
                lifted+=1
            while k<21:
                k+=P
            if k<=1400:
                x=(1<<k)*u-1
                assert endpoint(x,k+h+L)==endpoint(x-1,k+h+L)
                small+=1
        if h in (5,6,10,24,50,100):
            k,P,m,L=exponent_class(h)
            print('h, extra steer bits, exponent residue, period bits',h,L,k,P.bit_length()-1)
    print('progression and post-crest checks',lifted,'full positive replays',small)


if __name__=='__main__':
    main()
