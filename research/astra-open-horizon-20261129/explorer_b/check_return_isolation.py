"""Exact arithmetic for native prefixes, last-bit edits, and two-arc transpositions."""
from math import gcd, lcm


def beta(w):
    n = 0
    for j,b in enumerate(w):
        if b:
            n = 3*n+2**j
    return n


def low(w):
    return 4*beta(w)+2**(len(w)+1)-3**sum(w)


def main():
    arcs = edits = prefixes = 0
    for x in range(1, 200):
        y = x
        w = []
        for j in range(22):
            b = y % 2
            w.append(b)
            y = (3*y+1)//2 if b else y//2
            d = 2**len(w)-3**sum(w)
            assert gcd(beta(w),d) == gcd(y-x,d)
            prefixes += 1
            if y == x and sum(w) >= 2:
                for h in range(len(w)):
                    rot = w[h:]+w[:h]
                    yy = beta(rot)//d
                    e = rot[:-1]+[1-rot[-1]]
                    dp = 2**len(e)-3**sum(e)
                    assert gcd(dp,beta(e)) == gcd(dp,4*yy+1)
                    edits += 1
    for n in range(2, 12):
        for v in range(1, 2**n):
            w = [(v >> j)&1 for j in range(n)]
            delta = 2**n-3**sum(w)
            if delta <= 0:
                continue
            for i in range(n):
                for j in range(i+1, n):
                    if w[i] == w[j]:
                        continue
                    z = w.copy()
                    z[i],z[j] = z[j],z[i]
                    u, tail = w[i+1:j], w[j+1:]+w[:i]
                    g = gcd(delta, beta(w), beta(z))
                    assert low(u)>0 and low(tail)>0
                    assert low(u)%g==low(tail)%g==0
                    assert g*lcm(delta//gcd(delta,beta(w)),delta//gcd(delta,beta(z)))==delta
                    assert g*g<=36*2**(n-sum(w)-1)*3**(sum(w)-1)
                    arcs += 1
    print(f"{prefixes} native prefix gcds, {edits} actual-return one-bit identities, "
          f"{arcs} two-arc transpositions")


if __name__ == "__main__":
    main()
