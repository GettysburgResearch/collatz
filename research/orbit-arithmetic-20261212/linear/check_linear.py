"""Deterministic finite replays of the signed-arm and translation constructions.

Finite clocks depend on the fixed bit source and test cases.
No statistical inference uses these clocks.
"""
from __future__ import annotations

import random
from dataclasses import dataclass

Label = tuple[int, int]


def demand(condition: bool) -> None:
    if not condition:
        raise ArithmeticError("failed exact certificate check")


def valuation(z: int) -> int:
    demand(z != 0)
    return (z & -z).bit_length() - 1


def move(a: Label, bit: int) -> Label:
    q, c = a
    x = (3**q if bit else 0) + c
    e = x % 2
    return q + e, (3**e * x + e) // 2


def iterate(x: int, steps: int) -> Label:
    q = 0
    for _ in range(steps):
        if x & 1:
            q += 1
            x = 3*x+1
        x >>= 1
    return q, x


@dataclass
class Prefix:
    labels: set[Label]
    bits: int = 0
    r: int = 0

    def add(self, bit: int) -> None:
        self.labels = {move(a, bit) for a in self.labels}
        self.r += bit << self.bits
        self.bits += 1
        demand(self.bits <= 10000)

    def drive(self, a: Label, target: int) -> Label:
        demand(a in self.labels)
        w = (target - a[1]) % 2
        self.add(w)
        return move(a, w)

    def tie(self, a: Label, b: Label) -> None:
        demand(a[0] == b[0] and a[1] < b[1])
        d = b[1] - a[1]
        budget = 3 + 5*d.bit_length()
        start = self.bits
        while d:
            if d % 2 == 0:
                a = self.drive(a, 0)
                d //= 2
            else:
                a = self.drive(a, 0)
                t = (3*d + 1) // 2
                v = valuation(t)
                for _ in range(v):
                    a = self.drive(a, 0)
                a = self.drive(a, 1)
                d = ((t >> v) - 1) // 2
            demand((a[0], a[1]+d) in self.labels)
            demand(self.bits-start <= budget)


def synchronize(arms: set[Label], h: int, seed: int, order: int | None = None) -> Prefix:
    rng = random.Random(seed)
    p = Prefix(arms)
    if order is not None:
        for _ in range(order):
            p.add(0)
        p.add(1)
    for _ in range(10*h):
        p.add(rng.randrange(2))
    while len(p.labels) > 1:
        a, b = sorted(p.labels)[:2]
        if a[0] != b[0]:
            p.drive(a, int(rng.randrange(15) < 8))
        else:
            count = len(p.labels)
            p.tie(a, b)
            demand(len(p.labels) < count)
            for _ in range(2*h.bit_length()):
                p.add(rng.randrange(2))
    (q, c), = p.labels
    for z in (-1, 0, 37):
        x = p.r + (z << p.bits)
        for k, b in arms:
            grade, y = iterate(3**k*x + b, p.bits)
            demand((grade+k, y) == (q, 3**q*z+c))
    return p


def correct(a: int, b: int, t: int, m: int, n: int) -> tuple[int, int]:
    demand(0 < b <= a)
    f, g = a, b
    bits: list[int] = []
    while f >= 2*g:
        bits.append(0)
        g *= 2
    h = len(bits)
    for _ in range(t):
        bits.append(1)
        f = 3*f-g
        g *= 2
        if f >= 2*g:
            bits.append(0)
            g *= 2
        demand(g <= f < 2*g)
    j = len(bits)
    demand(4*j <= 4*h + 5*t + 3 and j+2 <= m)
    if ((n << (m-j))-1) % 3 == 0:
        bits.append(0)
    bits.append(1)
    bits.extend([0]*(m-len(bits)))
    carry, power = 0, 1
    for bit in reversed(bits):
        carry = 2*carry+bit*power
        if bit:
            power *= 3
    demand(sum(bits) == t+1 and power == 3**(t+1))
    demand(((n << m)-carry) % 3 != 0)
    demand(0 < power*a-b*carry < 6*(b << j))
    return carry, j


def translation(p: Prefix, k: int, depth: int, n: int, u: int, v: int) -> int:
    (grade, endpoint), = p.labels
    j = p.bits
    residual = depth-grade
    m = ((1 << (j+1))*3**residual).bit_length()
    c = (endpoint << j) - 3**grade*p.r
    a = (v*n << (m+j)) - 3**residual*(v*c + 3**grade*u)
    b = (3**residual*v) << j
    carry, _ = correct(a, b, residual-1, m, n)
    den = 3**depth
    q = den*p.r+(((n << m)-carry - 3**residual*endpoint) << j)
    demand(q % 3 != 0 and valuation(q) == k)
    demand(0 < (v*q-den*u) << ((depth+3)//4) < den*v)
    demand(j+m <= 2*depth)
    for x in range(1, 2**k+1):
        num, odd_den, ordinary = den*x+q, den, x
        for i in range(j+m):
            demand(num != odd_den*n)
            if i < k:
                demand(num % 2 == ordinary % 2)
                ordinary = iterate(ordinary, 1)[1]
            if i == j:
                demand((num, odd_den) == ((n << m)-carry, 3**residual))
            if num % 2:
                demand(odd_den > 1)
                odd_den //= 3
                num += odd_den
            num //= 2
        demand((num, odd_den) == (n, 1))
    return j+m


def main() -> None:
    for h in (3, 5, 8):
        arms = {(a,b) for a in range(h+1) for b in range(-2**h,2**h+1)}
        p = synchronize(arms, h, 29+h)
        print(f"H={h} arms={len(arms)} bits={p.bits} grade={next(iter(p.labels))[0]}")
    k = 3
    p = Prefix({(0,x) for x in range(2**k+1)})
    for i in range(20):
        p.add((614408 >> i) & 1)
    demand(p.labels == {(8,3845)})
    for depth in (max(512,64*p.bits), max(512,64*p.bits)+7):
        clocks = {translation(p,k,depth,n,u,v) for n,u,v in
                  ((1,0,1), (2,-1,1), (5,1,1), (8,-1,3))}
        demand(len(clocks) == 1)
        print(f"K={k} J={p.bits} P={depth} s={clocks.pop()} input-target pairs=32")


if __name__ == "__main__":
    main()
