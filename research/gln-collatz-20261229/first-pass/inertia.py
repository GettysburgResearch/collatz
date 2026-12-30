"""Check the signed Fourier recursion and its Hankel pairing, numerically."""
from cmath import exp, pi
def e(x):return exp(2j*pi*x)
def T(x):return (3*x+1)//2 if x%2 else x//2
u=[0,-1]
c=[0,1,-3,2,4,-1]
for t in range(13):
    q=len(u)
    assert abs(sum(abs(a)**2 for a in u)-1)<1e-9
    def val(x):
        for _ in range(t):x=T(x)
        return 2*(x%2)-1
    y=sum(u[r]*sum(a*e(i*r/q) for i,a in enumerate(c))**2 for r in range(1,q,2))
    assert abs(y-sum(a*b*val(i+j) for i,a in enumerate(c) for j,b in enumerate(c)))<1e-8
    v=[0]*(2*q)
    for r in range(1,2*q,2):
        s=(pow(3,-1,q)*r)%q
        v[r]=(u[r%q]+e((4*s-r)/(2*q))*u[s])/2
    u=v
print("Fourier recursion, norm and quadratic pairing checked at times 0 through 12")
