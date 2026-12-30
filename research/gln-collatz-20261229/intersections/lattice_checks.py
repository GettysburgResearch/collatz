"""Finite tests of the nested short-vector spaces of Lattice.md.

Enumerates exact integer sections and a single output form. The single-form
case needs at most one valuation cut per constant-space interval. The
generated subgroup on short vectors may be smaller than the saturated one,
which only strengthens the branching bound checked here.
"""
from itertools import product
from random import Random
from determinant_checks import rank


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def val2(x,n):
    return min(n,(x & -x).bit_length()-1) if x else n


def test(d, n, lengths, strides, w, q):
    # K is the coefficient box [0,lengths-1] recentered at its center.
    # The homogeneous congruence defines Lambda.
    vectors = [v for v in product(*(range(1-h,h) for h in lengths))
               if dot(v,w) % q == 0]
    heights = [val2(dot(v,strides),n) for v in vectors]
    counts = []
    dims = []
    for a in range(n+1):
        points = [v for v,l in zip(vectors,heights) if l>=a]
        counts.append(len(points))
        dims.append(rank(points))
    assert all(dims[i] >= dims[i+1] for i in range(n))
    # If a--c is a constant-rank interval, the image of the span lattice
    # can refine on at least the levels seen from any short vector.
    for a in range(n):
        h = min(l for l in heights if l>=a)
        for c in range(a+1,n+1):
            if dims[c] != dims[a]:
                break
            r = dims[a]
            index_lower = 1 << max(0,c-h)
            assert index_lower * counts[c] <= (2+r)**r * counts[a]
    values = {dot(v,strides) % (1<<n)
              for v in product(*(range(h) for h in lengths)) if dot(v,w) % q == 0}
    for a in range(n):
        h = min(l for l in heights if l>=a)
        # Until the first possible visible level, refinements are forced.
        assert len({v%(1<<a) for v in values}) == len({v%(1<<h) for v in values})
    return len(values)


def main():
    rng = Random(6008)
    total = 0
    for d in [1,2,3]:
        for _ in range(24):
            n = 9
            lengths = [rng.randrange(2,6) for i in range(d)]
            strides = [rng.randrange(-80,81) << rng.randrange(5) for i in range(d)]
            w = [rng.randrange(-8,9) for i in range(d)]
            q = rng.randrange(1,13)
            total += test(d,n,lengths,strides,w,q)
    print("72 coefficient boxes,",total,"distinct residues counted within boxes")


if __name__ == '__main__':
    main()
