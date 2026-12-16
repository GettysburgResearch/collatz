"""Exact finite checks for the angular and truncated volume arguments.

Run with python3 -B check_rotation.py. No external packages. These are
tests of algebraic identities and finite implications, not validations
of Schanuel, of the simultaneous comparison law, or of limits.
"""

from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod


def require(condition):
    if not condition:
        raise AssertionError("rotation check failed")


def valuation_two(n):
    require(n != 0)
    return (abs(n) & -abs(n)).bit_length() - 1


def check_shift(start, length=16):
    x = start
    q = 0
    r = [Fraction()]
    for t in range(length):
        y = 2*x + 1
        bit = x % 2
        x = (3**bit*x + bit)//2
        require(2*(2*x+1) == 3**bit*y + 1)
        q += bit
        r.append(r[-1] + Fraction(2**t, 3**q))
        require(2**(t+1)*(2*x+1) == 3**q*(2*start+1+r[-1]))
        require(r[-1] < 2**(t+1))
        for i in range(t+1):
            step = r[-1]-r[i]
            require(step.denominator % 2 and valuation_two(step.numerator) == i)


def multiply(p, q):
    result = [0]*(len(p)+len(q)-1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            result[i+j] += x*y
    return result


def substitute(p, linear):
    """Substitute a binary linear change into a homogeneous form."""
    result = [0]*len(p)
    for i, x in enumerate(p):
        term = [x]
        for j in range(len(p)-1):
            term = multiply(term, linear[int(j < i)])
        for j, value in enumerate(term):
            result[j] += value
    return result


def check_forms():
    cases = 0
    for u, v, w, z in product(range(-2,3), repeat=4):
        if u*z == v*w:
            continue
        g = [[u,v], [w,z]]
        for a, b in product(range(1,5), repeat=2):
            p = [(-2)**i for i in range(a)]
            q = [3**j for j in range(b)]
            require(substitute(multiply(p,q), g) ==
                    multiply(substitute(p,g), substitute(q,g)))
            cases += 1
    return cases


def check_types(a, b, k):
    # Check every triple of words with compatible total weight.
    m = a+b-1
    count = 0
    for i in product(range(a), repeat=k):
        for j in product(range(b), repeat=k):
            s = tuple(u+v for u,v in zip(i,j))
            for r in product(range(m), repeat=k):
                if sum(r) != sum(s):
                    continue
                # Output upper triangular. Inputs remain untransformed.
                require(all(x <= y for x,y in zip(r,s)) == (r == s))
                count += 1
    return count


def determinant(matrix):
    if not matrix:
        return 1
    return sum((-1)**j*x*determinant([row[:j]+row[j+1:]
                                      for row in matrix[1:]])
               for j,x in enumerate(matrix[0]))


def check_volume(start, length=10):
    odd = [start]
    for _ in range(length-1):
        y = 3*odd[-1]+1
        odd.append(y >> valuation_two(y))
    if len(set(odd)) != length:
        return 0
    a, b = 2, 3
    m = a+b-1
    rows = [odd[t:t+m] for t in range(length-m+1)]
    minors = [determinant(list(r)) for r in combinations(rows,m)]
    delta = gcd(*minors)
    if delta == 0:
        return 0
    norms = [sum(r[i]**2 for r in rows) for i in range(m)]
    weights = [sum(i+j == s for i,j in product(range(a), range(b)))
               for s in range(m)]
    require(delta**2 <= sum(x*x for x in minors) < prod(norms))
    # Exponentiate 2m times the claimed volume cost and compare with the
    # actual norm, without floating point logs.
    require(m**m * prod(weights) * delta**2 <
            sum(x*y for x,y in zip(norms,weights))**m)
    return 1


def check_split():
    # Any three distinct points sharing an affine line are either on
    # the same exact odd branch, or use three different exponents.
    points = []
    for x in range(1, 256, 2):
        a = valuation_two(3*x+1)
        points.append((x, (3*x+1)>>a, a))
    count = 0
    for (x,y,i),(u,v,j),(s,t,k) in combinations(points,3):
        if (x-u)*(t-y) == (s-x)*(y-v):
            require(len({i,j,k}) in (1,3))
            count += 1
    return count


if __name__ == "__main__":
    for start in range(1,513):
        check_shift(start)
    forms = check_forms()
    triples = sum(check_types(*args) for args in [(2,2,4),(2,3,3),(3,3,3)])
    valid = sum(check_volume(start) for start in range(1,513,2))
    require(valid > 0)
    split = check_split()
    require(split > 0)
    print(f"512 shifted shortcuts, {forms} binary substitutions, {triples} "
          f"triangular restrictions, {valid} full-volume tables, "
          f"{split} collinear triples passed")
