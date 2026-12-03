"""Directed rational entropy and small-graph checks for the binary B4 bound."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "cycles"))
from check_isolated_ones import log_bounds, require


def log2_bounds(n):
    exponent = n.bit_length()-1
    lo, hi = log_bounds(F(n, 1 << exponent))
    lo2, hi2 = log_bounds(F(2))
    return exponent+lo/hi2, exponent+hi/lo2


def entropy(parts):
    total = sum(parts)
    lo, hi = log2_bounds(total)
    for count in parts:
        lower, upper = log2_bounds(count)
        lo -= F(count, total)*upper
        hi -= F(count, total)*lower
    return lo, hi


def counts():
    # Every pair of distinct bit strings in this small B4 code forms a Sidon pair.
    code = {(0,0), (1,0), (0,1)}
    side = list(product(range(3), repeat=2))
    graph = {u: [(v, tuple(y-x for x,y in zip(u,v))) for v in side
                 if tuple(y-x for x,y in zip(u,v)) in code] for u in side}
    for start in side:
        layer = [(start, ())]
        for step in range(4):
            later = []
            for node, colors in layer:
                exits = graph[node] if step % 2 == 0 else [
                    (u, c) for u in side for v,c in graph[u] if v == node]
                for final, color in exits:
                    if color not in colors:
                        later.append((final, colors+(color,)))
            layer = later
        require(all(n <= 4 for n in Counter(end for end,_ in layer).values()),
                "rainbow walks with the same endpoints")
    # Exercise nonempty four-color walks on the B4 simplex in four coordinates.
    simplex = [(0,0,0)] + [tuple(int(i==j) for i in range(3)) for j in range(3)]
    counts = Counter(tuple(a-b+c-d for a,b,c,d in zip(*perm))
                     for perm in product(simplex, repeat=4) if len(set(perm))==4)
    require(max(counts.values())==4, "four ordered choices are attained")


if __name__ == "__main__":
    rows = (1, 6, 30, 30, 6, 1)
    small = (7, 60, 7)
    large = (1, 36, 36, 1)
    lo, hi = entropy(rows)
    qlo, qhi = entropy(small)
    plo, phi = entropy(large)
    require(qhi < plo and phi < F(3,2)*qlo, "which finite graph bound dominates")
    require(1 + F(3,4)*qhi + F(1,2)*phi - lo < F(44464,100000),
            "finite B4 path exponent")
    triangle = [(0,0), (1,0), (0,1)]
    leaves = {tuple(a-b for a,b in zip(y,v)) for y,v in product(triangle, repeat=2) if y!=v}
    require(len(leaves)==6, "six simplex leaf vectors")
    edge_entropy = entropy((10,10,10,1,1,1,1,1,1))[0]
    left_lo,left_hi = entropy((30,1,1,1,1,1,1))
    right_lo,right_hi = log2_bounds(3)
    require(left_hi < right_lo and right_hi < F(3,2)*left_lo, "triangular graph sides")
    require(F(3,2)*right_hi+F(3,4)*left_hi-edge_entropy < F(78644,100000),
            "finite B4 path rate per triangular coordinate")
    alpha_lo = log2_bounds(3)[0]-1
    alpha_hi = log2_bounds(3)[1]-1
    eta_hi = log2_bounds(167)[1]-log2_bounds(100)[0]
    physical = F(44464,100000)*eta_hi-F(10284,100000)*(eta_hi-alpha_hi)
    require(physical/log2_bounds(3)[0] < F(1,1)/F(50564,10000), "coding room at R=3.34")
    counts()
    print("B4 rates below 0.44464 per bit and 0.78644 per native triangle")
