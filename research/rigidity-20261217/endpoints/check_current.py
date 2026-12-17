"""Check exact finite inverse-tree identities on positive 3x+c examples."""
from collections import defaultdict
from fractions import Fraction


def advance(x, c):
    return (3 * x + c) // 2 if x % 2 else x // 2


def walk(x, c, n):
    out = []
    for _ in range(n):
        out.append(x)
        x = advance(x, c)
    return out, x


def check_tree(z, c, depth=9):
    rows = {0: {z}}
    for t in range(depth):
        extended = defaultdict(set)
        for grade, starts in rows.items():
            for x in starts:
                extended[grade].add(2*x)
                if 2*x > c and (2*x-c) % 3 == 0:
                    extended[grade+1].add((2*x-c)//3)
        for exponent in (2, 3, 7):
            for k in range(t+2):
                R = Fraction((2**(t+1))*z, 3**k)
                direct = Fraction(0)
                for x in extended[k]:
                    path, endpoint = walk(x, c, t+1)
                    assert endpoint == z and sum(a % 2 for a in path) == k
                    if k:
                        assert R-x >= Fraction(c, 3)
                    direct += (x/R)**exponent / x
                transfer = Fraction(0)
                for x in rows.get(k, ()):
                    transfer += (x/(R/2))**exponent / (2*x)
                for x in rows.get(k-1, ()):
                    s = (x/(3*R/2))**exponent / (2*x)
                    transfer += s
                    if 2*x > c and (2*x-c) % 3 == 0:
                        transfer += s*(3*Fraction(2*x-c, 2*x)**(exponent-1)-1)
                    else:
                        transfer -= s
                assert direct == transfer
        rows = extended


if __name__ == "__main__":
    for cycle in ([1, 4, 2], [19, 31, 49, 76, 38]):
        assert walk(cycle[0], 5, len(cycle)) == (cycle, cycle[0])
    for c in (1, 5, 7, 11, 13):
        for z in range(1, 41):
            check_tree(z, c)
    print("200 exact trees through depth 9 and both 3x+5 cycles passed")
