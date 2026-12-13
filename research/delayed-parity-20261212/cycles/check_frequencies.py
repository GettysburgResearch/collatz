"""Integer-only checks for the word count and signed-difference energy."""
from itertools import product, combinations_with_replacement
from math import comb
from fractions import Fraction

def cube_polynomial():
    p = [0]*73
    for i in range(10):
        p[8*i] += comb(9,i)
    for n,c,k in ((8,1,0),(4,12,2),(2,8,3),(0,6,4)):
        for j in range(n+1):
            p[9*(j+k)] -= c*comb(n,j)
    coeffs=[sum(v*comb(72-i,n) for i,v in enumerate(p))
            for n in range(73)]
    assert min(coeffs[:65])==9 and coeffs[65:]==[0]*8
    print("cube polynomial", len(coeffs[:65]), "positive coefficients")

def calendar():
    # f(n) = floor(n log_2 3), positive integers n.
    f = lambda n: (3**n).bit_length()-1
    # U = 29 gamma - 45, V = 20 - 12 gamma
    # 0 < U < V < 1, r = 12 gamma - 19, U+r < 1.
    assert f(29)==45 and f(12)==19 and f(41)==64
    # For U <= u < V, sums floor(u+j gamma).
    # For V <= u < 1, use the left-hand limit at 1.
    def upper_v(j):
        if j==12:
            return 19
        return 19-f(12-j)
    first=[f(29+j)-45 for j in range(13)]
    assert all(first[j]==upper_v(j) for j in range(13))
    def lower_v(j):
        return 20+f(j-12) if j>=12 else 19-f(12-j)
    second=[lower_v(j) for j in range(42)]
    assert all(second[j]==(0 if j==0 else 1+f(j)) for j in range(42))
    assert first[-1]==19 and second[-1]==65
    return tuple([v-u for u,v in zip(bank,bank[1:])] for bank in (first,second))

def transfers():
    # Four binary letters x,y,x',y' representing one squared difference weight.
    choices=[z for z in product(range(2),repeat=4) if z[0]-z[1]==z[2]-z[3]]
    assert len(choices)==6
    states=list(combinations_with_replacement(range(6),4))
    index={s:i for i,s in enumerate(states)}
    def mask(s):
        return sum(1<<(4*i+j) for i,c in enumerate(s)
                   for j,b in enumerate(choices[c]) if b)
    prev=[(mask(s),index[tuple(sorted(s))],
           sum(choices[c][0]-choices[c][1] for c in s)%3)
          for s in product(range(6),repeat=4)]
    out=[]
    for s in states:
        right=mask(s)
        hist={}
        for left,idx,residue in prev:
            up=(right&~left).bit_count()
            down=(left&~right).bit_count()
            key=(idx,residue,up,not down)
            hist[key]=hist.get(key,0)+1
        out.append(hist)
    return out

def matrices(prepared,a,b):
    # max over the residue at the previous letter, for each right neighbor.
    rows=[[],[],[]]
    for wind in [1,2]:
        for hist in prepared:
            for_residue=[{} for _ in range(3)]
            for (idx,r,up,legal),count in hist.items():
                if wind==1 and not legal:
                    continue
                w=count*(b**16 if wind==1 else a**up*b**(16-up))
                row=for_residue[r]
                row[idx]=row.get(idx,0)+w
            rows[wind].append([list(row.items()) for row in for_residue])
    return rows

def energy_step(w,rows):
    return [max(sum(w[i]*m for i,m in pairs) for pairs in row) for row in rows]

def action(v,word,word_tilt,energy):
    (l,h),w=v
    a,b=word_tilt
    for wind in word:
        l,h=(b*l,b*(l+h)) if wind==1 else (b*(l+h),a*l+b*h)
        w=energy_step(w,energy[wind])
    return (l,h),w

def certify(prepared,words,word_tilt,energy_tilt,rate):
    mats=matrices(prepared,*energy_tilt)
    start=([1,1],[1]*len(prepared))
    v=action(start,words[-1],word_tilt,mats)
    assert all(x>0 for z in v for x in z)
    for word in words:
        u=action(v,word,word_tilt,mats)
        m,e=[max(Fraction(y,x) for x,y in zip(a,b)) for a,b in zip(v,u)]
        n=len(word)
        m/=word_tilt[1]**n
        e/=energy_tilt[1]**(16*n)
        # m^7 e <= 3^(20*rate*n). All comparisons are exact.
        value=m**7*e
        upper=-(-value.numerator//value.denominator)
        assert upper**rate.denominator <= (
            3**(20*n*rate.numerator))
        print("certified",word_tilt,energy_tilt,"length",n,"rate",rate)

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    cube_polynomial()
    words=calendar()
    prepared=transfers()
    assert len(prepared)==126
    certify(prepared,words,(0,1),(0,1),Fraction(8,25))
    certify(prepared,words,(1,40),(1,10),Fraction(3231,10000))
    certify(prepared,words,(7,1),(3,1),Fraction(5913,10000))
    # Coefficients of the transition cost
    assert (40**7*10**16)**10 < 3**(20*29)
    assert (7**7*3**16)**100 > 3**(20*141)
    assert Fraction(3231,10000)+Fraction(29,10*300)<Fraction(1,3)
    assert Fraction(5913,10000)-Fraction(141,100)*Fraction(183,1000)<Fraction(1,3)
    print("both frequency margins certified")
