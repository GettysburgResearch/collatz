"""Finite arithmetic checks for WAIT and the general cumulative clocks.
No simulation is used. The asymptotic estimates require the written proofs.
"""
from argparse import ArgumentParser
from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction
from itertools import combinations


def order(a, prime):
    assert a
    b = Fraction(a)
    n = 0
    p, q = b.numerator, b.denominator
    while p % prime == 0:
        n += 1
        p //= prime
    while q % prime == 0:
        n -= 1
        q //= prime
    return n


def row(x, cap):
    return tuple(e for e in range(1, cap+1) if (2**e*x-1) % 9 in (3, 6))


def decode(c, s, t):
    labels = []
    for i in range(t-1, 0, -1):
        e = order(c-3**i, 2)
        assert e > 0
        c = (c-3**i)//2**e
        labels.append(e)
        s -= e
    assert c == 1 and s > 0
    return (s, *reversed(labels))


@dataclass(frozen=True)
class Path:
    x: int
    s: int = 0
    c: int = 0
    decisions: int = 0
    w: tuple = ()


def check(root, depth, cap):
    paths = [Path(root)]
    pairs = counts = pads = 0
    deep = defaultdict(set)
    for i in range(depth):
        nxt = []
        for source in paths:
            labels = row(source.x, cap)
            if cap == 5 and len(labels) == 1:
                assert labels[0] in (2, 4)
                if labels[0] == 4:
                    assert order(13*source.x-1, 3) >= 2
                else:
                    assert ((4*source.x-1)//3) % 3 == 2
            for e in labels:
                y = (2**e*source.x-1)//3
                w = source.w+(e,)
                s = source.s+e
                c = 2**e*source.c+3**i
                decisions = source.decisions+(len(labels) == 2)
                assert y*3**(i+1) == 2**s*root-c
                assert decode(c, s, i+1) == w
                assert 3*(13*y-1) == 2**e*(13*source.x-1)+2**e-16
                if cap == 5:
                    assert sum(label != 4 for label in w) <= 2*decisions+1
                    d = order(13*y-1, 3)
                    if d >= 3 and len(labels) == 2:
                        z = y
                        for j in range(1, d//3+1):
                            assert row(z, cap) == (4,)
                            z = (16*z-1)//3
                            assert order(13*z-1, 3) == d-j
                            padded = w+(4,)*j
                            assert padded not in deep[i+j+1]
                            deep[i+j+1].add(padded)
                            pads += 1
                nxt.append(Path(y, s, c, decisions, w))
                counts += 1
        paths = nxt
        # Adjacent paths plus a deterministic selection across the tree.
        for left, right in combinations(paths[::max(1, len(paths)//20)], 2):
            raw = shifted = Fraction(0)
            diff = 0
            for e, g in zip(left.w, right.w):
                diff += e-g
                scale = Fraction(2)**diff
                raw = (2**e*raw-1+scale)/3
                shifted = (2**e*shifted+2**e-16-scale*(2**g-16))/3
                assert raw.denominator % 3 and shifted.denominator % 3
            assert raw == left.x-scale*right.x and raw
            assert shifted == 13*left.x-1-scale*(13*right.x-1)
            if left.s == right.s:
                assert left.c != right.c and shifted
            pairs += 1
    return counts, pairs, pads


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--depth", type=int, default=9)
    args = parser.parse_args()
    for cap in (5, 6):
        runs = [check(root, args.depth, cap)
                for root in (1, 7, 25, 85, 673, 5041, 18169, 1234567891)]
        print("cap", cap, "prefixes, pairs, padded words",
              tuple(sum(items) for items in zip(*runs)))
