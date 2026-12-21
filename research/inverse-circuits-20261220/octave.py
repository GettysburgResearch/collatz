"""Finite identities for OCTAVE.md. Only integer arithmetic is used.

Every 'eventual' label below is obtained by following the tested integer
to 1 and checking the cycle. There is no extrapolation to other starts.
"""
from functools import lru_cache


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


@lru_cache(maxsize=None)
def trace(x):
    if x == 1:
        return (1, 2)
    return (x,) + trace(step(x))


def visit(x, b):
    a = trace(x)
    return a.index(b) if b in a else None


def cls(x, s):
    q = 0
    for _ in range(s):
        q += x % 2
        x = step(x)
    return x, q


def test_window(n, u, den, r, h, b):
    """U = u/den. Check the exact common clocks and excess inequality."""
    N, d = n//2, 5*n
    assert (den << n) <= u < (den << (n+1))
    p, C, late, events = [], [], [], []
    for i in range(h*r+1):
        a = 3**i*u
        k = (a//den).bit_length()-1-n
        assert 0 <= k <= N
        x = a//(den << k)
        p.append(k)
        rows, own, hits = [], [], []
        for z in (x, x+1):
            y, q = cls(z, N-k)
            rows.append((y, q+i))
            own.append(cls(z, N))
            t = visit(z, b)
            assert t is None or t > N
            hits.append(t)
            # A common-date hit is given by the aligned state's own clock.
            assert t is None and visit(y, b) is None or t+k == N+visit(y, b)
            # Truncating to N low integer bits and the fraction preserves
            # intercepts, parities and fusion tests.
            small = (3**i*(u % (den << N)))//(den << k)
            yc, qc = cls(small+z-x, N-k)
            assert q == qc and y-yc == 3**(i+q)*(u//(den << N))
        C.append(rows)
        late.append(hits[0])
        events.append(own[0] != own[1] and any(
            t is not None and t > d for t in hits))
    F = Z = 0
    for j in range(h):
        block = C[j*r:(j+1)*r+1]
        F += len({c for pair in block for c in pair})-1
        Z += any(events[j*r:(j+1)*r])
    I = C[0][0] != C[-1][0]
    bad = any(t is not None and t > d-p[-1] for t in (late[0], late[-1]))
    assert F >= I and Z <= bad+2*(F-I)
    return Z, F == I == 1 and Z > 0


def main():
    if not __debug__:
        raise SystemExit("Enable assertions.")
    pairs = windows = occupied = tight = 0
    print("n target adjacent_true adjacent_5n toggle_true toggle_5n no_meet_5n")
    for b in (1, 5):
        old = None
        for n in range(6, 15):
            lo, N, d = 2**n, n//2, 5*n
            A = B = D = L = M = 0
            for x in range(lo, 2*lo):
                t, s = (visit(z, b) for z in (x, x+1))
                diff = (t is None) != (s is None)
                timed = (t is not None and t <= d) != (s is not None and s <= d)
                fuse = cls(x, N) == cls(x+1, N)
                missed = any(h is not None and h > d for h in (t, s))
                assert not (diff != timed) or missed and not fuse
                A += diff
                D += timed
                if x % 2 == 0:
                    B += 2*diff
                    L += 2*timed
                if b == 1:
                    # The trace ends after 1,2. Any further visit is a repeat.
                    absent = not set(trace(x)[:d+1]).intersection(trace(x+1)[:d+1])
                    assert not absent or missed and not fuse
                    M += absent
                pairs += 1
            if old is not None:
                assert A <= B+old
            old = A
            print(n, b, A, D, B, L, M if b == 1 else "-")
        # Four distinct exact fractions of a unit, and cuts where p_H <= N.
        for n, r, h in ((14, 2, 2), (21, 3, 2), (28, 2, 4)):
            for i in range(1024):
                u = 7*(2**n + i*2**(n-10)) + (1, 2, 4, 6)[i%4]
                z, eq = test_window(n, u, 7, r, h, b)
                windows += 1
                occupied += z
                tight += eq
    for n, u in ((41, 26415120917746), (63, 117672047640156567209)):
        z, eq = test_window(n, u, 7, 1, 2, 1)
        assert z == eq == 1
        windows += 1
        occupied += z
        tight += eq
    print("finite pair tests", pairs, "windows", windows,
          "occupied blocks", occupied, "single separating block occupied", tight)


if __name__ == "__main__":
    main()
