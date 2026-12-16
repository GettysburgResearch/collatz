"""Check the two primitive factors and the ternary index of their time matrix."""
import argparse
from check_reciprocity import stream
from math import comb, gcd


def valuation(x):
    assert x != 0
    n = 0
    while x % 3 == 0:
        x //= 3
        n += 1
    return n


def endpoints(row):
    return sum(row)%3, (sum(row[0::2])-sum(row[1::2]))%3


def test(q, determinant):
    r = 3**(q-1)
    m = 2*r
    # Coefficients of (1-t)^(q-1) (1-t^m) A_q to degree m-1.
    data = list(stream(q, m, False))
    a = [x[0] for x in data]
    c = [x[1] for x in data]
    units = []
    for z in range(3*r):
        if z%3 == 0:
            continue
        units.append(z)
        h = [sum((-1)**j*comb(q-1,j)*a[i-j][z]
                 for j in range(min(i,q-1)+1)) for i in range(m)]
        assert endpoints(h) == (1, (-z if q==1 else z)%3)
        if q >= 2:
            # Both factors by dividing after folding at t^r = +1,-1.
            p = r//3
            for sign in (1,-1):
                v = [c[i][z]+sign*c[i+r][z] for i in range(r)]
                assert any(v[i]!=sign*v[i+p] or v[i]!=v[i+2*p]
                           for i in range(p))
    print("depth",q,"unit evaluations",2*m,end=" ")
    if q > determinant:
        print()
        return
    import sympy as sp
    if q == 1:
        mat = sp.Matrix([[c[k][z] for k in range(2)] for z in (0,1)])
        expected = 1
        expected_rank = 1
    else:
        l = m//3
        n = m-l
        # Dropping the last lift in each triple gives integral coordinates.
        coords = [z for z in units if z<2*r]
        mat = sp.Matrix([[c[k+l][z]-c[k][z] for k in range(n)] for z in coords])
        expected = n-q+1
        expected_rank = q-1
    d = int(mat.det(method="domain-ge"))
    assert valuation(d) == expected
    # The determinant and the mod-3 rank together imply the claimed profile.
    mat3 = sp.polys.matrices.DomainMatrix.from_Matrix(mat).convert_to(sp.GF(3))
    rank = mat3.rank()
    assert rank == expected_rank
    if q >= 2:
        t = sp.symbols("t")
        G = sp.Poly(1+t**l+t**(2*l), t)
        E = sp.Poly.from_list([col[1] for col in reversed(c)], t)
        assert abs(int(G.resultant(E))) == abs(d)
        P = (4**(2*l)+4**l+1)//3
        value = 0
        for col in c:
            value = value*4+col[1]
        factor = gcd(P,value)
        assert d % factor == 0
        if q <= 5:
            assert factor == (163 if q==5 else 1)
        print("specialized gcd",factor,end=" ")
    print("dimension",mat.rows,"det order",valuation(d),
          "rank mod 3",rank,"cofactor bits",(abs(d)//3**expected).bit_length())


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--depth",type=int,default=5)
    parser.add_argument("--det",type=int,default=5)
    args = parser.parse_args()
    for q in range(1,args.depth+1):
        test(q,args.det)
