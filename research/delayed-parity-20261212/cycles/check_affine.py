"""Finite checks for the shift elimination and lifted products in AFFINE."""
from itertools import product


def translated(word, h):
    h %= len(word)
    return word[h:] + word[:h]


def subtract(a,b):
    return [x-y for x,y in zip(a,b)]


def apply(word, offsets, weights, d):
    cols = [translated(word,d*h) for h in offsets]
    return [sum(c*y for c,y in zip(weights,v)) for v in zip(*cols)]


def check_operators():
    examples = 0
    for p in (7,12,17,23,37,53):
        word = [1+(i*i+5*i+(i>>2))%3 for i in range(p)]
        for m in range(1,6):
            h = [0]+[j*j+3*j-7 for j in range(m)]
            for c in product((-1,0,1), repeat=m):
                weights = [2,*c]
                for d in (1,6):
                    u = apply(word,h,weights,d)
                    for _ in range(36):
                        u = [x%37 for x in apply(u,h,weights,d)]
                    v = apply(word,h,weights,37*d)
                    assert u == [x%37 for x in v]
                    left = sum(min(x,3*x) for x in weights)
                    right = sum(max(x,3*x) for x in weights)
                    assert right-left < 37
                    assert [left+(x-left)%37 for x in u] == v
                # Evaluate (4) by forward differences of the successive
                # P_(1+jL) outputs, with shifts on the subtracted terms.
                step = 2*3*5*7
                rows = [apply(word,h,weights,1+j*step) for j in range(m+1)]
                target = [2*x for x in word]
                for e in h[1:]:
                    rows = [subtract(b,translated(a,step*e)) for a,b in zip(rows,rows[1:])]
                    target = subtract(target,translated(target,step*e))
                assert rows == [target]
                examples += 1
    print("Frobenius and elimination arrays checked:", examples)


def check_lifts():
    examples = 0
    for p in (11,13,17,31):
        for a in range(p+1,2*p):
            if a%p==0:
                continue
            shifts = sorted(range(1,p), key=lambda t:t*a%p)[:3]
            for t in product(shifts,repeat=3):
                if sum((a*j)%p for j in t)>=p:
                    continue
                grades = [(k*k-3*k)%7-4 for k in range(p)]
                winds = [(i+1)*a//p-i*a//p for i in range(p)]
                vals = [winds[i]+grades[(i+1)%p]-grades[i] for i in range(p)]
                for h in t:
                    vals = subtract(translated(vals,h), vals)
                sums = [0]*p
                for mask in product((0,1),repeat=3):
                    delay = sum(j*s for j,s in zip(t,mask))
                    z = sum((j*a%p)*s for j,s in zip(t,mask))
                    sign = (-1)**(3-sum(mask))
                    for i in range(p):
                        sums[i] += sign*(grades[(i+delay)%p]+(i*a%p+z)//p)
                assert subtract(translated(sums,1),sums)==vals
                examples += 1
    print("Lifted grade identities checked:", examples)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    check_operators()
    check_lifts()
