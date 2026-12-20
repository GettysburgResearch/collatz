"""Exact small binary risks. These do not test the limiting Brownian input."""
from fractions import Fraction


def visit(x, n):
    for t in range(5*n+1):
        if x == 5:
            return 1
        x = (3*x + 1)//2 if x & 1 else x//2
    return 0


def check(n):
    m = 1 << n
    a = [visit(m+i, n) for i in range(m)]
    f = a[:]
    # Unnormalized Walsh coefficients.
    for j in range(n):
        d = 1 << j
        for i in range(m):
            if not i & d:
                f[i], f[i+d] = f[i]+f[i+d], f[i]-f[i+d]
    energy = [x*x for x in f]
    for j in range(n):
        d = 1 << j
        for i in range(m):
            if i & d:
                energy[i] += energy[i-d]
    assert energy[-1] == m*sum(a)
    s = n//2
    masks = [i for i in range(m) if i.bit_count() == s]
    best = max(masks, key=energy.__getitem__)
    high = (m-1) ^ ((1 << (n-s))-1)
    low = (1 << s)-1
    for mask in (best, high, low):
        counts = {}
        for i, bit in enumerate(a):
            counts[i & mask] = counts.get(i & mask, 0)+bit
        assert (1 << s)*sum(x*x for x in counts.values()) == energy[mask]
    print(n, len(masks), *(str(Fraction(energy[-1]-energy[mask], m*m))
                          for mask in (best, high, low)))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print("bits masks optimum high low")
    for n in (6, 8, 10, 12, 14, 16):
        check(n)
