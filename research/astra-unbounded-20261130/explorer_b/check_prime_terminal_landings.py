"""Certify small genuine prime donors and replay each physical first landing."""
from hashlib import sha256
from math import isqrt
import json


def require(condition):
    if not condition:
        raise ArithmeticError("invalid terminal landing witness")


def prime(n):
    if n < 2 or n % 2 == 0:
        return n == 2
    return all(n % d for d in range(3, isqrt(n) + 1, 2))


def step(x):
    b = x % 2
    return ((3*x+1)//2 if b else x//2), b


def main():
    digest = sha256()
    cases = late = exact_matches = surplus = upper_clock = 0
    for q in range(3, 128, 2):
        for n in range(q.bit_length()+2, 18):
            v, a = q, 0
            while v < 2**n:
                v *= 3
                a += 1
            t = n + (v >= 2**(n + 1))
            upper_clock += t > n
            mod = 2**t
            # After initial odds, state = (3**a)*(pq+1)/2**a - 1.
            w = (2**a * pow(3**a, -1, 2**(t-a)) - 1) % mod
            r = w * pow(q, -1, mod) % mod
            p = r + mod*((3**t-r)//mod + 1)
            while not prime(p):
                p += mod
            require(p > 3**t and prime(p))
            x, y = q, p*q
            A = B = 0
            for i in range(t):
                require(y >= 2*p)
                x, bx = step(x)
                y, by = step(y)
                require(by == (i<a))
                A += by
                B += bx
            require(p <= y < 2*p and A == a)
            require(2**t <= q*3**a < 2**(t+1))
            if A == B:
                exact_matches += 1
            if 6*A >= 7*B:
                surplus += 1
                require(q*7**B <= 2**t * 2**(B+1))
                z = q
                visited = z <= 2
                for _ in range(t):
                    z, _ = step(z)
                    visited |= z <= 2
                require(visited)
            if t > q.bit_length():
                late += 1
            digest.update(f"{q},{n},{t},{p},{A},{B},{x},{y}\n".encode("ascii"))
            cases += 1
    print(json.dumps({"exact_prime_programs": cases, "clock_N_plus_one": upper_clock,
          "beyond_cofactor_binary_length": late, "equal_grades": exact_matches,
          "surplus_certificates": surplus, "ledger_sha256": digest.hexdigest()}, indent=2))


if __name__ == "__main__":
    main()
