"""Integer controls for TRANSLATE.md, using the old uncorrected path generator."""

from fractions import Fraction
from itertools import combinations_with_replacement
from math import gcd

from test_span import START, PREFIX, SUFFIX, BLOCKS, LEFT, RIGHT, construct


def test_cycle(P, B, pattern):
    F = [3 - ((2-i)*B // P) for i in range(P+1)]
    b = [F[i+1] - F[i] for i in range(P)]
    w = "".join(map(str,b))
    middle = w[len(LEFT):-len(RIGHT)]
    path = [START] + PREFIX
    T = [0]*(P+1)
    T[0],T[P],T[P-5],T[P-4] = 2,1,-2,-1
    while middle:
        j = middle.find("22",1)
        z = middle if j < 0 else middle[:j]
        choice = BLOCKS[z][pattern % len(BLOCKS[z])]
        if (0,2,-9) in choice:
            i = len(path)-1
            T[i+3:i+6] = [-2,-1,-1]
        path.extend(choice)
        middle = middle[len(z):]
    path.extend(SUFFIX)
    c = [2**path[i][0]+(T[i+1] << b[i])-3*T[i] for i in range(P)]
    C = 0
    for i,a in enumerate(c):
        C = 3*C+(a << F[i])
        u = 1000*((2-i)*B % P)
        assert ((a == 2 and 10*P <= u) or
                (a == 4 and (u <= 590*P or 823*P <= u <= 831*P)) or
                (a == -2 and 924*P <= u) or
                (a == 1 and 849*P <= u <= 883*P) or
                (a == -3 and 679*P <= u <= 707*P) or
                (a == 3 and 754*P <= u <= 765*P))
    start = Fraction(C,2**B-3**P)
    n,q = construct(P,B,pattern)
    assert start == 8*Fraction(n,q)+2
    W = [start.numerator]
    assert start.denominator == q
    for a,m in zip(c,b):
        y = 3*W[-1]+a*q
        assert y > 0 and y % 2**m == 0
        W.append(y >> m)
    assert W.pop() == W[0]
    # theta_i runs through the rank grid in reverse multiplication order.
    dates = [(2-j*pow(B,-1,P)) % P for j in range(P)]
    span = P//200
    for k in range(P):
        a,Z = set(),[]
        for j in range(k-span,k+1):
            i = dates[j]
            a.add(c[i] << int(j<0))
            Z.append(W[i] << int(j<0))
        assert len(a) == len({y%3 for y in a}) <= 2
        sums = {x+y for x,y in combinations_with_replacement(Z,2)}
        assert len(sums) == len(Z)*(len(Z)+1)//2
    return span+1


def main():
    cases = largest = 0
    for P in list(range(25,401))+[686,1039,1532,2027]:
        for B in range(19*P//12+1, (27*P+16)//17):
            if gcd(B,P)>1 or 2**B<3**P:
                continue
            for pattern in range(6):
                largest = max(largest,test_cycle(P,B,pattern))
                cases += 1
    print("Cycles tested, largest packet",cases,largest)


if __name__ == "__main__":
    main()
