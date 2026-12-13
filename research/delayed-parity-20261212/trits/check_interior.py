"""Exact finite bounds on heights and the class-order implication."""

from collections import defaultdict
from fractions import Fraction
from itertools import product


def require(ok):
    if not ok:
        raise AssertionError("interior control failed")


def trit():
    weights, monotonic = 0, 0
    grades = {0: {-1: {0}}}
    for j in range(1, 12):
        current = defaultdict(set)
        for u, q_list in grades[j-1].items():
            for b in (0, 1):
                v = 3**b * u + b*2**(j-1)
                current[v].update(q + b for q in q_list)
        grades[j] = current
        for v, q_list in current.items():
            c = j if not v else min(j, (v & -v).bit_length() - 1)
            require({q-c for q in q_list} == grades[j-c][v >> c])
            for z in (Fraction(51, 100), Fraction(1, 3)):
                weight = sum(z**(j-q) for q in q_list)
                top = z**(j-max(q_list))
                require(top <= weight <= top / (1-z))
                weights += 1
    for w in product((0, 1), repeat=11):
        u, q, last = 2, 0, -12
        for i, b in enumerate(w):
            u = 3**b * u + b*2**i
            q += b
            if u in grades[i+1]:
                now = max(grades[i+1][u]) - q
                require(now >= last)
                last = now
                monotonic += 1
            else:
                require(last == -12)
    return weights, monotonic


def order():
    cases = implications = 0
    n, cut = 9, 1
    for z in range(2**n):
        arms = {}
        for b, d in product(range(-2, 3), range(-n, n+1)):
            x = b + pow(3, d, 2**n) * z
            q = 0
            u = b
            for j in range(n):
                bit = x % 2
                x = (3**bit * x + bit) // 2
                u = 3**bit * u + bit * 2**j
                q += bit
                if j+1 == cut:
                    earlier = d + q
            arms[b, d] = earlier, d + q, u
        g, u = arms[1, 0][1:]
        fused = [d for (b, d), obs in arms.items() if obs[1:] == (g, u)]
        for (b, d), (grade, later, output) in arms.items():
            if min(fused) + cut < d < max(fused) - cut:
                cases += 1
                require(any(v[0] < grade and v[1:] == (g, u) for v in arms.values()))
                require(any(v[0] > grade and v[1:] == (g, u) for v in arms.values()))
                if later < g:
                    require(any(v[0] < grade and v[1] > later for v in arms.values()))
                elif later > g:
                    require(any(v[0] > grade and v[1] < later for v in arms.values()))
                elif output == u:
                    implications += 1
                else:
                    # A final grade tie with distinct classes.
                    require(len({v[2] for v in arms.values() if v[1] == g}) > 1)
    return cases, implications


def threshold():
    cases = 0
    for r in range(1, 11):
        for z in range(2**r):
            b = 2**r - z
            x = (z+b) // 2**r
            left, right = z+b, z+b-1
            for _ in range(r):
                require(left % 2 == 0 and right % 2 == 1)
                left, right = left//2, (3*right+1)//2
            require((left, right) == (x, 3**r*x-1))
            cases += 1
    return cases


if __name__ == "__main__":
    print("threshold prefix tests", threshold())
    print("interior heights and increments", trit(), "order tests", order())
