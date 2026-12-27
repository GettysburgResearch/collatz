"""Finite linear algebra and Collatz controls for Cuts.md, Python 3.10+."""
from itertools import combinations
from random import Random
from fractions import Fraction
from check_windows import rank, require


def combine(row, cols):
    return tuple(sum(a*b for a, b in zip(row, v)) for v in zip(*cols))


def mincost(cols, weights, dim):
    return min(sum(weights[i] for i in selection)
               for selection in combinations(range(len(cols)), dim)
               if rank([cols[i] for i in selection]) == dim)


def test_formula():
    # Check the integrated dimension inequality before applying arithmetic.
    rng = Random(20261227)
    loss_cases = strict = 0
    for _ in range(600):
        p, b = rng.randrange(1, 4), rng.randrange(1, 5)
        n = p + b
        eye = [tuple(int(i == j) for j in range(n)) for i in range(n)]
        cols = [tuple(rng.randrange(-1, 2) for _ in range(3)) for _ in eye]
        rs = [eye[i][:p]+tuple(rng.randrange(-2, 3) for _ in range(b))
              for i in range(p)] + eye[p:]
        rcols = [combine(v, cols) for v in rs]
        d = rank(cols)
        low = [rng.randrange(-3, 4) for _ in eye]
        high = [rng.randrange(v, 5) for v in low]
        left, right = low[:p]+high[p:], high[:p]+low[p:]
        local = -mincost(rcols, [-x for x in right], d)-mincost(cols, left, d)
        form = sum(right)-sum(left)
        net = loss = 0
        for t in range(min(low), max(high)):
            L = [i for i in range(n) if left[i] <= t]
            R = [i for i in range(n) if right[i] > t]
            net += rank([cols[i] for i in L])+rank([rcols[i] for i in R])-d
            # Nullity of (l,r) -> (formal l-r, evaluation l).
            zero = (0, 0, 0)
            both = [eye[i]+cols[i] for i in L]+[rs[i]+zero for i in R]
            defect = len(both)-rank(both)
            # Equivalent kernel after eliminating completed inputs.
            active = [i for i in R if i < p and i in L]
            past = [j for j in L if j >= p]
            split = [j for j in range(p, n) if j not in L and j not in R]
            rows = []
            for i in active:
                partial = tuple(int(i == j)+(rs[i][j] if j in past else 0)
                                for j in range(n))
                rows.append(combine(partial, cols)+tuple(rs[i][j] for j in split))
            require(defect == len(rows)-rank(rows))
            loss += defect
        require(net == local and form <= local+loss)
        loss_cases += int(loss > 0)
        strict += int(form < local+loss)
    require(0 < loss_cases < 600 and 0 < strict < 600)
    print(f"600 cut comparisons, {loss_cases} positive joint losses, {strict} strict")


def test_example():
    x, q = [27], [0]
    for _ in range(37):
        e = x[-1] % 2
        x.append((3**e*x[-1]+e)//2)
        q.append(q[-1]+e)
    require(len(x) == len(set(x)))
    starts = (0, 15, 30)
    require([x[i] for i in starts] == [27, 155, 283])
    M = [Fraction(1 << i, 3**v) for i, v in enumerate(q)]
    m = [1/M[i] for i in starts]
    c = (1, -2, 1)
    require(sum(c) == 0)
    # Keep the exact clock alignment and the affine relation at both ends.
    for j in range(8):
        require(sum(a*r*M[i+j]*x[i+j] for a, r, i in zip(c, m, starts)) == 0)
        require(all(r*M[i+j] == M[j] for r, i in zip(m, starts)))
        require((len({x[i+j]%2 for i in starts}) == 1) == (j < 7))
    print("27, 155, 283 at dates 0, 15, 30 share exactly 7 departing bits")


if __name__ == "__main__":
    test_formula()
    test_example()
