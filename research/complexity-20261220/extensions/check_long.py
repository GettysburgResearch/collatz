"""Finite checks for LONG.md. No switch compiler or asymptotic sieve assumed."""
from itertools import product
from math import gcd

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def d(k):
    assert k > 0 and k % 2 == 0
    return (1 << k) - 3**(k//2)


def marked(m):
    slots = list(range(m))
    for i in range(m-1):
        slots[i], slots[i+1] = slots[i+1], slots[i]
    j = 0
    seen = set()
    while j not in seen:
        seen.add(j)
        j = slots.index(j)
    assert len(seen) == m and j == 0


def split(h, ell):
    small, large = d(h), d(h*ell)
    assert large % small == 0
    r = (1 << h)*pow(3**(h//2), -1, large) % large
    assert (r-1) % small == 0 and pow(r, ell, large) == 1
    primes = []
    part, p = large, 2
    while p*p <= part:
        if part % p == 0:
            primes.append(p)
            while part % p == 0:
                part //= p
        p += 1
    if part > 1:
        primes.append(part)
    new = sorted(p for p in primes if small % p)
    for i, p in enumerate(new, 1):
        assert p % ell == 1 and p > i*ell
        assert len({pow(r, j, p) for j in range(ell)}) == ell
    counts = 0
    sums = []
    for bits in product((0, 1), repeat=ell):
        value = sum(pow(r, j, large)*b for j, b in enumerate(bits))
        assert (value-sum(bits)) % small == 0
        sums.append(value)
    for a, gamma in product(range(-4, 6), (1, 2, 3, -8)):
        successes = 0
        for value in sums:
            y = a+gamma*value
            good = gcd(y, small) == 1 and all(y % p for p in new)
            assert (gcd(y, large) == 1) == good
            successes += good
        counts += successes
    return len(new), counts


if __name__ == "__main__":
    for m in range(2, 101):
        marked(m)
    for a, b in product(range(2, 101, 2), repeat=2):
        assert gcd(d(a), d(b)) == d(gcd(a, b))
    results = [split(h, ell) for h, ell in product((4, 6, 8), (3, 5, 7))]
    print("Marked cycles", 99, "gcd checks", 2500, "new prime checks",
          sum(i for i, _ in results), "primitive samples", sum(j for _, j in results))
