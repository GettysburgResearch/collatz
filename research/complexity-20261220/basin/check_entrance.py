"""Finite, exact checks of ENTRANCE and PROFILE. Python 3.10+."""
from functools import lru_cache
from itertools import product
from random import Random

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def score(bits):
    ans = [0]
    for b in bits:
        ans.append(ans[-1]+22-35*b)
    return ans


def affine(bits):
    """T_word(x) = (a*x+c) / 2^len(bits)."""
    a, c = 1, 0
    for i, b in enumerate(bits):
        if b:
            a *= 3
            c = 3*c+(1 << i)
    return a, c


def inverse(bits, v):
    for b in reversed(bits):
        if b:
            if v % 3 != 2:
                return None
            v = (2*v-1)//3
        else:
            v *= 2
    return v


def legal_suffixes(bits, v, m, exact=False):
    a, c, p = 1, 0, 1
    for b in reversed(bits):
        p *= 2
        c = 2*c+b*a
        a *= 3**b
        if p*v <= a*m + exact*c:
            return False
    return True


@lru_cache(None)
def strict_weight(d, v):
    # Sum weights scaled by 2^d. Reduce endpoint modulo a common period.
    total = 0
    for bits in product((0, 1), repeat=d):
        h = score(bits)
        if d and max(h[:-1]) >= h[-1]:
            continue
        if inverse(bits, v) is not None:
            total += 3**sum(bits)
    return total


def compare(m, v, d):
    exact = simple = cut_total = first = 0
    for bits in product((0, 1), repeat=d):
        a, c = affine(bits)
        z, rem = divmod((v << d)-c, a)
        assert inverse(bits, v) == (None if rem else z)
        if rem:
            continue
        assert z > 0
        simple += a*legal_suffixes(bits, v, m)
        exact += a*legal_suffixes(bits, v, m, True)
        y, good = z, z > m
        for b in bits:
            assert b == y % 2
            y = step(y)
            good = good and y > m
        assert y == v and step(y) <= m
        first += a*good
    for j in range(d+1):
        for bits in product((0, 1), repeat=j):
            if max(score(bits)) > 0 or not legal_suffixes(bits, v, m):
                continue
            z = inverse(bits, v)
            if z is not None:
                cut_total += 3**sum(bits)*strict_weight(d-j, z % (3**(d-j)))
    assert first == exact <= simple == cut_total
    if simple > exact:
        assert any(0 < (v << l)-m*3**q <= d << l
                   for l in range(1, d+1) for q in range(l+1))
    return simple > exact


def ordinary(x, m):
    states = [x]
    while states[-1] > m:
        states.append(step(states[-1]))
    assert m < states[-2] <= 2*m and states[-2] == 2*states[-1]
    # Exclude the final halving and cut before the first maximum.
    h = score([v % 2 for v in states[:-2]])
    k = h.index(max(h))
    assert all(u < h[k] for u in h[:k])
    assert all(u <= h[k] for u in h[k:])
    if x % 2:
        y, z = states[-1], x
        while not y % 2:
            y //= 2
        while z > m:
            z = 3*z+1
            while not z % 2:
                z //= 2
        assert z == y
    return len(h)-1-k


def peaks(d):
    q = [0]
    for j in range(1, d+1):
        q.append(q[-1]+(3**(q[-1]+1) <= 1 << j))
    bits = tuple(q[i+1]-q[i] for i in reversed(range(d)))
    a, c = affine(bits)
    m = 1 << (d+6)
    # Choose an even v on the prescribed legal cylinder in [3M/2,2M].
    v0 = 3*m//2
    v = v0 + 2*((c*pow(1 << d, -1, a)-v0)*pow(2, -1, a) % a)
    assert v <= 2*m and inverse(bits, v)
    high = count = 0
    for j in range(1, d-1):
        t = 35*q[j]-22*j
        if t <= high:
            continue
        high = t
        count += 1
        w = bits[-j:]
        assert max(score(w)) == 0 and legal_suffixes(w, v, m, True)
        z = inverse(w, v)
        assert m < z <= 6*m and z % 3
        for b in w:
            assert z > m and z % 2 == b
            z = step(z)
        assert z == v
    assert count > 0
    return count


if __name__ == "__main__":
    rng = Random(20261220)
    checks = [compare(m, v, d) for m in (7, 20, 37)
              for v in range(m+1, 2*m+1) if not v % 2 for d in range(1, 12)]
    rests = [ordinary(rng.randrange(m+1, 1 << 30), m)
             for m in (50, 1000, 200000) for _ in range(1000)]
    print("Table comparisons", len(checks), "with boundary losses", sum(checks))
    print("Ordinary cuts", len(rests), "longest remaining word", max(rests))
    print("Balanced prefix highs", [peaks(d) for d in (128, 512, 1024, 2048)])
