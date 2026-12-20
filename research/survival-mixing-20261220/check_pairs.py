"""Exact finite diagnostics for PAIRS. No assertion about an infinite orbit."""
from functools import lru_cache
from fractions import Fraction
from collections import Counter


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def walk(x, m):
    count = 0
    for i in range(m):
        count += x % 2
        x = step(x)
    return x, count


def least(y, m):
    # Entire inverse tree through m shortcut steps.
    ans = y
    layer = [y]
    for _ in range(m):
        layer = [2*z for z in layer]+[(2*z-1)//3 for z in layer if z % 3 == 2]
        ans = min(ans, min(layer))
    return ans


def predecessor(v):
    for b in range(1, 5):
        z = (v << b)-1
        if z % 3 == 0 and z % 9:
            return z//3, b
    raise AssertionError


def winner(v, l):
    # Independent finite update of PR 251, Winner pairs §1.
    y, A = v, 0
    for j in range(l):
        for d in range(min(y.bit_length()-1, A-j-1), 0, -1):
            z, rem = divmod(y >> d, 3)
            if rem == 0 and z % 2 and z % 3 and walk(z, A-d) == (v, j+1):
                y, A = z, A-d
                break
        else:
            y, b = predecessor(y)
            A += b
        assert walk(y, A) == (v, j+1)
    return y, A


@lru_cache(None)
def intercept(v, l):
    # Small-depth direct maximizing recursion over all relevant unit gaps.
    if not l:
        return Fraction(0)
    vals = []
    for b in range(1, 3*l+2):
        u = (v << b)-1
        if u % 3 == 0 and u % 9:
            vals.append((1+3*intercept(u//3, l-1))/(1 << b))
    return max(vals)


def check_optimizer():
    total = 0
    for v in range(1, 100, 2):
        if v % 3:
            for l in range(6):
                y, A = winner(v, l)
                assert intercept(v, l) == v-Fraction(y * 3**l, 1 << A)
                total += 1
    assert winner(19, 4) == (59, 8)
    return total


def check(r, m, limit):
    counts = Counter()
    examples = {}
    for u in range(3, limit+1, 3):
        x = (u << r)-1
        a = 3**r*u-1
        Y, q = walk(a, m)
        if not Y % 2:
            continue
        h = max(i for i in range(r+1)
                if walk(3**(r-i)*u-1, m) == (Y, q+i))
        R = r-h
        y = (u << R)-1
        if y % 9 != 5 or R < 2:
            continue
        B = least(Y, m)
        # The exact inequalities used by §§2–3 in place of the
        # asymptotic sufficient bound with zeta = 1/100.
        if B <= y or B < m or (B+m*(3**R*u))*3**R >= 4**R*B:
            continue
        l = r+q
        assert walk(y, R+m) == (Y, l)
        assert winner(Y, l) == (y, R+m)
        P, b = predecessor(y)
        assert b == 3 and P > y
        assert winner(Y, l+1) == (P, R+m+3)
        yy = y
        for _ in range(R+m):
            yy = step(yy)
            assert yy > y
        counts[h] += 1
        examples.setdefault(h, (u, y, P, B, Y, l))
    print("r", r, "m", m, "by deletion", sorted(counts.items()))
    if examples:
        print("largest deletion example (u,y,P,B,Y,depth)", examples[max(examples)])
    return counts


if __name__ == "__main__":
    print("small-depth optimizer comparisons", check_optimizer())
    cnt = check(22, 28, 300) + check(32, 18, 3000) + check(40, 24, 3000)
    assert cnt[0] and max(cnt) >= 1

