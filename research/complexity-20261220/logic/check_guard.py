"""Finite checks for GUARD.md. Run alongside check_machine.py."""
from check_machine import (
    T, cell_bits, compile_start, permute, scan, schedule, symbol, valuation,
)


def has_pair(word, width):
    zeros = (~word) & ((1 << width) - 1)
    return bool(zeros & (zeros >> 1))


def windows(h0, K, J, base):
    w = 16*K.bit_length()
    for _ in range(J + 2):
        for d in (K//4, K//2):
            offset = K + base.bit_length() - d - w
            word = (base * h0) >> offset
            if not all(has_pair(word + j, w) for j in (-1, 0, 1)):
                return False
        base *= 3
    return True


def check_syntax(x, A):
    a = valuation(x+1)
    if a < A:
        return
    y = (x+1) >> a
    b = valuation(y+1)
    u = (y+1) >> b
    _, cut, high = scan(u, b, A)
    span = a+b+cut
    assert x >> span == high
    assert not has_pair(x, span-4)


def parser_checks():
    count = 0
    for A in (8, 11):
        for b in range(1, 8):
            for f in range(16):
                for left in range(4):
                    for right in range(4):
                        for header in range(2):
                            end = (1 << right)-1 + (header << (right+1))
                            end = (1 << left)-1 + (end << (left+1))
                            raw = (1 << (A-1))-1 + ((f+16*end) << (A-1))
                            for z in (0, 1):
                                raw = symbol(A+z, 3-z) + (raw << (A+3))
                            u = 1 + 2*raw
                            x = (((u << b)-1) << A)-1
                            check_syntax(x, A)
                            count += 1
    print(f"{count} syntax checks including truncated and extended endings")


def replay(xs):
    A = 8
    gates = ((-1, -2),)
    X, K = compile_start(xs, gates, A, True)
    N = 2*len(cell_bits(xs, gates))
    a, _, _ = schedule(len(gates), N, A)
    Q = a + (2*A+1)*(N//2) + A
    J = A + K + 3
    L = A + 2*(2*A+8)*J + 2
    h0 = 1 << K
    base = (1 << (A+2)) * 3**(L-A+Q)
    assert X.bit_length() == 2*K+L+3
    assert windows(h0, K, J, base)
    z = 1 - (xs[0] & xs[1])
    x = X
    for _ in range(K):
        t = T(x)
        y = T(permute(x, A))
        assert abs(y-t) << K <= 4*x
        x = y
    assert (x > X) == bool(z)
    assert x % (1 << (L+2)) == (1 << L)-1
    h = x >> (L+2)
    assert h0 * 3**(Q+z) <= h < (h0+1) * 3**(Q+z)

    # Batch the reserve using the proved exact b=1 regular formula.
    x = ((4*(h+1)*3**(L-A) - 3) << A) - 1
    q = 0
    for s in range(J):
        check_syntax(x, A)
        if z:
            assert x > X
        target = base * h0 * 3**(z+q)
        assert abs((x << s)-target) << (K//8) <= target
        w = T(permute(x, A))
        assert abs(w-T(x)) << (K//8) <= x
        q += x & 1
        x = w
    if z:
        assert x > X
    print(f"input {xs}, n={X.bit_length()}, K={K}, J={J}, suffix count {q}")


if __name__ == "__main__":
    parser_checks()
    for bits in ((1, 1), (0, 1)):
        replay(bits)
