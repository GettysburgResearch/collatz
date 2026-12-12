"""Exact modular tests of TRIANGLE.md and small binary entropy comparisons.

The asymptotic bound uses the Subspace Theorem and cannot be certified by
testing finite lengths. The checks include finite collisions of the translation.
"""
from collections import defaultdict
from itertools import product
from math import log

from check_records import I, a, alpha


def run(x, n):
    q = d = 0
    y = x
    for i in range(n):
        if y % 2:
            d = 3*d + 2**i
            q += 1
            y = (3*y+1)//2
        else:
            y //= 2
    assert 2**n * y == 3**q * x + d
    return y, q, d


def inspect(length, fixed_len, j, m):
    p0, p, n, q = 2**fixed_len, 2**(fixed_len+length), 2**m, 3**j
    seen = defaultdict(list)
    pairs = 0
    for v in range(p):
        mid, _, _ = run(v, fixed_len)
        c, grade, _ = run(v, fixed_len+length)
        _, free_grade, d = run(mid, length)
        h = 3**grade
        u1 = pow(h, -1, n)*c % n
        u2 = pow(p, -1, q)*v % q
        trans = u1-u2
        key = (v % p0, free_grade, trans)
        for vt, ct, dt, u1t, u2t in seen[key]:
            diff = u1-u1t
            assert u2-u2t == diff
            k = (p*diff - (v-vt)) // q
            ell = (h*diff - (c-ct)) // n
            assert (p*diff - (v-vt)) == q*k
            assert k % p0 == 0 and abs(k) <= 2*p
            assert d-dt == h*q*(k//p0) - (p//p0)*n*ell != 0
            pairs += 1
        seen[key].append((v, c, d, u1, u2))
        for y in [0, 1, n+1, q*13-1, 10**60+v]:
            x = v+p*y
            end = c+h*y
            assert run(x, fixed_len+length)[0] == end
            z = pow(p, -1, q)*x % q
            r = pow(h, -1, n)*end % n
            wrap = (y+u2)//q
            assert (r-trans)%n == (z+q*wrap)%n
    return pairs


def entropy(counts):
    total = sum(counts)
    return sum(x/total*log(total/x) for x in counts if x)


def inspect_bits():
    """Check the bias bound on binary laws with small integral counts."""
    base = log(2)
    for c in product(range(7), repeat=4):
        n = sum(c)
        if not n:
            continue
        ht = entropy([c[0]+c[1], c[2]+c[3]])
        hs = entropy([c[0]+c[2], c[1]+c[3]])
        d = abs((c[0]+c[3]-c[1]-c[2])/n)
        g = 2*base-ht-hs
        assert 2*base-entropy(c) >= g+.5*max(0, d-g)**2-1e-12


def main():
    collisions = sum(inspect(i, f, j, m)
                     for i in range(3, 9) for f in range(3)
                     for j, m in [(2, 3), (3, 5), (5, 8)])
    assert collisions > 0
    print(f"Checked {collisions} finite translation collisions.")
    inspect_bits()
    d = 2*alpha-1-2*I(alpha)
    bound = a-I(alpha)-d*d/4
    assert bound.inside(".64919655", ".64919656")
    assert (bound/a).inside(".93659265", ".93659266")
    print("Critical exponent between 0.93659265 and 0.93659266.")


if __name__ == "__main__":
    main()
