"""Exact rational replay of the corrected shortcut trace (standard Python)."""
from fractions import Fraction as F
from math import log, sqrt


def step(x):
    return (3*x+1)//2 if x%2 else x//2


def rep(x,p):
    return (x-1)%p + 1


def c(x,p):
    return 1+F(1,3*rep(x,p))


def direct(x,t,mask=False):
    a = F(1)
    p = 1
    for i in range(t):
        if x%2:
            a *= c(x,p)
            if not mask:
                a *= F(3*x,3*x+1)
        x = step(x)
        p *= 3
    return x,a


def advance(row):
    p = len(row)
    new = []
    for y in range(1,3*p+1):
        z = row[(2*y-1)%p]/2
        if y%3 == 2:
            x = (2*y-1)//3
            z += F(3,2)*c(x,p)*row[(x-1)%p]
        new.append(z)
    return new


def replay():
    row = [F(1)]
    checks = 0
    for t in range(9):
        p = len(row)
        mean = sum(row)/p
        total = sum(v/y for y,v in enumerate(row,1))
        b = row[0]+row[1%p]/2
        if t:
            assert mean == last_mean + last_total/(6*(p//3))
            assert b == last_b + prev[3%len(prev)]/4
            print(t, *(round(float(v),9) for v in
                       (mean,total-last_total,b,(total-b)/(t*mean)-log(3))))
        if t <= 6:
            assert sum(direct(n,t,True)[1] for n in range(1,6**t+1)) == mean*6**t
            # Every start ending in [1,p] is at most 2**t * p.
            obs = [F(0)]*p
            for n in range(1,6**t+1):
                y,a = direct(n,t)
                if y <= p:
                    obs[y-1] += a/n
            assert all(w == obs[y-1]*y for y,w in enumerate(row,1))
            checks += p
        prev,row = row,advance(row) if t<8 else row
        last_mean,last_total,last_b = mean,total,b
    print("Positive columns checked",checks)


if __name__ == "__main__":
    print("t mean total_increment pair_mass normalized_outside_excess")
    replay()
    print("log(2/sqrt(3))",log(2/sqrt(3)))
