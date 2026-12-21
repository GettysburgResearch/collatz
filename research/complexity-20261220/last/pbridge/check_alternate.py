"""Finite certificate and ordinary replay for ALTERNATE.md. Run with assertions."""
from functools import lru_cache

def T(x):
    return (3*x + 1)//2 if x & 1 else x//2

def odd_positions(c, d):
    """Greedy weighted-sum test at exactly d terms."""
    out = []
    for i in reversed(range(d)):
        if c <= 0:
            return None
        lsb = c & -c
        j = lsb.bit_length()-1
        assert not out or out[-1] < j
        out.append(j)
        c -= lsb * 3**i
    return out if not c else None

@lru_cache(None)
def excess(x):
    start = x
    q = 0
    for j in range(10001):
        if x == 1:
            return 2*q-j
        q += x & 1
        x = T(x)
    raise AssertionError(('did not reach 1 under cap', start))

def leaves(j, a, d):
    """Generate numerators of candidate words. Final letter is 1."""
    bound = (a << j) + 3**d - 2**d - 1
    def rec(k, r, c):
        # positions 0 through k-1 are available to r low terms
        if r > k:
            return
        upper = c + 3**(d-r) * ((3**r-2**r) << (k-r))
        if upper < bound:
            return
        if not r:
            yield c
            return
        yield from rec(k-1, r-1, c + (3**(d-r) << (k-1)))
        yield from rec(k-1, r, c)
    yield from rec(j-1, d-1, 1 << (j-1))

def exhaustive():
    pairs, total = 0, 0
    for d in range(1, 26):
        for a in range(1, (3**d >> d)+1):
            j = excess(a)
            if j <= d:
                continue
            pairs += 1
            for c in leaves(j, a, d):
                bits = odd_positions(c, d)
                assert bits and bits[-1] == j-1
                delta = c + 1 - (a << j)
                assert delta >= 3**d - 2**d
                assert odd_positions(delta, d) is None, (a, j, d, delta)
                total += 1
    print("d <= 25:", pairs, "pairs,", total, "unpruned leaves,", excess.cache_info().currsize, "integer walks")

def launch(x, t, y, q, shift):
    """Use §1 with a shorter ascent sufficient to replay the two false matches."""
    m = 10*(t + x.bit_length() + y.bit_length() + 1)
    h = m if shift is not None else 0
    N = 10*(m + t + x.bit_length() + y.bit_length() + 1)
    for a in range(N, N+5):
        A = 3**a
        b = A.bit_length()
        if 7*(1 << b) <= 10*A and 20*A <= 19*(1 << b):
            break
    else:
        raise AssertionError("rotation failed")
    r = a-q-h
    L = b-r-t
    low, high = 1 << t, 1 << L
    u = (x+1)*pow(3, -r, low) % low or low
    j0 = (pow(3, r, low*high)*u-1-x)//low
    v = 0 if not h else ((1 - pow(4,m,high)*pow(3,-m,high)) << shift)
    K = high + ((v-y-3**q*j0)*pow(3, -q-r, high)) % high
    X = ((u + low*K) << r)-1
    assert X.bit_length() == b+1
    return X, r, L, m

def replay():
    d, j, a, c = 26, 32, 35497, 162675118045760
    assert excess(a) == j
    delta = c + 1 - (a << j)
    assert delta == 10216663939649
    assert odd_positions(c,d)[-1] == j-1 and odd_positions(delta,d)
    y, x = 3**d + delta, 1 << d
    assert y % 3
    for shift in [None, 0]:
        X, r, L, m = launch(x, d, y, d, shift)
        # Batch the pure ascent and the final halvings.
        assert (X+1) % (1 << r) == 0
        S = 3**r*((X+1) >> r)-1
        for _ in range(d):
            assert not S & 1
            S >>= 1
        used = 0
        for _ in range(2*m):
            used += S & 1
            S = T(S)
        assert used == d + (0 if shift is None else m)
        left = L-2*m
        assert S and (S & -S).bit_length() > left
        assert 0 < S >> left < X
        print("Spurious YES, shift", shift, "bit length", X.bit_length())

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Assertions must be active")
    exhaustive()
    replay()
