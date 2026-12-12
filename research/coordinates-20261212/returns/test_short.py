"""Exercise the shortcut probe, independent of asymptotic hypotheses."""

def observe(y, ell):
    Y, count, carry = y, 0, 0
    saved = []
    for clock in range(y.bit_length()):
        assert Y * 2**clock == 3**count * y + carry
        assert 0 <= carry <= 2**(clock-count) * (3**count - 2**count)
        assert Y // 3**count - y // 2**clock in (0, 1)
        Q = 3**ell
        mod = 3**count * Q
        U = (carry * pow(2, -clock, mod) % mod) // 3**count
        V = (Y // 3**count) % Q
        assert (2**clock * (V - U) - y) % Q == 0
        for a, u, v in saved:
            assert (v - 2**(clock-a)*V - u + 2**(clock-a)*U) % Q == 0
        saved.append((clock, U, V))
        if Y % 2:
            count += 1
            carry = 3*carry + 2**clock
            Y = (3*Y+1)//2
        else:
            Y //= 2
    return len(saved)*(len(saved)-1)//2


if __name__ == "__main__":
    pairs = sum(observe(y, ell) for y in range(1, 1024) for ell in range(1, 6))
    print(f"Short and long probe pairs checked: {pairs}")
