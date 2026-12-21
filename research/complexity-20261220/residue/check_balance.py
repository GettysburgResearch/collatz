"""Exact upper enclosure. Inputs about the very large delay record are external."""
from fractions import Fraction as F
from array import array

A = 512
K = 320
UNIT = 1 << 48
G = F(3, 2) + F(1, 1<<22)
LOW = F(223, 32)
HIGH = 12
D = 28019077177231758495
M = 18 << 17
CS = (1, 2, 4, 5, 7, 8)


def grid(i):
    a,j = divmod(i,A)
    return F((A+j) << (2+a), A)


def ceil_grid(z):
    n = (z.numerator//z.denominator).bit_length()-1
    return (n-3)*A - (-(z.numerator*A)//(z.denominator << n))


def potential(c):
    return HIGH if c in (2,8) else LOW


def calc():
    cut = {c:ceil_grid(potential(c)) for c in CS}
    assert all(grid(cut[c]) == potential(c) for c in CS)
    assert G*(LOW+1) < HIGH and 2*LOW > HIGH and D >= 18*(1<<60) and M >= (1<<21)
    N=24*A
    odd=[0]*(N+1)
    for i in range(min(cut.values())+1,N+1):
        z=G*(grid(i)+1)
        j=ceil_grid(z)
        assert grid(j-1)<z<=grid(j)
        odd[i]=j
    # The increment on later octaves never increases for a fixed mantissa.
    assert all(10*(odd[i]-i)<=9*A for i in range(N+1))
    assert all(odd[i+A] - A <= odd[i] for i in range(min(cut.values())+1,N-A+1))
    assert all((3*c+1)*5%9 in (2,8) for c in CS)
    # At time K replace infinite remaining expected occupancy by a linear bound.
    E = {c:[0 if i<=cut[c] else 20*(A+i)*(UNIT//A) for i in range(N+A+1)] for c in CS}
    padding = E[1][N+1:]  # Also use the drift bound immediately upon leaving [0,N].
    def previous(T, pay):
        new = {}
        for c in CS:
            u = T[5*c%9]
            v = T[(3*c+1)*5%9]
            h = cut[c]+1
            # Index i-A can be negative only near the lower end, a killed state.
            w = [0]*h
            w.extend(pay+((v[odd[i]]+(u[i-A] if i>=A else 0)+1)//2)
                     for i in range(h,N+1))
            new[c] = w+padding
        return new
    for j in range(K-1,59,-1):
        E = previous(E, UNIT)
    both = []
    for start, bound in ((17,M),(60,D)):
        T = E
        for j in range(59,0,-1):
            T = previous(T, UNIT if j>=start else 0)
        both.append(integral(T,cut,start,bound))
    return both


def integral(E,cut,start,bound):
    # Starting in either residue 2 or 8, an odd operation gives residue 8.
    S=F(0)
    for i in range(cut[8]+1,ceil_grid(G*(HIGH+1))+1):
        width=min(HIGH+1,grid(i)/G)-min(HIGH+1,grid(i-1)/G)
        S += width*E[8][i]/(2*UNIT)
    # Allow arbitrary translate of the two classes in the shell.
    f=max(sum(F(1,i) for i in range(18,36) if (i+b)%9 in (2,8)) for b in range(9))
    boundary=F(2*HIGH,bound)+(HIGH+1)*(F(1,bound)+F(2*(start+1),18*(1<<start)))
    print("integrated occupation, shell weight, high reciprocal bound (rounded up)")
    for w in (S, f, S*f+boundary):
        print(-(-(w*10**10).numerator//(w*10**10).denominator),"/ 10^10")
    return S*f+boundary


def low_check():
    steps = array('H',[0])*(M+1)
    counts = array('H',[0])*(M+1)
    p3 = [3**i for i in range(1024)]
    for x in range(2,M+1):
        y = x
        t = q = 0
        while y>=x:
            if y&1:
                y = 3*y+1
                q += 1
            y >>= 1
            t += 1
        steps[x] = t+steps[y]
        counts[x] = q+counts[y]
        assert (993*p3[32]) << steps[x] <= (x*p3[counts[x]]) << 61
    assert (steps[993],counts[993])==(61,32)
    print("Exhausted through",M,"max shortcut time",max(steps),"and odd count",max(counts))


def exp_upper(z):
    # Taylor through order 12 and an upper geometric tail from term 13.
    assert 0<=z<1
    term=total=F(1)
    for j in range(1,14):
        term=term*z/j
        if j<13:
            total+=term
    return total+term/(1-z/14)


if __name__=="__main__":
    assert __debug__
    small,large=calc()
    low_check()
    rho=F(2**61,993*3**32)
    for t in (small/3, (large+F(2456,M))/3):
        u=rho*exp_upper(t)
        print("Residue bound (second uses external record):", -(-u*10**9//1),"/ 10^9")
    assert small < F(901,1000) and large < F(95,1000)
    assert rho*exp_upper(small/3) < F(1692,1000)
    assert rho*exp_upper((large+F(2456,M))/3) < F(1294,1000)
