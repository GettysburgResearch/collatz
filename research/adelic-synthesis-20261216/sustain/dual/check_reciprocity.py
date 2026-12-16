"""Exact finite controls for RECIPROCITY. Only Python's standard library."""
from itertools import product
from math import comb
import argparse


def stream(depth, steps, reverse):
    # Iterate in excess time, computing all words at once by removing
    # one excess halving, or by terminating the first inverse step.
    old = [[0] * 3**r for r in range(depth+1)]
    if reverse:
        move = [[(z * ((3**r+1)//2)) % (3**r) for z in range(3**r)]
                for r in range(depth+1)]
    else:
        move = [[2*z % (3**r) for z in range(3**r)] for r in range(depth+1)]
    partial = [0]*3**(depth-1)
    for k in range(steps):
        cur = [[int(k == 0)]]
        for r in range(1, depth+1):
            block = [old[r][i] for i in move[r]]
            mod = len(block)
            inv = (mod+1)//2
            for i, w in enumerate(cur[-1]):
                z = 3*i+1 if reverse else (3*i+1)*inv % mod
                block[z] += w
            assert sum(block) == comb(k+r-1, r-1)
            cur.append(block)
        partial = [x+y for x,y in zip(partial,cur[-2])]
        assert all(sum(cur[-1][j::len(partial)]) == s
                   for j,s in enumerate(partial))
        yield cur[-1], [3*x-partial[j%len(partial)] for j,x in enumerate(cur[-1])]
        old = cur


def brute(q, k, reverse):
    # Directly compose the forward maps in the opposite order.
    mod = 3**q
    a = [0]*mod
    for w in product(range(k+1), repeat=q):
        if sum(w) != k:
            continue
        x = 0
        for i in w:
            x = (1+3*x)*pow(2, i if reverse else -i-1, mod) % mod
        a[x] += 1
    return a


def test(q):
    mod = 3**q
    m = 2*mod//3
    period = []
    for k,(a, c) in enumerate(stream(q, 2*m+2, False)):
        if k < m:
            period.append(c)
        else:
            assert period[k % m] == c
        if k <= 4 and q <= 5:
            assert a == brute(q, k, False)
    for j in range(1,q):
        assert not any(period[-j])
    for k,(b, c) in enumerate(stream(q, m+2, True)):
        assert period[(-q-k) % m] == [(-1)**(q-1)*v for v in c]
        if k <= 4 and q <= 5:
            assert b == brute(q, k, True)
    if q < 2:
        print("q=1, reciprocity verified")
        return

    # In F_3, the numerator has multiplicity m/2 - pole order at 1.
    mult = m//2 - (3**(q-2)+q-1)
    assert mult >= 0
    # Evaluate all lower Hasse derivatives by translating t -> 1+s.
    # Tensor the 3 by 3 Pascal transformation, folding at t^(m/2).
    def pascal(row):
        x = [(row[i]+row[i+m//2]) % 3 for i in range(m//2)]
        stride = 1
        while stride < len(x):
            for base in range(0, len(x), stride*3):
                for j in range(base, base+stride):
                    u,v,w = x[j], x[j+stride], x[j+2*stride]
                    x[j],x[j+stride] = (u+v+w)%3,(v+2*w)%3
            stride *= 3
        return x

    units = 0
    for z in range(mod):
        row = [col[z] for col in period]
        if z % 3 == 0:
            assert not any(row)
            continue
        units += 1
        x = pascal(row)
        assert not any(x[:mult]) and x[mult]
        # Exact division test for Phi_(3^(q-1)).
        p = m//6
        a = [row[i]+row[i+3*p] for i in range(3*p)]
        assert any(a[i]!=a[i+p] or a[i+p]!=a[i+2*p] for i in range(p))
    print("q",q,"period",m,"units",units,"pole",m//2-mult,
          "primitive frequencies",m//3)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--depth", type=int, default=5)
    for d in range(1, parser.parse_args().depth+1):
        test(d)
