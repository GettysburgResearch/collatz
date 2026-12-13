"""Finite checks for TRIT_RESIDUES.md. Run with python -OB.

The orbit and residue tests use exact integers. The Fourier and
discrepancy tests use complex floats with an explicit tolerance.
"""
from cmath import exp
from math import exp as real_exp, pi


def check(condition, data):
    if not condition:
        raise ArithmeticError(data)


def close(x, y, data):
    check(abs(x - y) < 1e-8 * (1 + abs(y)), (data, x, y))


def run(t, q, m):
    count = 0
    for _ in range(t):
        if m % 2:
            count += 1
            m = (3 * m + q) // 2
        else:
            m //= 2
    return count, m


def signed_checks():
    lifts = pairs = 0
    for t in range(9):
        for q in (1, 3, 9):
            for m in range(-47, 48):
                d, y = run(t, q, m)
                for a in (1, 3, 5):
                    for h in (-7, -1, 0, 4):
                        test = t, a * q, a * m + (2**t) * h
                        check(run(*test) == (d, a * y + (3**d) * h), test)
                        lifts += 1
                for b in (1, 4, 7):
                    first = m + q * b
                    fused = (d, y) == run(t, q, first)
                    for h in (-5, 3):
                        v = (2**t) * h
                        shifted = run(t, q, m + v) == run(t, q, first + v)
                        check(fused == shifted, (t, q, m, b, h))
                        if fused:
                            check(run(t + 4, q, m) == run(t + 4, q, first),
                                  (t, q, m, b))
                        pairs += 1
    return lifts, pairs


def e(t):
    return exp(2j * pi * t)


def bump(t):
    # Smooth partition of unity with support in [1.2, 2.8].
    u = (min(t, 4 - t) - 1.2) / 0.6
    if u <= 0:
        return 0
    if u >= 1:
        return 1
    a, b = real_exp(-1 / u), real_exp(-1 / (1 - u))
    return a / (a + b)


def case(n, j, b, mask):
    N, M = 2**n, 3**j
    # Form the Fourier sum on the ordinary lattice.
    trig = [e(r / (N * M)) for r in range(N * M)]
    ordinary = [mask[run(n, 1, r)[0]] for r in range(N)]
    S = [0j] * M
    for k in range(N + 1, 3 * N):
        weighted = sum(trig[(k * r * M) % (N * M)] * x
                       for r, x in enumerate(ordinary))
        prefactor = bump(k / N) * (e(-b * k / N) - 1) / N
        S[(k * pow(N, -1, M)) % M] += prefactor * weighted
    close(sum(S), mask[run(n, 1, b)[0]] - mask[0], (n, j, b, "total"))

    # Independently compute the finite periodization of h on the
    # rational grid and the signed differences of two actual grades.
    B = [0j] * M
    phi = [(k, bump(k / N) / N) for k in range(N + 1, 3 * N)]
    for m in range(M * N):
        d, _ = run(n, M, m)
        d2, _ = run(n, M, m + b * M)
        period_h = sum(p * trig[(k * m) % (N * M)] for k, p in phi)
        B[m % M] += period_h * (mask[d2] - mask[d])
    for ell, value in enumerate(S):
        rhs = sum(trig[(-ell * r * N) % (M * N)] * z
                  for r, z in enumerate(B)) / M
        close(value, rhs, (n, j, b, "grid", ell))
    energy = sum(abs(z) ** 2 for z in S)
    close(energy, sum(abs(z)**2 for z in B) / M, (n, j, b, "parseval"))
    return S, energy


def check_intervals(S, energy):
    M = len(S)
    units = [r for r in range(1, M) if r % 3]
    checks = 0
    for L in sorted({1, 2, M // 2, M - 1, M}):
        target = L / M * sum(S)
        square = sum(
            abs(sum(S[(u * r + v) % M] for r in range(L)) - target) ** 2
            for u in units for v in range(M)
        ) / (M * len(units))
        check(square <= 1.5 * L / M * energy + 1e-8, (L, M, square))
        checks += 1
    return checks


def main():
    lifts, pairs = signed_checks()
    residues = intervals = refinements = 0
    for n in (1, 3, 5, 6):
        for b in (1, 7, 27):
            for a in ([int(3**d > 2**n) for d in range(n + 1)],
                      [e((d*d + 5*d) / 17) for d in range(n + 1)]):
                prev = None
                for j in range(5):
                    S, energy = case(n, j, b, a)
                    residues += len(S)
                    if prev is not None:
                        for r, z in enumerate(prev):
                            close(z, sum(S[r::len(prev)]),
                                  (n, j, b, "refinement", r))
                            refinements += 1
                    if 0 < j <= 3:
                        intervals += check_intervals(S, energy)
                    prev = S
    print(f"OK {lifts} signed lifts, {pairs} pair checks, "
          f"{residues} residues, {refinements} refinements, "
          f"{intervals} affine interval bounds")


if __name__ == "__main__":
    main()
