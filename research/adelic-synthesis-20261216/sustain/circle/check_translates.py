"""Finite exact tests for TRANSLATES.md. No cycle exclusion by enumeration."""

from itertools import combinations, product
from math import gcd, prod


def word_and_offsets(primes):
    bits, offsets = [], []
    for s in range(prod(primes)):
        f = [int(s % p == 0) for p in primes]
        block = [a for u in f for a in (u, 1 - u)] + [1, 1]
        P = 0
        for i, u in enumerate(block):
            P = 3**u * P + u * 2**i
        assert P == sum(c * (2 - u) for c, u in zip((81, 108, 144), f)) + 320
        bits.extend(block)
        offsets.append(P)
    return bits, offsets


def mixed(values, steps):
    for h in steps:
        values = [b - a for a, b in zip(values, values[h:] + values[:h])]
    return values


def check(primes):
    bits, offsets = word_and_offsets(primes)
    M = len(bits)
    L = len(offsets)
    assert M == 8 * L
    for p in (2,) + primes:
        h = M // p
        assert bits != bits[h:] + bits[:h]
    D = 256**L - 243**L
    assert gcd(D, 6) == 1
    a = 0
    for j, P in enumerate(offsets):
        a = 243 * a + 256**j * P
    nums = []
    for u in bits:
        assert a % 2 == u
        nums.append(a)
        a, remainder = divmod(3**u * a + D * u, 2)
        assert not remainder
    assert a == nums[0] and min(nums) > D and len(set(nums)) == M
    assert all(n % D for n in nums)
    assert min(offsets) * D <= 13 * min(nums[::8])
    assert max(offsets) * D >= 13 * max(nums[::8])
    assert max(offsets) - min(offsets) == 333 < 26 * 13
    steps = [M // p for p in primes]
    assert not any(mixed(nums, steps))
    defects = [u * (2 * n + D) for n, u in zip(nums, bits)]
    assert not any(mixed(defects, steps))
    for pair in combinations(steps, 2):
        assert any(mixed(nums, pair))
    print(primes, "period", M, "distinct positive rationals, triple absent, all pairs present")


def check_faces():
    cases = 0
    for c in product(range(5), repeat=3):
        if all((a + b) % 4 == 0 for a, b in combinations(c, 2)):
            assert all(a % 2 == 0 for a in c)
            cases += 1
    assert cases == 9
    vertices = list(product((0, 1), repeat=3))
    for u in product((0, 1), repeat=8):
        if any(sum(u[j] for j, v in enumerate(vertices) if v[d] == b) % 2
               for d in range(3) for b in (0, 1)):
            continue
        values = dict(zip(vertices, u))
        e = [values[tuple(int(d == k) for d in range(3))] ^ u[0] for k in range(3)]
        assert all((u[0] + sum(a * b for a, b in zip(e, v))) % 2 == values[v]
                   for v in vertices)
        if all(e):
            assert len({sum(v) % 2 for v in vertices if values[v]}) == 1


if __name__ == "__main__":
    check_faces()
    check((3, 5, 7))
    check((5, 7, 11))
