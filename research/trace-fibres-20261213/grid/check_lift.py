"""Check the exact lift against direct iteration and all fixed states against words."""
from collections import Counter
from math import gcd


def walk(x, d, n):
    grade = 0
    for _ in range(n):
        b = x & 1
        grade += b
        x = (3*x+d)//2 if b else x//2
    return grade, x


def fixed(n, k, d):
    # Bound the initial numerator by the maximal intercept with k ones.
    # The largest word constant is obtained by the k final odd letters.
    cap = d * (3**k-2**k) * 2**(n-k) // (2**n-3**k)
    return {x for x in range(1, cap+1) if walk(x, d, n) == (k, x)}


def words(n, k, d):
    D = 2**n-3**k
    out = []
    for w in range(2**n):
        if w.bit_count() != k:
            continue
        C = 0
        for j in range(n):
            if w >> j & 1:
                C = 3*C + 2**j
        if (d*C) % D == 0:
            out.append(d*C//D)
    assert len(out) == len(set(out))
    return set(out)


def check():
    counts = Counter()
    for n in range(2, 10):
        for k in range(1, n):
            D = 2**n-3**k
            if D < 1:
                continue
            for d in range(1, D+1):
                if D % d:
                    continue
                a, b = fixed(n, k, d), words(n, k, d)
                assert a == b
                counts["cases"] += 1
                counts["fixed"] += len(a)
                counts["exact"] += sum(gcd(x, d) == 1 for x in a)
                for u in range(d):
                    for i in range(-2, 3):
                        for r in range(4):
                            x = u*pow(3, i, d) % d + d*r
                            j, s = i, r
                            for _ in range(3):
                                start = x
                                q, x = walk(x, d, n)
                                nj, ns = j+q-k, x//d
                                assert x == u*pow(3, nj, d) % d + d*ns
                                assert ((j, s) == (nj, ns)) == (start in a)
                                j, s = nj, ns
                                counts["steps"] += 1
    print(dict(counts))


if __name__ == "__main__":
    check()
