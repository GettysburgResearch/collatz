"""Finite, exact checks of paired high-part formulas and character cancellation."""
from collections import Counter
from hashlib import sha256
from math import gcd


def verify(condition):
    if not condition:
        raise ArithmeticError("paired parity control failed")


def trace(x, steps):
    grade = 0
    for _ in range(steps):
        bit = x % 2
        grade += bit
        x = (3**bit * x + bit) // 2
    return x, grade


def main():
    checksum = sha256()
    cells = lifts = characters = 0
    for t in range(3, 9):
        for k in range(1, min(4, t) + 1):
            m = 1 << k
            for r in range(1 << t):
                for kind, p, d in (("line", 5, -7), ("line", 11, 2),
                                   ("square", 1, 0), ("square", 3, 0)):
                    cells += 1
                    if kind == "line":
                        u, A = trace(r, t)
                        v, B = trace(p * r + d, t)
                        du, dv = 3**A, 3**B * p
                    else:
                        n = p + 4 * r
                        u, A = trace(n, t + 2)
                        v, B = trace(n*n, t + 3)
                        du, dv = 3**A, 3**B * n
                    observed = []
                    for w in range(m):
                        R = r + (1 << t)*w
                        if kind == "line":
                            U, a = trace(R, t)
                            V, b = trace(p*R+d, t)
                            nonlinear = 0
                        else:
                            N = p + 4*R
                            U, a = trace(N, t + 2)
                            V, b = trace(N*N, t + 3)
                            nonlinear = 3**B * (2 << t) * w*w
                        verify((a,b) == (A,B))
                        verify(U == u+du*w and V == v+dv*w+nonlinear)
                        verify(nonlinear % m == 0)
                        observed.append((U % m, V % m))
                        lifts += 1
                    # Coefficients with at least one unit give true finite characters.
                    # Uniform on a nontrivial coset of Z/m yields character sum zero.
                    for i in range(m):
                        for j in range(m):
                            if (i | j) % 2 == 0:
                                continue
                            divisor = gcd(i*du + j*dv, m)
                            histogram = Counter((i*U+j*V) % m for U,V in observed)
                            verify(len(histogram) == m//divisor)
                            verify(set(histogram.values()) == {divisor})
                            verify(all((b-(i*u+j*v)) % divisor == 0 for b in histogram))
                            characters += 1
                    checksum.update(f"{kind},{p},{d},{r},{t},{k},{observed}\n".encode())
    print(f"cells={cells} ordinary_or_signed_lifts={lifts} "
          f"exact_character_histograms={characters} digest={checksum.hexdigest()}")


if __name__ == "__main__":
    main()
