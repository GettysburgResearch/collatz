#!/usr/bin/env python3
"""Exact third moment of the 12-trit difference histogram."""
M=12
def moment(u,v):
    # Recurse in the order y = 2^(-a) * (1+3*y_previous).
    words=[(0,1)]
    q=1
    for _ in range(M):
        q*=3
        words=[(inv*(1+3*x)%q,p*w)
               for inv,p in ((pow(2,-1,q),u),(pow(4,-1,q),v))
               for x,w in words]
    hist=[0]*q
    for i,(x,w) in enumerate(words):
        hist[0]+=w*w
        for y,t in words[:i]:
            hist[x-y]+=w*t
    # hist uses Python's negative indexing, since |x-y|<q.
    total=hist[0]**3+2*sum((hist[i]+hist[-i])**3 for i in range(1,q//2+1))
    if u == v == 1:
        assert total == 213816231760
        assert total**1000 < 1 << (3137*M)
    else:
        assert total**250 < (1<<(773*M)) * u**(624*M) * v**(876*M)
    print(u,v,total)

if __name__=='__main__':
    assert (29*12)**3 > 2*(21*13)**3
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    moment(1,1)
    moment(12,13)
    moment(21,29)
