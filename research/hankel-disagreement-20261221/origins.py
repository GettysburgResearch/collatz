"""Finite checks for ORIGINS. Standard library, exact comparisons."""
from fractions import Fraction as F
from math import gcd
from check import step
from trace import rep

H = 65536
alpha = 6309
den = 10000
a = 1 + F(1,3*(H+1))


def constants():
    assert (3*(H+1)+1)**alpha < 2**den * (H+1)**alpha
    assert 3**alpha * (H//2)**den < 2**den * (H//2-1)**den
    # 2^(1-H2(theta)) / a > 2^(5001/100000)
    assert (2**(100000-5001) * alpha**(10*alpha)
            * (den-alpha)**(10*(den-alpha)) * a.denominator**100000
            > (den*a.numerator)**100000)
    assert a**100000 < 2  # beta/(beta+log2 a) > 5001/5002
    last = 0
    for n in range(1,H+1):
        x = n
        for t in range(1025):
            if x <= 2:
                last = max(last,t)
                break
            x = step(x)
        else:
            raise AssertionError(n)
    return last


def upper(h=30, cutoff=600):
    # Requires separate clearance below 2**h to apply to S.
    assert cutoff%20 == 0
    counts = [1]
    total = F(0)
    factor = a
    for k in range(cutoff):
        if k >= h:
            total += factor*sum(counts)
        counts = [u+v if den*j >= alpha*(k+1) else 0
                  for j,(u,v) in enumerate(zip(counts+[0],[0]+counts))]
        factor *= a/2
    # Group the remaining terms into stretches of 20 using beta > 1/20.
    tail = 40*a/(1<<(cutoff//20))
    assert total+tail < F(196,1000)
    return total+tail


def clip(i,x,H0):
    r = rep(x,3**i)
    return 1+F(1,3*r) if r > H0 else F(1)


def row_step(old,i,H0):
    p = 3**i
    new = {}
    for q,values in old.items():
        for bit in (0,1):
            if (q+bit)*den < (i+1)*alpha:
                continue
            out = new.setdefault(q+bit,[F(0)]*(3*p))
            for y in range(1,3*p+1):
                if not bit:
                    out[y-1] += values[(2*y-1)%p]/2
                elif y%3 == 2:
                    x = (2*y-1)//3
                    out[y-1] += F(3,2)*clip(i,x,H0)*values[(x-1)%p]
    return new


def forward(n,t,H0):
    w,q = F(1),0
    for i in range(t):
        if n%2:
            w *= clip(i,n,H0)*F(3*n,3*n+1)
            q += 1
        if q*den < alpha*(i+1):
            return None
        n = step(n)
    return n,q,w


def check_rows():
    checks = 0
    # The small auxiliary clipping level exercises the nontrivial multiplier.
    for H0 in (H,2):
        row = {0:[F(1)]}
        for t in range(1,8):
            row = row_step(row,t-1,H0)
            p = 3**t
            sums = {q:[F(0)]*p for q in row}
            for n in range(1,6**t+1):
                path = forward(n,t,H0)
                if path is None:
                    continue
                y,q,w = path
                if y <= p:
                    sums[q][y-1] += w*F(y,n)
            assert sums == row
            checks += p*len(row)
    return checks


def check_splits():
    count = 0
    for n in range(1,5001):
        states = [n]
        scores = [0]
        for i in range(24):
            scores.append(scores[-1]+alpha-den*(states[-1]%2))
            states.append(step(states[-1]))
        j = scores.index(max(scores))
        assert all(v < scores[j] for v in scores[:j])
        assert all(v <= scores[j] for v in scores[j:])
        if j == 0:
            assert n%2
            r = 1+scores[1:].index(max(scores[1:]))
            assert gcd(states[r],3) == 1 and 0 <= scores[r]-scores[1] <= den-alpha
        count += 1
    return count


if __name__ == "__main__":
    print("Last clearance time through",H,constants())
    print("Upper enclosure for weighted prefix tail from 30",float(upper()))
    print("Graded columns",check_rows())
    print("Finite first maxima",check_splits())
