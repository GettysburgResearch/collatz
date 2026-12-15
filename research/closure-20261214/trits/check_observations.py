"""Finite exact arithmetic behind BLOCKLAW, DECODE, ENTROPY and COVER.

This checks identities and cut conventions. It does not check the imported
estimates, asymptotic constants, tail bounds, or the Collatz conjecture.
"""
from __future__ import annotations

from bisect import bisect_left, bisect_right
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from typing import Iterator


def require(test: bool) -> None:
    if not test:
        raise ArithmeticError("failed exact observation check")


def T(x: int) -> int:
    return (3 * x + 1) // 2 if x & 1 else x // 2


@dataclass(frozen=True)
class Word:
    x: tuple[int, ...]
    q: tuple[int, ...]
    D: tuple[int, ...]
    beta: tuple[Fraction, ...]

    def extend(self, e: int) -> Word:
        t = len(self.q)
        z = 2 * self.x[-1] - e
        require(z % (3 ** e) == 0)
        y = z // (3 ** e)
        j = self.q[-1] + e
        b = self.beta[-1] + Fraction(e * 3 ** self.q[-1], 1 << t)
        require(T(y) == self.x[-1] and (y & 1) == e)
        require(Fraction(y * 3 ** j, 1 << t) + b == self.x[0])
        return Word(self.x + (y,), self.q + (j,),
                    self.D + (22 * t - 35 * j,), self.beta + (b,))

    def tail_offset(self, n: int) -> Fraction:
        return (self.beta[-1] - self.beta[n]) * Fraction(2 ** n, 3 ** self.q[n])

    def residual(self) -> Fraction:
        return self.x[0] - self.beta[-1]


def paths(y: int, M: int, strict: bool) -> Iterator[Word]:
    def walk(w: Word, n: int) -> Iterator[Word]:
        if n == M:
            yield w
            return
        yield from walk(w.extend(0), n + 1)
        if w.x[-1] % 3 == 2 and (not strict or w.D[-1] > 13):
            yield from walk(w.extend(1), n + 1)

    return walk(Word((y,), (0,), (0,), (Fraction(0),)), 0)


def check_minimum() -> None:
    # Last weak minimum, including ties and the empty minimum word.
    M = 14
    count = ties = 0
    for y in range(1, 19):
        direct = Counter()
        by_cut = Counter()
        for w in paths(y, M, False):
            i = max(j for j, d in enumerate(w.D) if d == min(w.D))
            ties += w.D.count(w.D[i]) > 1
            direct[i, w.q[-1], w.x[-1]] += 3 ** w.q[-1]
            count += 1
        for i in range(M + 1):
            for v in paths(y, i, False):
                if v.D[-1] != min(v.D):
                    continue
                for u in paths(v.x[-1], M - i, True):
                    j = v.q[-1] + u.q[-1]
                    by_cut[i, j, u.x[-1]] += 3 ** v.q[-1] * 3 ** u.q[-1]
        require(direct == by_cut)
    # At length 35 the score can first return to zero. Check a real tie.
    # Realize the chosen word by solving its trit congruence.
    bits = (0,) * 13 + (1,) * 22
    c = q = 0
    for t, e in enumerate(bits, 1):
        c = 2 * c + e * 3 ** q
        q += e
    y = (c * pow(2 ** 35, -1, 3 ** q)) % (3 ** q) + 3 ** q
    w = Word((y,), (0,), (0,), (Fraction(0),))
    for e in bits:
        w = w.extend(e)
    require(w.D[0] == w.D[-1] == 0 and min(w.D[1:-1]) > 0)
    require(ties == 0)
    print(f"Last minimum factorization on {count} paths plus a length-35 tie")


def check_arms() -> None:
    H, h = 2, 2
    mod = 3 ** H
    period = mod * 2 ** (4 * h)
    count = meetings = 0
    for x0 in range(period):
        for s in range(-H, H + 1):
            a, b = 3 ** max(0, s), 3 ** max(0, -s)
            for d in range(-2 ** H, 2 ** H + 1):
                if (a * x0 + d) % b:
                    continue
                x, z = x0, (a * x0 + d) // b
                X, Z = x0 + period, (a * (x0 + period) + d) // b
                grade = s
                merged = False
                for t in range(4 * h + 1):
                    # Count ties and counted mergers depend only on the CRT cell.
                    if grade == 0:
                        require(z - x == Z - X)
                    if merged:
                        require(grade == 0 and z == x)
                    merged = merged or (grade == 0 and z == x)
                    if t < 4 * h:
                        require((x - X) % 2 == (z - Z) % 2 == 0)
                        grade += z % 2 - x % 2
                        x, z, X, Z = T(x), T(z), T(X), T(Z)
                count += 1
                meetings += merged
    print(f"Signed CRT arms on {count} cells, {meetings} counted mergers")


