"""Exact small tests of the monotone range construction."""
from functools import lru_cache


def run(x, n):
    count = 0
    for _ in range(n):
        count += x % 2
        x = (3*x+1)//2 if x % 2 else x//2
    return x, count


def observation(x):
    n = 4*x.bit_length()//5
    return x + int(run(x, n)[0] >= (1 << n))


@lru_cache(None)
def params(s, r):
    L = 4*(s+1)
    N = L
    while 3**((N-L)//2+r) < 2 << (3*N//4):
        N += 4
    m, b = N-L, N//4+L
    assert N >= 3*L+4 and 4*3**(m//2+r) < 9 << (3*N//4)
    return L, N, m, b, pow(3**(m//2), -1, 1 << L)


def query(z, s, r):
    L, N, m, b, inv = params(s, r)
    lo = 3 << (b-2)
    y = lo + (((z << (L-s))-1)*inv-lo) % (1 << L)
    h = 1+(y << m)
    assert y < 7 << (b-3)
    assert h.bit_length() == (h-1).bit_length() == 5*N//4
    assert observation(h-1) == h-1
    endpoint = run(h, N)[0]
    count = run(z, s)[1]
    assert (endpoint.bit_length() == N+1) == (count == r)
    assert 16*endpoint < 11 << N or 2*endpoint >= 3 << N
    if r == 1:
        lower = 1 << (endpoint.bit_length()-1)
        candidates = [q for q in range(s+1)
                      if (3**(m//2+q)*y < (2*lower << L) and
                          3**(m//2+q)*y + (1 << (N+L-5)) >= lower << L)]
        assert candidates == [count]
    return endpoint < (1 << N)


if __name__ == "__main__":
    total = 0
    for s in range(1, 10):
        for z in range(1, (1 << s)+1):
            q = run(z, s)[1]
            for r in range(1, s+1):
                assert query(z, s, r) == (q < r)
                total += 1
    print(f"Verified {total} threshold queries, all residues through s = 9.")
