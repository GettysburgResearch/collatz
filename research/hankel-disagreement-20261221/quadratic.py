"""Finite arithmetic and block tests for QUADRATIC, not a proof of its claims."""
from itertools import combinations
from check import step, label, rank


def exceptional():
    # x and ix have sum 1 and product 1/2 in characteristic seven.
    # Their power sums belong to the prime field even though the roots do not.
    s = [2,1]
    for _ in range(49):
        s.append((s[-1]-4*s[-2])%7)
    assert s[:2] == s[48:50]
    h = [(s[n+1]+pow(-2,n,7))%7 for n in range(48)]
    for j in range(0,48,16):
        assert h[j+2] == h[j+4] == h[j+12] == (h[j+8]+h[j+9])%7 == 0
    ranks = []
    for block in (1,2,4,8,16):
        g = [sum(h[(n*block+i)%48] for i in range(block))%7 for n in range(48)]
        ranks.append(rank([g[i:]+g[:i] for i in range(48)],7))
    assert ranks == [3,3,1,1,1]
    return ranks


def root_tests():
    # Prime fields containing all sixteenth roots of unity.
    checks = 0
    for p in (17,97,113,193):
        groups = {}
        for x in range(1,p):
            groups.setdefault(pow(x,16,p),[]).append(x)
        for eta,roots in groups.items():
            assert len(roots) == 16
            # For a weight-two parent, any active triple surviving (2)
            # must have at least two surviving fourth powers.
            even = pow(eta,(p-1)//((p-1)&-(p-1)),p) != 1
            for n in (2,3):
                for z in combinations(roots,n):
                    rows = [[pow(x,k,p) for x in z] for k in (2,4,12)]
                    rows.append([(pow(x,8,p)*(1+x))%p for x in z])
                    if rank(rows,p) < n:
                        assert n == 3
                        if even:
                            for keep in {pow(x,4,p) for x in z}:
                                extra = [[sum(pow(x,j,p) for j in range(4))%p
                                          if pow(x,4,p)==other else 0 for x in z]
                                         for other in {pow(x,4,p) for x in z}-{keep}]
                                assert rank(rows+extra,p) == n
                    checks += 1
    return checks


def blocks():
    checked = 0
    y = next(i for i in range(8,65) if label(i,"visit5") != label(i+1,"visit5"))
    for d in (1,2,3,7,9,15,25,32,64):
        A = 4*(1<<(16*d*d).bit_length())
        assert A <= 128*d*d
        for p in (2,3,5,7,17):
            def rows():
                buf = [label(i,"visit5") for i in range(A*y-d,A*y)]
                for x in range(A*y-d,A*(y+1)+1):
                    buf.append(label(x+d,"visit5"))
                    yield [1]+buf
                    buf.pop(0)
            assert rank(rows(),p) == d+2
            checked += 1
    for n in range(256):
        x,z = 16*n+2,16*n+3
        for _ in range(4):
            x,z = step(x),step(z)
        assert x == z == 9*n+2
    return checked


if __name__ == "__main__":
    print("Characteristic seven",exceptional())
    print("Root checks",root_tests())
    print("Block ranks",blocks())
