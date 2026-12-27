"""Exact small checks for CycleChronology.md. Standard library only."""

from fractions import Fraction
from itertools import accumulate, product
from math import gcd
from random import Random

from check_cycle_layers import bezout, check, determinant, divisors, phi, reduce_poly


def mul(P, Q):
    coeffs = [0] * (len(P) + len(Q) - 1)
    for i, a in enumerate(P):
        for j, b in enumerate(Q):
            coeffs[i + j] += a * b
    return coeffs


def rank(y):
    n = len(y)
    basis = {}
    for i in range(n):
        row = list(map(Fraction, y[i:] + y[:i]))
        for j in range(n):
            if not row[j]:
                continue
            if j not in basis:
                basis[j] = [x / row[j] for x in row]
                break
            row = [u - row[j] * v for u, v in zip(row, basis[j])]
    return len(basis)


def resultant(P, Q):
    m, n = len(P) - 1, len(Q) - 1
    return determinant([[0] * i + P + [0] * (n - 1 - i) for i in range(n)] +
                       [[0] * i + Q + [0] * (m - 1 - i) for i in range(m)])


def inspect(word):
    p, A = len(word), sum(word)
    g = gcd(A, p)
    q, e = p // g, A // g
    v, w = bezout(q, e)
    S = list(accumulate(word, initial=0))[:-1]
    k = [a - i * e // q for i, a in enumerate(S)]
    y = [2 ** (a - min(k)) for a in k]
    L = max(k) - min(k)
    R = rank(y)
    check(L < R, ("even run", word))
    orders = [d for d in divisors(p) if any(reduce_poly(y, phi(d))[1])]
    check(R == sum(len(phi(d)) - 1 for d in orders), ("Fourier rank", word))
    b = [0] * q
    for i, a in enumerate(y):
        j = q - 1 - i * e % q
        t = (v * i + w * (i * e // q)) % g
        check((q * t + w * (q - 1 - j) - i) % p == 0, ("reindex", word, i))
        b[j] += a
    # Compare all phase cuts with actual re-rootings of the trajectory.
    phases = {}
    original = b[::-1]
    for m in range(q):
        root = word[m:] + word[:m]
        S2 = list(accumulate(root, initial=0))[:-1]
        newk = [t - i * e // q for i, t in enumerate(S2)]
        s = m * e % q
        offset = newk[0] - k[m]
        for i, z in enumerate(newk):
            j = (m + i) % p
            check(z == k[j] + offset + int(j * e % q < s), ("carry", word, m, i))
        changed = [x << int(i < s) for i, x in enumerate(original)]
        phases[s] = sum(len(phi(d)) - 1 for d in divisors(q)
                        if any(reduce_poly(changed, phi(d))[1]))
    for s in range(q):
        for t in range(s + 1, q):
            check(phases[s] + phases[t] >= max(q - t + s + 1, t - s + 1),
                  ("two arcs", word, s, t))
    check(sum(phases.values()) >= q * (q - len(divisors(q))), ("mean", word))
    V = [1]
    for d in orders:
        if q % d == 0:
            V = mul(V, phi(d))
    r = len(V) - 1
    check(r == rank(b), ("mean rank", word))
    E = [-1] + [0] * (q - 1) + [1]
    Q, rem = reduce_poly(mul(V, b), E)
    check(not any(rem) and len(Q) == r and Q[-1] > 0, ("compression", word))
    check(sum(map(abs, Q)) <= p * 2 ** (L + r), ("height", word))
    D = 2 ** e - 3 ** q
    N = sum(2 ** t * 3 ** (p - 1 - i) for i, t in enumerate(S))
    T = gcd(D, N)
    u = (pow(2, v, D) * pow(3, w, D)) % D
    check(sum(a * pow(u, j, T) for j, a in enumerate(Q)) % T == 0,
          ("projection", word))
    count = 0
    for a, b0 in ((3, 2), (5, 3), (7, 4), (8, 5)):
        k0 = e * b0 - q * a
        if k0 == 0:
            continue
        G = [-3 ** b0] + [0] * (abs(k0) - 1) + [2 ** a]
        if k0 < 0:
            G.reverse()
        H = abs(resultant(list(Q), G))
        check(H and H % T == 0, ("resultant", word, a, b0))
        check(H <= sum(map(abs, Q)) ** abs(k0) * sum(map(abs, G)) ** (r - 1),
              ("Hadamard", word))
        count += 1
    return count, r, R


def main():
    rng = Random(419)
    words = [w for n in range(2, 8) for w in product(range(1, 4), repeat=n)
             if 2 ** sum(w) > 3 ** n and sum(w) < 2 * n]
    for n in range(8, 22):
        for _ in range(18):
            e = rng.randrange((8 * n + 4) // 5, 2 * n)
            word = [1] * n
            for _ in range(e - n):
                word[rng.randrange(n)] += 1
            words.append(tuple(word))
    checked = [inspect(w) for w in words]
    print("words, nonzero resultant checks, constant averages, r below R")
    print(len(words), sum(a for a, _, _ in checked), sum(r == 1 for _, r, _ in checked),
          sum(r < R for _, r, R in checked))


if __name__ == "__main__":
    main()
