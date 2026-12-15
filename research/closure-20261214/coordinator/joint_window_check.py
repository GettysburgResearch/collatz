"""Elementary finite checks for JOINT_WINDOW. No asymptotic inputs tested."""
from fractions import Fraction
from itertools import product


def step(x, n):
    q, scores = 0, [0]
    for _ in range(n):
        e = x % 2
        q += e
        x = (3**e*x + e)//2
        scores.append(scores[-1]+22-35*e)
    return q, x, scores


def means():
    total = 0
    for l, J in product(range(4), range(3)):
        depth = max(l, J)
        target = [0]*3**l
        for z in range(3**depth):
            target[z % 3**l] += (z % 3**J+1)**2
        for m in range(6):
            for u in product(range(2), repeat=m):
                r = sum(u)
                actual = [0]*3**l
                for x in range(3**(r+depth)):
                    for e in u:
                        if (2*x-e) % 3**e:
                            break
                        x = (2*x-e)//3**e
                    else:
                        actual[x % 3**l] += (x % 3**J+1)**2
                assert target == actual
                total += 1
    return total


def labels():
    total = 0
    for j, h, d in product(range(1, 7), range(1, 4), (1, 3, 6)):
        for x in range(1, 401):
            g, p, _ = step(x, j)
            q, y, _ = step(x, j+h+d)
            for k in range(max(g-2, 0), g+1):
                L = Fraction(2**j, 3**k)
                B = x//L
                e, offset = g-k, p-3**(g-k)*B
                assert offset >= 0
                w, b0 = divmod(B, 2**h)
                add, intercept, _ = step(3**e*b0+offset, h)
                G = e+add
                grade, p2, _ = step(x, j+h)
                assert (grade, p2) == (k+G, 3**G*w+intercept)
                left, y2, _ = step(p2, d)
                assert (y2, left) == (y, q-k-G)
                R = Fraction(2**(j+h+d), 3**q)
                assert L * Fraction(2**d, 3**left) / R / 3**G == Fraction(1, 2**h)
                total += 1
    return total


def strict_tests():
    total = 0
    for d in range(4, 14):
        for x in range(1, 2**d+1):
            _, _, scores = step(x, d)
            for j in range(1, d):
                if 22*j < scores[-1]:
                    assert (max(scores[:-1]) < scores[-1]) == (max(scores[j:-1]) < scores[-1])
                    total += 1
    return total


if __name__ == "__main__":
    print("class vectors", means(), "labels", labels(), "score cuts", strict_tests())

