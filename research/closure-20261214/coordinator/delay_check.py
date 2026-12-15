"""Small exact fair densities, testing the last-minimum and table identities."""
from fractions import Fraction as F
from functools import lru_cache

@lru_cache(None)
def rho(j, y):
    if j == 0:
        return F(1)
    if y % 3 == 0:
        return F(0)
    period = 2 * 3 ** (j-1)
    return sum(3 * F(1, 2**g) * rho(j-1, ((2**g * y-1)//3) % 3**(j-1))
               for g in range(1, period+1) if (2**g * y-1) % 3 == 0) / (1-F(1, 2**period))

@lru_cache(None)
def strict(j, y, d=0):
    if j == 0:
        return F(1)
    if y % 3 == 0:
        return F(0)
    if d > 13*j:
        return rho(j, y)
    return strict(j, (2*y) % 3**j, d+22)/2 + (
        F(3,2)*strict(j-1, ((2*y-1)//3) % 3**(j-1), d-13)
        if y % 3 == 2 and d>13 else F(0))

def cuts(j, y, i=0, q=0, low=0):
    d = 22*i-35*q
    ans = (F(3**q,2**i)*strict(j-q, y % 3**(j-q)) if d<=low else F(0))
    if q<j and 22*(i+1)<=35*j:
        ans += cuts(j,2*y,i+1,q,min(low,d))
        if y%3 == 2:
            ans += cuts(j,(2*y-1)//3,i+1,q+1,min(low,d))
    return ans

if __name__ == "__main__":
    for k in range(1,7):
        m = 3**k
        assert sum(rho(k, y) for y in range(m)) == m
        for y in range(m):
            assert rho(k,y)==cuts(k,y)
            if y%3:
                assert strict(k,y)>0
        diffs = [abs(rho(k,y%m)-rho(k-1,y%(m//3)))/y for y in range(1,m+1)]
        print(k-1, diffs.index(max(diffs))+1, float(max(diffs)))

