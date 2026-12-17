"""Finite exact controls for CARRIES.md, no Subspace Theorem computation."""
from fractions import Fraction
from itertools import product
from math import prod


def require(ok):
    if not ok:
        raise ValueError("exact check failed")


def center(n, m):
    return (n+m//2) % m - m//2


def remove_prime(x, p):
    require(x != 0)
    while x % p == 0:
        x //= p
    return x


def check():
    swaps = carries = products = records = 0
    for m in range(4, 11):
        for bits in product((0, 1), repeat=m):
            q = [sum(bits[:i]) for i in range(m+1)]
            D = sum(e*(1 << j)*3**(q[-1]-q[j+1]) for j,e in enumerate(bits))
            if all(3*(q[-1]-q[i]) > 2*(m-i) for i in range(m)):
                require(all(3*(q[-1]-q[m-j]) > 2*j for j in range(1,m+1)))
                records += 1
            for P, R in ((2,3), (3,2)):
                dates = list(range(0, m-1, 2) if R == 3 else range(m-2,-1,-2))
                for h in (1,5,-7):
                    A, B, d, cs = [],[],[],[]
                    for i in dates:
                        A.append(i if R == 3 else q[m-2]-q[i])
                        B.append(q[i]+1 if R == 3 else m-i)
                        base = R**B[-1]
                        numerator = h*(1 << i) if R == 3 else h*pow(3,-q[i]-1,base)
                        d.append(center(numerator,base))
                        require(d[-1] % R != 0)
                        if bits[i] != bits[i+1]:
                            alt = bits[:i]+(bits[i+1],bits[i])+bits[i+2:]
                            g = sum(alt)
                            D2 = sum(b*(1 << j)*3**sum(alt[j+1:]) for j,b in enumerate(alt))
                            sign = bits[i]-bits[i+1]
                            if R == 3:
                                diff = Fraction(h*(D2-D),3**g)
                            else:
                                diff = Fraction(h*(D2-D)*pow(3,-g,1 << m),1 << m)
                            require((diff-sign*Fraction(d[-1],base)).denominator == 1)
                            swaps += 1
                        if len(A)>1:
                            c,r = divmod(d[-1]-d[-2]*P**(A[-1]-A[-2]), R**B[-2])
                            require(r == 0 and abs(c) <= 6)
                            if 16*abs(d[-1]) < base and 16*abs(d[-2]) < R**B[-2]:
                                require(c == 0)
                            cs.append(c)
                            carries += 1
                    vals = [d[0]*P**A[-1]]+[c*R**B[j]*P**(A[-1]-A[j+1])
                                           for j,c in enumerate(cs) if c]
                    require(sum(vals) == d[-1])
                    product_s = prod(abs(remove_prime(remove_prime(x,2),3)) for x in vals)
                    require(product_s * abs(d[-1]) * P**A[-1] <=
                            abs(vals[0]) * R**B[-1] * 10**(len(vals)-1))
                    products += 1
    print('swaps, carries, products, records', swaps,carries,products,records)


if __name__ == '__main__':
    check()
