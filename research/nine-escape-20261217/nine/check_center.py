"""Exact finite checks for CENTER.md. These are not limit estimates."""
from collections import Counter
from itertools import product
from math import isqrt

from check_transfer import require, shortcut


def check_crossings():
    """For each short word, test four final overshoots, including boundaries.

    Instead of discretizing log overshoots, compare their exponentials
    to the reversed partial products 2^i/3^q by cross multiplication.
    """
    checked = 0
    for n in range(1, 14):
        for word in product((0, 1), repeat=n):
            q = [0]
            for bit in word:
                q.append(q[-1] + bit)
            for overshoot_num, overshoot_den in ((1, 1), (4, 3), (16, 9), (2, 1)):
                # A first crossing requires every earlier scale strictly
                # above the threshold equal to terminal scale times overshoot.
                forward = all(
                    (3**q[i] << n) * overshoot_den >
                    (3**q[-1] << i) * overshoot_num
                    for i in range(n)
                )
                rev = 0
                backward = True
                for i, bit in enumerate(reversed(word), 1):
                    rev += bit
                    if (overshoot_den << i) <= overshoot_num * 3**rev:
                        backward = False
                        break
                require(forward == backward, word, overshoot_num, overshoot_den)
                checked += 1
    return checked


def check_age_filter():
    # The very large band is represented by exact powers. No launch
    # at the initial scale is iterated or assumed to reach the cycle.
    n = 4096
    N = isqrt((1 << (2*n)) // 3**n) + 1
    require((1 << (2*n)) <= N*N * 3**n < (1 << (2*n+2)) // 3, N)
    k = n//2 - 200
    checked = 0
    for z in range(1, 129):
        v = z
        q = k
        den = 1 << n
        num = N * 3**q
        hits = Counter()
        for s in range(n+1):
            if 0 <= q <= n-s and num <= z*den and 3*z*den < 4*num:
                require(v in (1, 2), z, s, q, v)
                hits[s % 2, v] += 1
            if q == 0:
                break
            den //= 2
            if v % 2:
                q -= 1
                require(num % 3 == 0, z, s)
                num //= 3
            v = shortcut(v)
        require(sum(hits.values()) == 2, z, hits)
        require({v for _, v in hits} == {1, 2}, z, hits)
        require({r for r, _ in hits} == {0, 1}, z, hits)
        checked += 1
    return checked


def check_stationary():
    weights = dict(zip((1, 2, 4, 5, 7, 8), (8, 16, 11, 4, 2, 22)))
    pushed = Counter()
    for z, w in weights.items():
        pushed[z * 5 % 9] += w
        pushed[(3*z+1) * 5 % 9] += w
    require(sum(weights.values()) == 63)
    require(pushed == Counter({z: 2*w for z, w in weights.items()}))
    return len(weights)


if __name__ == "__main__":
    print("First crossing tests", check_crossings())
    print("Complete two-age filters", check_age_filter())
    print("Balanced unit weights", check_stationary())
