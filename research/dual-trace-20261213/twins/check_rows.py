"""Small exact arithmetic replays. These fields do not test the asymptotic."""
from collections import Counter
from itertools import product
from math import gcd


def check(cond):
    if not cond:
        raise AssertionError("finite identity failed")


def powers(q, k):
    return list(product(range(q), repeat=k))


def plus(x, y, q):
    return tuple((a + b) % q for a, b in zip(x, y, strict=True))


def dot(x, y, q):
    return sum(a * b for a, b in zip(x, y, strict=True)) % q


def residue(x, divisor, q):
    work = list(x)
    d = len(divisor) - 1
    for j in range(len(work)-1, d-1, -1):
        a = work[j]
        for i, c in enumerate(divisor):
            work[j-d+i] = (work[j-d+i] - a * c) % q
    return tuple(work[:d])


def primes(q, n):
    previous = []
    for d in range(1, n+1):
        row = [a+(1,) for a in powers(q, d)
               if all(any(residue(a+(1,), p, q)) for p in previous
                      if 2*(len(p)-1) <= d)]
        previous.extend(row)
    return set(row)


def addr(x, q):
    return 1 + sum(a * q**j for j, a in enumerate(x))


def key(x, steps):
    odds = 0
    for _ in range(steps):
        b = x % 2
        odds += b
        x = (x if not b else 3*x+1)//2
    return odds, x


def rows(q, n, m, steps):
    irr = primes(q, n)
    V = powers(q, m)
    M = len(V)
    pairs, mismatched, marked = Counter(), Counter(), Counter()
    energy = {chi: Counter() for chi in V}
    full, diag = 0, 0
    # A reduced residue test including one two-prime conductor U(U-1).
    d = (0, q-1, 1)
    classes = powers(q, 2)
    units = {a for a in classes if a[0] and sum(a) % q}
    L, phi = len(classes), len(units)
    for top in powers(q, n-m):
        good = [g for g in V if g+top+(1,) in irr]
        base = addr(V[0]+top, q)
        f = (key(base, steps)[1] % 11)-5
        # Character coefficients are histograms in the group ring.
        for chi in V:
            sums = Counter(dot(chi, g, q) for g in good)
            for i, v in sums.items():
                for j, w in sums.items():
                    energy[chi][(i-j) % q] += f * v * w * n**2
        # Direct residue discrepancy vs. squared Fourier norm, cleared
        # by multiplying by phi^2 M^2. No numerical roots of unity.
        counts = Counter(residue(g+top+(1,), d, q) for g in good)
        check(set(counts).issubset(units))
        left = sum((L*phi*n*counts[a] - M*L*int(a in units))**2
                   for a in classes)
        right = L**2*(phi**2*n**2*sum(v*v for v in counts.values())
                       - 2*M*phi*n*len(good) + M**2*phi)
        check(left == right)
        for g in good:
            x = addr(g+top, q)
            for h in V:
                j = plus(g, h, q)
                if j not in good:
                    continue
                y = addr(j+top, q)
                check(y-x == addr(j, q)-addr(g, q))
                pairs[h] += 1
                marked[h] += n*n*f
                miss = key(x, steps) != key(y, steps)
                check(miss == (key(x+2**steps, steps) != key(y+2**steps, steps)))
                mismatched[h] += miss
                full += 1
                diag += h == V[0]
    check(diag == len(irr))
    check(full == sum(pairs.values()) and full > diag)
    for chi in V:
        direct = Counter()
        for h in V:
            direct[(-dot(chi, h, q)) % q] += marked[h]
        check(all(energy[chi][i] == direct[i] for i in range(q)))
    print(f"q={q} n={n} m={m} K={steps} primes={diag}"
          f" ordered distinct pairs={full-diag} unequal keys={sum(mismatched.values())}"
          f" characters={M}")


def carry_replay():
    count = 0
    for q, p in [(3,3), (5,5), (9,3), (25,5)]:
        for k in range(1, 12):
            N = 1 << k
            for i in (0, 1, 5, 37):
                seen = set()
                for t in range(N):
                    a = p * pow(q, i, N) * t
                    word = []
                    for _ in range(k):
                        x = (a+N//2) % N - N//2
                        a *= q
                        y = (a+N//2) % N - N//2
                        letter, rem = divmod(q*x-y, N)
                        check(rem == 0 and 2*abs(letter) <= q+1)
                        check(not letter or 2*q*abs(x) >= N)
                        word.append(letter)
                    code = tuple(word)
                    check(code not in seen and any(code) == (t != 0))
                    seen.add(code)
                    count += 1
                check(len(seen) == N and gcd(q*p, N) == 1)
    print(f"distinct carry words checked within their blocks={count}")


if __name__ == "__main__":
    carry_replay()
    rows(3, 7, 3, 12)
    rows(3, 8, 3, 16)
    rows(5, 5, 2, 10)
