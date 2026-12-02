"""Finite signed control and independent positive scalar checks at sample deadlines."""
from fractions import Fraction


def step(n):
    odd = n & 1
    return (3*n+1)//2 if odd else n//2


def endpoint(n, t):
    grade = 0
    for _ in range(t):
        grade += n & 1
        n = step(n)
    return n, grade


def signed_controls():
    count = survived = span = 0
    for r in range(6):
        for d in range(3**r+1, 2**(r+3)):
            state = -d
            clock = evens = 0
            while state != -1 and evens <= r+3:
                evens += (state % 2 == 0)
                state = step(state)
                clock += 1
                assert clock <= 21
            count += 1
            span = max(span,clock)
            if state == -1 and evens <= r+3:
                survived += 1
                assert 1 <= evens-r <= 3
    assert (count,survived,span)==(134,24,21)
    return count,survived,span


def virtual_suffix():
    out=[]
    for s in (1,2,3):
        n = -1 - Fraction(5,3**s)
        grade = 0
        for _ in range(4):
            odd = n.numerator & 1
            assert n.denominator % 2
            n = ((3*n+1) if odd else n)/2
            grade += odd
        out.append((n, grade))
    assert [q for n,q in out] == [1,2,0]
    return out


def positive_crossings(k,h):
    x = 2**k-1
    t = k+h
    terminal,q = endpoint(x,t)
    assert terminal % 2 and t-q==3
    tests=0
    # Complete first-crossing candidate list from PR227 Thms 1–2.
    for r in range(q):
        upper = 3**r * x
        for shift in range(2,min(t,upper.bit_length()-1)+1):
            y, gap=divmod(upper,1<<shift)
            if y%2!=1 or not 0<3*gap<1<<shift or (r and not y%3):
                continue
            tests+=1
            assert endpoint(y,t-shift)!=(terminal,q-r)
    return tests


if __name__=='__main__':
    print('signed pairs, survivors, latest decision',signed_controls())
    print('four-step rational states and grades',virtual_suffix())
    total=0
    for k in (27,35,43,75,139):
        g=3**k+5
        h=(g & -g).bit_length()-2
        assert pow(3,k,2**(h+1))==(-5)%(2**(h+1))
        total+=positive_crossings(k,h)
    print('positive deadlines',5,'candidate scalar arms rejected',total)