def check_alignment() -> None:
    M = 12
    roots = [y for y in range(1, 21) if y % 3]
    words = sorted((w for y in roots for w in paths(y, M, True)),
                   key=Word.residual)
    values = [w.residual() for w in words]
    err = Fraction(1, 2 ** (M // 2))
    comparisons = branches = hits = 0
    for u in range(-3, 4):
        for v in range(-3, 4):
            lam = Fraction(2) ** u * Fraction(3) ** v
            for Y in words:
                center = lam * Y.residual()
                lo = bisect_left(values, center - err)
                hi = bisect_right(values, center + err)
                for X in words[lo:hi]:
                    comparisons += 1
                    start = max(0, -u)
                    separated = False
                    for n in range(start, min(M, M - u) + 1):
                        s = X.q[n] - Y.q[n + u] - v
                        x, z = X.x[n], Y.x[n + u]
                        d = z * 3 ** max(-s, 0) - x * 3 ** max(s, 0)
                        E = (center - X.residual()) * (2 ** n)
                        E *= Fraction(3) ** (-Y.q[n + u] - v)
                        diff = Y.tail_offset(n + u) - Fraction(3) ** s * X.tail_offset(n)
                        require(d == 3 ** max(-s, 0) * (diff + E))
                        if s == 0 and z == x:
                            require(not separated)  # (3) back to the aligned roots
                            hits += 1
                        else:
                            separated = True
                        branches += 1
    require(0 < hits < branches)
    print(f"Calibrated comparisons on {comparisons} pairs and {branches} dates")


@lru_cache(None)
def above_loose(t: int, q: int, N: int = 0) -> bool:
    # Exact sign of t - alpha*q - rho*t/2 - N via powers of two and three.
    u, v = 35 * t - 70 * N, 22 * t - 70 * q
    return (2 ** max(0, u) * 3 ** max(0, v)
            > 2 ** max(0, -u) * 3 ** max(0, -v))


def check_cuts() -> None:
    count = 0
    for y in range(1, 22):
        for w in paths(y, 16, True):
            # Legal words and intercepts are unchanged at this trit lift.
            lift = y + 3 ** 16
            for i in range(1, len(w.x)):
                e = w.q[i] - w.q[i - 1]
                lift = (2 * lift - e) // (3 ** e)
                require(lift == w.x[i] + 2 ** i * 3 ** (16 - w.q[i]))
            for N in (1, 2, 5, 9):
                t = 16
                while not above_loose(t, w.q[-1], N):
                    t += 1
                q = w.q + (w.q[-1],) * (t - 16)
                cut = max(i for i, j in enumerate(q) if not above_loose(i, j, N))
                require(above_loose(cut, q[cut], N - 1))
                require(all(above_loose(i - cut, q[i] - q[cut])
                            for i in range(cut + 1, t + 1)))
                require(2 ** cut <= 2 ** (2 * N) * 3 ** q[cut])
                count += 1
    print(f"Exact looser-score cuts on {count} ray and level pairs")


def check_cover() -> None:
    C, Y = 2, 32
    visits: Counter[int] = Counter()
    count = 0
    for root in range(Y, 2 * Y):
        for t in range(13):
            for w in paths(root, t, False):
                if w.beta[-1] > C:
                    continue
                visits[w.x[-1]] += 1
                slopes = [Fraction(3 ** q, 2 ** i) for i, q in enumerate(w.q)]
                require(sum(slopes) <= 2 + 6 * w.beta[-1])
                for i in range(t + 1):
                    require(Y <= 2 * slopes[i] * w.x[i] <= 4 * Y)
                    if i and w.x[i] % 2:
                        require(slopes[i] == 3 * (w.beta[i] - w.beta[i - 1]))
                count += 1
    # Each earlier octave visit gives a separate odd departure below 2Y.
    for v in visits.values():
        require(Fraction(6 * Y, 6 * Y + 1) ** (v - 1) >= 1 - Fraction(C, Y))
    print(f"Octave accounting on {count} visits and {len(visits)} distinct sources")


if __name__ == "__main__":
    check_minimum()
    check_arms()
    check_alignment()
    check_cuts()
    check_cover()
