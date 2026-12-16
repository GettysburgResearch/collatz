"""Finite necessary conditions for THIRD.md. No asymptotic claims."""
from itertools import combinations, product
from math import gcd, prod


def index(i, j, k):
    return 9*i+3*j+k


def box(j, jj, k, kk):
    pos = neg = 0
    for a,b,c in product(range(2), repeat=3):
        flag = 1 << index(a,(j,jj)[b],(k,kk)[c])
        if (a+b+c)%2:
            neg |= flag
        else:
            pos |= flag
    return pos, neg, (pos|neg) & 511


pairs = list(combinations(range(3),2))
boxes = [box(*u,*v) for u,v in product(pairs,repeat=2)]
count = 0
for t in range(1<<18):
    # At a binary pair of identical slices the last test follows from
    # the two selected sums with the nonzero difference w.
    same = (t >> 9) == (t & 511)
    for pos,neg,face in boxes:
        a,b = (t & pos).bit_count(), (t & neg).bit_count()
        if (a+b)%4 or (a-b)%4 or (a,b) in ((4,0),(0,4)):
            break
        if same and (t & face).bit_count()%2:
            break
    else:
        def u(i,j,k):
            return (t >> index(i,j,k)) & 1
        for i,j,k in product(range(2),range(3),range(3)):
            assert u(i,j,k) == u(i,0,0)^u(0,j,0)^u(0,0,k)
        count += 1

# Conversely all XOR assignments with one inactive coordinate pass.
allowed = set()
for f,g,h in product(range(4),range(8),range(8)):
    if f not in (0,3) and g not in (0,7) and h not in (0,7):
        continue
    t = 0
    for i,j,k in product(range(2),range(3),range(3)):
        t |= (((f>>i)^(g>>j)^(h>>k))&1) << index(i,j,k)
    allowed.add(t)
assert len(allowed) == count

for powers in product(range(1,5),repeat=3):
    M = prod(p**e for p,e in zip((2,3,5),powers))
    for vals in product(*(range(e+1) for e in powers)):
        n = prod(p**e for p,e in zip((2,3,5),vals))
        for p,A,b in zip((2,3,5),powers,vals):
            if A == b:
                continue
            H = M // (p**(b+1))
            assert M//gcd(n*H,M) == p
            for k in (1,2,p,p**b,p**(b+1),M//p,M):
                assert ((k*H)%M == 0) == ((M//gcd(M,k))%(p**(A-b)) != 0)
print(f"All {1<<18} patterns tested, {count} survive. Subgroup checks pass.")
