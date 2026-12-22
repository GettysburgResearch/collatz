"""Arithmetic after the exact displacement theorem. Python 3.10+."""
from itertools import combinations, product
from cells import run


def constants(k,q):
    return [sum(3**(q-1-i) << j for i,j in enumerate(p))
            for p in combinations(range(k),q)]


def defect(c):
    return c[1] + 2*c[2] - 3*c[0]


B, M = 128, 243
C = constants(7,5)
vectors = {defect(c): c for c in product(C,repeat=3)}
residues = {v%M:v for v in vectors}


def bases():
    ans = {}
    for v in vectors:
        if v%B:
            continue
        for w in vectors:
            z = M*(v//B)+w
            if z%B == 0:
                ans[z//B] = [vectors[v],vectors[w]]
    return ans


BASE = bases()


def interpolate(targets, h):
    """Return X0,D,n,k,q for affine offsets (0,-2D,D) and the chosen targets."""
    assert h>=1 and all(0<=y<2**h for y in targets)
    d = defect(targets)
    rows = []
    for _ in range(2*h+6):
        v = residues[(B*d)%M]
        d = (B*d-v)//M
        rows.append(vectors[v])
    assert abs(d)<=28
    rows = BASE[d] + rows[::-1]
    cs = [0,0,0]
    k = q = 0
    for triple in rows:
        cs = [M*c + (v << k) for c,v in zip(cs,triple)]
        k += 7
        q += 5
    assert defect(cs) == (1<<k)*defect(targets)
    n = k+h
    mod = 1<<n
    inputs = [((y<<k)-c)*pow(3,-q,mod)%mod for y,c in zip(targets,cs)]
    assert defect(inputs)%mod == 0
    D = (inputs[2]-inputs[0])%mod or mod
    return inputs[0],D,n,k,q


def verify():
    assert __debug__
    assert len(C)==21 and len(residues)==M
    assert max(map(abs,vectors))==1899
    assert all(i in BASE for i in range(-28,29))
    for k,q,a,b in [(18,11,2034,1379),(18,10,167904,37829),(19,11,53680,18146)]:
        for d in [0,-3,-9]:
            assert run(a+d,k)==(b+d,q)
    cases = 0
    for h in [1,2,3,16,63,512]:
        m=2**h
        vals = range(m) if h<=3 else [0,1,m//3,m-1]
        cases_at_h = product(vals,repeat=3) if h < 512 else [(0,m-1,1),(m-1,0,m-1),(m//3,1,m-1)]
        for target in cases_at_h:
            x,D,n,k,q = interpolate(target,h)
            for t,y in zip((0,-2,1),target):
                a = (x+t*D)%(1<<n)+(1<<n)
                result,count = run(a,k)
                assert (result%m,count)==(y,q)
            cases += 1
    print(f"{cases} target tables passed, through 512 bits, after collinear placement")


if __name__=="__main__":
    verify()
