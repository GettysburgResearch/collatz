"""Finite checks for MovingLags.md. Works with python -OB."""
from fractions import Fraction as F
from itertools import product


def check(condition):
    if not condition:
        raise AssertionError


def certificate():
    intercept = (1000, 585, 322, 170, 88, 45, 23, 12, 6)
    for i, upper in enumerate(intercept):
        check((2**i + 1)**1000 <= 2**(1000*i + upper))
    rows = [
        [(0, 22, 4, 3), (22, 35, 3, 2), (35, 55, 2, 0),
         (55, 90, 1, 0), (90, 100, 4, 0)],
        [(0, 8, 8, 5), (8, 35, 5, 3), (35, 85, 1, 0),
         (85, 100, 3, 0)],
    ]
    count = 0
    for g, limit, cases in zip([F(1), F(1584, 1000)],
                               [F(290, 1000), F(75, 1000)], rows):
        last = 0
        for lo, hi, i, j in cases:
            check(lo == last and lo < hi)
            last = hi
            for x, y in product([0, 1 - F(lo, 100)], [F(lo, 100), F(hi, 100)]):
                check(i*x + j*y + F(intercept[i] + intercept[j], 1000)
                      - g*(6*x + 3*y - 9*x*y) <= limit)
                count += 1
        check(last == 100)
    gl, gu = F(1054, 665), F(485, 306)
    check(3**gl.denominator > 2**gl.numerator)
    check(3**gu.denominator < 2**gu.numerator)
    h = (2-gl)*gu + 2*gu - 3
    upper = (6*(F(2001, 1000)*h-gl) + F(290, 1000)*(2*gu-3)
             + F(75, 1000)*(2-gl))
    check(upper < F(511, 1000) < F(528, 1000) < gl/3)
    print("dual corners", count, "rate upper", upper)


def grid_words():
    # On a finite torus every positive ray repeats each point of its line.
    # Test the two invariant flags, predictor and mixed second difference.
    count = 0
    for alphabet, size in [((0, 1), 3), ((0, 2, 5), 3)]:
        n = size
        for c in product(alphabet, repeat=n*n):
            row = [len(set(c[i*n:i*n+n])) == 1 for i in range(n)]
            col = [len(set(c[j::n])) == 1 for j in range(n)]
            common = None
            if any(row) and any(col):
                good = {c[i*n+j] for i in range(n) for j in range(n)
                        if row[i] or col[j]}
                check(len(good) == 1)
                common = good.pop()
            sparse = [((common if common is not None else 0)
                       if row[i] or col[j] else c[i*n+j])
                      for i in range(n) for j in range(n)]
            for i, j in product(range(n), repeat=2):
                def difference(word):
                    return (word[i*n+j] - word[((i+1) % n)*n+j]
                            - word[i*n+(j+1) % n]
                            + word[((i+1) % n)*n+(j+1) % n])
                check(difference(c) == difference(sparse))
                count += 1
    print("torus readouts", count)


def letters():
    # Modulo the entire singleton or triangle letter, check all launch
    # pairs with a corner, two sites per arm, and no varying interior.
    count = 0
    for alphabet, modulus in [((0, 1), 3), ((0, 2, 5), 9)]:
        candidates = []
        for z, a, b, c, d in product(alphabet, repeat=5):
            if a == b and z != a or c == d and z != c:
                continue
            candidates.append((z, a, b, c, d))
        for u, v in product(candidates, repeat=2):
            z, a, b, c, d = [(x-y) % modulus for x, y in zip(u, v)]
            if a != b or c != d or z != (a+c) % modulus:
                continue
            left, right = u[1] == u[2], u[3] == u[4]
            check(left == (v[1] == v[2]))
            check(right == (v[3] == v[4]))
            check(u == v or (left != right and
                             (left and a != 0 or right and c != 0)))
            count += 1
    print("letter comparisons", count)


def trits():
    count = 0
    for r in range(1, 3**5):
        if r % 3:
            check(pow(r, 162, 3**5) == 1)
        if r % 9 == 0:
            continue
        a = int(r % 3 == 0)
        for b in range(3):
            groups = [((1+i*3**b)*r) % 3**(a+b+2) for i in range(8)]
            check(len(set(groups)) == 8)
            check(len({w % 3**(a+b) for w in groups}) == 1)
            count += 1
    seen = set()
    for x, y, z, w in product(range(3), repeat=4):
        key = ((x+z) % 3, (x+y) % 3, (x+2*y) % 3, (z-w) % 3)
        check(key not in seen)
        seen.add(key)
    print("axis tests", count, "invertible images", len(seen))


if __name__ == "__main__":
    certificate()
    letters()
    trits()
    grid_words()
