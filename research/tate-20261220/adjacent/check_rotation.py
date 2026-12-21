"""Exhaust the finite rational grid and the lifted rotation for n=1,...,9."""
import math


def odd(a):
    return a // (a & -a)


def land(a, n):
    for k in reversed(range(n)):
        a = odd(a + 3**k)
    return a


def orbit(a, budget):
    result = {a}
    for _ in range(budget):
        a = odd(3*a+1)
        if a in result:
            break
        result.add(a)
    return result


def check(n):
    d = 3**n
    short = [u for u in range(1, 2*d, 2) if u % 3]
    long = [u+2*d*r for r in range(4) for u in short]
    assert len(long) == 8*d//3
    ends = {a: land(a, n) for a in long + [u+8*d for u in short]}
    starts = {y: orbit(y, n) for y in set(ends.values())}
    diff = {a for a in long if ends[a] != ends[a+2*d]}
    miss = {a for a in long if starts[ends[a]].isdisjoint(starts[ends[a+2*d]])}
    assert miss <= diff
    rotation = {u: (4*u+d) % (2*d) for u in short}
    assert set(rotation.values()) == set(short)
    for u, v in rotation.items():
        h, rem = divmod(4*u+d-v, 2*d)
        assert rem == 0 and 0 <= h <= 4
        assert ends[4*u+d] == ends[u]
        if ends[u] != ends[v]:
            assert any(v+2*d*i in diff for i in range(h))
    for j in range(1, 1+math.isqrt(n)+2):
        scalar = pow(4, j, d)
        count = sum(ends[u] != ends[(scalar*u % d) + d*(1-(scalar*u % d)%2)]
                    for u in short)
        assert count <= j*len(diff)
    answer = len(long), len(diff), len(miss)
    if n == 9:
        assert answer == (52488, 35498, 3087)
    print(n, *answer)


if __name__ == "__main__":
    for depth in range(1, 10):
        check(depth)
