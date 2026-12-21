"""Selected large-input tests for LATEGAP.md using only integer arithmetic."""
import sys
from itertools import product

sys.dont_write_bytecode = True
from check_inner import A, B, local_sum


def schedule(n, ordinary):
    # Largest m0 with (3*2^eta)^m0 <= 2^(n-1).
    z = 3 << ordinary
    lo, hi = 0, n
    while hi-lo > 1:
        m = (lo+hi)//2
        if (z**m).bit_length() < n:
            lo = m
        else:
            hi = m
    for s in range(lo, lo-3, -1):
        t = (3**s).bit_length()
        if 2*3**(2*s) <= 1 << (2*t):
            b = n-t-ordinary*s
            assert 1 <= b <= 8 and 2*3**s > 1 << t
            return s, t, b
    raise AssertionError("no admissible clock")


def check(n, ordinary):
    # epsilon=1/8, gamma=1/4096.
    d = n//(4096*13)
    m = 13*d
    s, t, b = schedule(n, ordinary)
    p = t-s-25*m
    r = s-34*m
    J = t-r
    assert p > n//5 and r > 0 and J == 59*m+p
    modulus = 1 << J
    C = B*pow(A, -1, modulus) % modulus
    pre = pow(3, -r, modulus)
    # local_sum computes the same terms modulo 2^(h+1).
    # Set h=J-1 to use the enlarged terminal modulus.
    bits = list(product((0, 1), repeat=d))
    left = {x: ((1-pow(C, m, modulus)+local_sum(x, 0, C, m, J-1))*pre-1)
            % modulus for x in bits}
    right = {y: (local_sum(y, 1, C, m, J-1)*pre) % modulus for y in bits}
    t_clock = n-b
    end_odd = t_clock + ordinary*p
    # log2 3 < 13/8, so 3n/2 exceeds the claimed test deadline.
    end = 3*n//2
    assert 3**p > 1 << (end-end_odd+1)
    for x, y in product(bits, repeat=2):
        v = (left[x]+right[y]) % modulus
        assert v != modulus-1
        X = (1 << (n-1)) + (v << r) + (1 << r)-1
        assert X.bit_length() == n
        early = sum(a*b for a, b in zip(x, y)) % 2
        z = X
        for i in range(1, end+1):
            if z & 1:
                z = 3*z + 1
                if not ordinary:
                    z >>= 1
            else:
                z >>= 1
            if i == t_clock-p:
                assert z % (1 << p) == (early-1) % (1 << p)
            if early and i == t_clock:
                assert X < 2*z and 5*z < 4*X
                break
            if not early and i == end_odd:
                assert 2*z > X*3**p
            assert z > X
    print("n", n, "ordinary", ordinary, "d", d, "t", t_clock,
          "late through", end, "checked", len(bits)**2)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    for ordinary in (0, 1):
        check(13*4096 + 7, ordinary)
