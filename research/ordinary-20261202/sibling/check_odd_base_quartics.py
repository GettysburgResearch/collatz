"""Verify the short counted sibling on the odd-base quartic families."""

from check_optimal_ancestor import require, step


def v2(n):
    return (n & -n).bit_length() - 1


def counted(n, clocks):
    odds = 0
    for _ in range(clocks):
        odds += n % 2
        n = step(n)
    return n, odds


def odd_unit(base, S):
    a = v2(base * base - 1) - 1
    return (pow(base, 2**S, 2 ** (S + a + 3)) - 1) // 2 ** (S + a)


def coefficient(base):
    a = v2(base * base - 1) - 1
    S, = [s for s in range(1, 5) if (s + a + 3) % 4 == 0]
    c = pow(5 * odd_unit(base, S), -1, 8)
    return 2**S * c


def native_congruence(base, m):
    a, S = v2(base * base - 1) - 1, v2(m)
    H = S + a + 3
    require(H >= 8 and H % 2 == 0, "positive pilot parity")
    # To determine the actual 3^(k-3) modulo 2^(H+3), reduce k-3 modulo 2^(H+3).
    mod = 2 ** (H + 3)
    k_minus_three = 2 * (pow(base, m, mod) - 1) % mod
    power = pow(3, k_minus_three, mod) - 1
    require(v2(power) == H, "actual contact depth")
    A = power // 2**H
    La = 3 ** (1 + H // 2) * A
    require(La % 8 == 3, "actual normalized odd unit")
    upper = counted(1 + La, 3)
    lower = counted(2 + La, 3)
    require(upper == lower and upper[1] == 1, "last three raw ticks")
    # Verify the full H-tick physical lifted pilots while keeping the large k symbolic.
    A_phys = A * 9  # 9=1 mod 8, providing an arbitrary integral high lift.
    U, u = counted(26 + 27 * 2**H * A_phys, H)
    V, v = counted(8 + 9 * 2**H * A_phys, H)
    require(U + 1 == V and v == u + 1, "crest-to-pilot clocks and debt")
    require(counted(U, 3) == counted(V, 3), "physical final merger")


def check():
    trials = 0
    for base in range(3, 258, 2):
        c = coefficient(base)
        require(c <= 112, "uniform coefficient")
        for b in (1, 2, 3, 4, 10, 48, 211, 2**20):
            native_congruence(base, c * b**4)
            trials += 1
        if base % 32 in (3, 29):
            require(c == 8, "universal coefficient near plus/minus three")
    for S in range(3, 26, 2):
        v = 1 if S % 4 == 3 else 3
        for lift in (0, 101):
            native_congruence(3, 2**S * (v + 8 * lift))
    require(counted(26, 8) == (1, 2) and counted(8, 3) == (1, 0), "low pilots")
    k = 1 + 2 * 3**8
    x = 2**k - 1
    require(counted(x, k + 11) == counted(x - 1, k + 11), "literal canonical Mersennes")
    from fractions import Fraction
    require(Fraction(1, 64) / (1 - Fraction(1, 16)) == Fraction(1, 60), "quartic-row density")
    require(Fraction(1, 64) / (1 - Fraction(1, 4)) == Fraction(1, 48), "both rows density")
    print(f"{trials} odd-base quartic controls, 24 canonical shell controls, "
          f"exact densities, and the complete two {k + 11}-tick paths agree.")


if __name__ == "__main__":
    check()
