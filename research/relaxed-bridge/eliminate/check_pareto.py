"""Exact arithmetic, comparison, and physical word checks for Pareto.md.

Run check_twentyseven.py separately for its signed and short-orbit inputs.
"""

from bisect import bisect_right
from dataclasses import dataclass
from fractions import Fraction as F

from check_twentyseven import CUTOFF, D, M, P, mode, require, scale


@dataclass(frozen=True)
class Point:
    Q: int
    E: int
    q: int
    J: int = 0

    def signature(self):
        return P.signature(self.Q)

    def allowed(self):
        sig = self.signature()
        return sig is not None and sig[1] == 19 * self.E - 30 * min(self.q, 0)

    def ordinary(self):
        return self.signature()[0] == P.signature(M)[0]

    def slope(self):
        return F(2)**(self.E + self.J) / F(3)**self.q


START = Point(M, 0, 0)
U = Point(2014992859, -8, -7)
V = Point(1415743195, -18, -13)
W = Point(3956515729, 4, 15, 20)
Z = Point(3956515729, 4, 10, 14)


def order(t):
    num = t.numerator
    require(num != 0 and t.denominator % 3 != 0)
    i = 0
    while num % 3 == 0:
        num //= 3
        i += 1
    return i


def coordinates(point, x):
    alpha = point.slope()
    require(point.allowed() and x > 1)
    h = order(2 * x + 1)
    require(h < 300 - point.q)
    components = []
    for a in range(max(3, h + 1)):
        g, c = mode(a)
        t = order(g * x + c)
        require(t < 300 - point.q)
        components.append(F(g**2, 3**t))
    return alpha, alpha**2 / 3**h, 27 * alpha**2 * min(components)


def signed(catalog):
    require(3**(19 * 6000) > (220 * D)**19 << (30 * 6000))
    powers = [3**i for i in range(100)]
    require((220 * D)**2 < powers[-1])
    thresholds = [100 * p for p in powers]
    inv = [pow(D, -1, p) for p in powers]
    residues = [D * pow(2, -1, p) % p for p in powers]
    seen = set()
    checks = 0
    three = 1
    for d in range(6000):
        E = -(30 * d // 19)
        base = M * pow(2, E, D) * (three % D) % D
        bound = 99 * three**2
        limit = M * three
        while scale(three, E) < 220 * D:
            i = bisect_right(thresholds, scale(bound, 2 * E))
            mod = powers[i]
            if i <= d + 1 or E >= 0 or 2**(-E) <= 3 * D:
                checks += 1
                r = residues[i]
                if i > d + 1:
                    r += pow(2, E, mod) * three * (27 * D + M)
                Q = base + D * (((r - base) * inv[i]) % mod)
                maximum = scale(limit, E)
                while Q <= maximum:
                    if Q > D:
                        w = 19 * E + 30 * d
                        if Q**19 <= (M**19 << w):
                            seen.add((Q, w))
                            pt = Point(Q, E, -d)
                            if pt.allowed():
                                x = pt.slope() * (27 + F(M, D)) - F(Q, D)
                                catalog[pt] = coordinates(pt, x)
                    Q += D * mod
            E += 1
            base = 2 * base % D
        three *= 3
    require((checks, len(seen), len(catalog)) == (97277, 51, 110))
    print('Signed pairs (d,E), grade candidates, retained formulas',
          checks, len(seen), len(catalog))


def positive(catalog):
    before = len(catalog)
    require(99 * 2048**2 > 100 * 31**2 * (2 * 2048 + 1))
    seen = set()
    for x in range(2, 2048):
        q, J, z = 0, 0, x
        power = 3**order(2 * x + 1)
        while z != 1:
            require(J < 1000)
            if z % 2 and q:
                for E in range(z.bit_length()):
                    H = z - 27 * 2**E
                    Q = M * 2**E - D * H
                    if H < 0 or Q <= D or not Q % 2:
                        continue
                    pt = Point(Q, E, q, J)
                    if 100 * power <= 99 * pt.slope()**2:
                        continue
                    seen.add((Q, 19 * E))
                    if pt.allowed():
                        catalog[pt] = coordinates(pt, x)
            q += z % 2
            J += 1
            z = (3 * z + 1) // 2 if z % 2 else z // 2
    require(len(catalog) - before == 4)
    print('Positive grade candidates, retained formulas', len(seen), len(catalog) - before)


def frontier(catalog, edited):
    entries = {p: v for p, v in catalog.items() if edited or p.ordinary()}
    desired = [START, W, Z, V, U] if edited else [START, V, U]
    require(len(entries) == (114 if edited else 76))
    for pt in desired:
        a, p, r = entries[pt]
        h = {START: 0, W: 2, Z: 5, V: 6, U: 7}[pt]
        require(p == a**2 / 3**h and r == (1 if pt == START else 3 * a**2))
    for left, right in zip(desired, desired[1:]):
        l, r = entries[left], entries[right]
        require(l[0] < r[0] and l[1] > r[1] and l[2] < r[2])
    for pt, value in entries.items():
        if pt not in desired:
            require(any(all(a < b for a, b in zip(entries[other], value))
                        for other in desired))
    print('Ordinary plus edited' if edited else 'Ordinary only',
          len(entries), 'formulas with', len(desired), 'Pareto points')


def walk(x, steps, edit=-1):
    odds = 0
    word = ''
    for j in range(steps):
        odds += x % 2 + 2 * (j == edit)
        word += str(x % 2)
        x = P.edit(x) if j == edit else P.step(x)
    return x, odds, word


def physical():
    # Signed affine identities. The terminal integrality argument
    # in Pareto.md makes the lifted positive words physical.
    require(walk(M, 8)[:2] == (U.Q, 7))
    require(3**13 * M - 2**18 * V.Q == D * 1556563)
    t, p, word = walk(V.Q, 23)
    require(walk(M, 41)[:2] == (t, p + 13))
    require(word == '11111111011011011010000')
    require(W.Q == Z.Q == 16 * M - 13 * D)
    require(walk(M, 9, 8)[:2] == walk(W.Q, 13)[:2])
    for pt, x in [(W, 31), (Z, 121)]:
        z, q = x, 0
        for _ in range(pt.J):
            q += z % 2
            z = (3 * z + 1) // 2 if z % 2 else z // 2
        require(z == 16 * 27 + 13 and q == pt.q)
    print('Physical identities checked at both centers')


if __name__ == '__main__':
    require(2 * F(1, 10000) + F(3700 + 27000 + 2 * 22000 * 18, CUTOFF)
            < F(1, 5))
    data = {}
    signed(data)
    positive(data)
    frontier(data, False)
    frontier(data, True)
    physical()
