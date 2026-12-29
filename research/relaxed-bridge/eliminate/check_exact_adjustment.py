"""Finite diagnostics for ExactAdjustment.md, using exact integer arithmetic."""

from math import gcd, lcm
from random import Random


def require(condition, subject):
    if not condition:
        raise ValueError(subject)


def split(n, prime):
    val = 0
    while n % prime == 0:
        n //= prime
        val += 1
    return val, n


def primes(q):
    for ell in range(2, q + 1):
        if q % ell == 0:
            yield ell
            q = split(q, ell)[1]


def forward(n, steps):
    odds = 0
    for _ in range(steps):
        if n % 2:
            odds += 1
            n = 3 * n + 1
        n //= 2
    return n, odds


def action(t, labels, q):
    for g in labels:
        t = (pow(2, g, q) * t - 1) * pow(3, -1, q) % q
    return t


class Template:
    def __init__(self, M, s):
        self.M = M
        self.s = s
        m, odd = split(M, 2)
        v, q = split(odd, 3)
        target, p = forward(s, m)
        self.m, self.q, self.target, self.p = m, q, target, p
        d = next(i for i in range(1, q + 1) if pow(2, i, q) == 1 % q)
        P = 3 ** (1 + max(p + v, split(d, 3)[0]))
        self.P = P
        self.L = L = lcm(2 * (P // 3), d)
        require(L <= 2 * 3 ** (p + v) * d, "order bound")
        require((pow(2, L, 3 * P) - 1) % P == 0 and pow(2, L, 3 * P) != 1,
                "exact ternary valuation")
        self.log = {pow(2, i, P): i for i in range(2 * (P // 3))}
        require(len(self.log) == 2 * (P // 3), "power orbit")
        N = 1 + (q - 1).bit_length()
        for a in range(1, q):
            hits = 0
            for _ in range(L):
                hits += 4 * min(a, q - a) >= q
                a = 2 * a % q
            require(hits * N >= L, "doubling frequency")
        self.switches = []
        for ell in primes(q):
            loop = self.switch_loop(ell)
            orders = ([(2, 1)] + loop, loop + [(2, 1)])
            l0, l1 = [[g for g, _ in word] for word in orders]
            require(sum(l0) == sum(l1) and len(l0) == len(l1) <= 4,
                    "switch clocks")
            diff = (action(0, l1, ell) - action(0, l0, ell)) % ell
            require(diff and all((action(t, l1, ell) - action(t, l0, ell))
                                 % ell == diff for t in range(ell)),
                    "translation modulo prime")
            self.switches.extend([orders] * (4 * N * N))
        self.D = 5 + sum(len(pair[0]) + 2 for pair in self.switches)
        require(self.D <= 29 * N ** 3, "length bound")

    def adjust(self, total, start=1):
        """Two labels from start to 1 modulo P with the specified total."""
        k = self.log[(pow(2, total, self.P) * start - 12) % self.P]
        x = 4 * pow(2, -k, self.P) % self.P
        return [((total - k) % self.L, x), (k, 1)]

    def switch_loop(self, ell):
        # Enumerate words to length three without constructing a paired graph.
        for g in range(self.L):
            if pow(2, g, self.P) == 4 % self.P and action(1, [g], ell) != 1:
                return [(g, 1)]
        for x in range(1, self.P):
            if x % 3 == 0:
                continue
            prefix = [] if x == 1 else [(self.log[(1 + 3 * x) % self.P], x)]
            for total in range(self.L):
                word = prefix + self.adjust(total, x)
                if action(1, [g for g, _ in word], ell) != 1:
                    return word
        raise ValueError("no switching loop on this test")

    def route(self, z, S, rng):
        """Recover one set of switch choices by direct finite subset sums."""
        q, L, P = self.q, self.L, self.P
        entry = [(self.log[4 * pow(z, -1, P) % P], 1)]
        y = (1 + 3 * self.target) * pow(4, -1, P) % P
        exit_path = [(self.log[(1 + 3 * y) % P], y), (2, None)]
        for _ in range(100):
            route = []
            sums = {0: 0}
            suffix = sum(g for g, _ in exit_path)
            length = len(exit_path)
            for j, pair in enumerate(self.switches[::-1]):
                total = rng.randrange(L)
                pad = self.adjust((total - suffix) % L)
                length += len(pad)
                d = [action(0, [g for g, _ in word], q) for word in pair]
                delta = (d[1] - d[0]) * pow(2, total, q) * pow(3, -length, q) % q
                sums.update({(t + delta) % q: mask | (1 << j)
                             for t, mask in sums.items()})
                route.append((pair, pad))
                suffix = total + sum(g for g, _ in pair[0])
                length += len(pair[0])
            if len(sums) == q:
                break
        else:
            raise ValueError("no covering template in sample")
        head = entry + self.adjust((S - self.m - suffix - entry[0][0]) % L)

        def assemble(mask):
            path = head[:]
            for j in reversed(range(len(route))):
                pair, pad = route[j]
                path += pair[(mask >> j) & 1] + pad
            return path + exit_path

        shift = action(z, [g for g, _ in assemble(0)], q)
        path = assemble(sums[(self.target - shift) % q])
        labels = [g for g, _ in path]
        require(len(path) == self.D and (sum(labels) + self.m - S) % L == 0,
                "label count and total")
        require(action(z, labels, q) == self.target % q, "final q coordinate")
        return path

    def verify(self, z, b, extra, rng):
        require(z > 0 and gcd(z, 6) == 1 and b >= 12 and extra >= 0, "inputs")
        P, L, G = self.P, self.L, self.m + b
        S = self.m + self.D * (G + 3 * L) + extra
        labels = self.route(z, S, rng)
        gaps = []
        a = z
        for g, y in labels[:-1]:
            h0 = G + (g - G) % L
            choices = [h for h in (h0, h0 + L, h0 + 2 * L)
                       if (pow(2, h, 3 * P) * (a % (3 * P)) - 1) % (3 * P) == 3 * y]
            require(len(choices) == 1, "lift multiplicity")
            h = choices[0]
            a = ((a << h) - 1) // 3
            gaps.append(h)
        last = S - self.m - sum(gaps)
        require(last >= G and (last - 2) % L == 0, "last lift")
        gaps.append(last)
        u, rem = divmod((a << last) - 1, 3)
        require(not rem and (u - self.target) % ((P // 3) * self.q) == 0,
                "terminal congruence")
        w = self.s + (((u - self.target) // (3 ** self.p)) << self.m)
        require(w > 0 and w % self.M == self.s, "launch residue")
        v, p = forward(w, self.m)
        require((v, p) == (u, self.p), "parity prefix")
        for h in reversed(gaps):
            require(v % 2 == 1, "odd departure")
            nxt = (3 * v + 1) >> h
            require(nxt << h == 3 * v + 1, "exact clock")
            v = nxt
        require(v == z and sum(gaps) + self.m == S, "actual endpoint")
        actual = w * 3 ** (self.D + self.p)
        upper = z << S
        require(actual < upper and ((upper - actual) << b) <= 6 * upper,
                "relative size")
        return S


def main():
    rng = Random(32901)
    trials = letters = clocks = 0
    for M, s in [(1, 0), (2, 1), (3, 0), (8, 7), (27, 14), (36, 7),
                 (5, 1), (7, 3), (13, 5), (19, 11), (20, 3), (25, 15),
                 (28, 5), (35, 34), (42, 4), (55, 27), (91, 0)]:
        template = Template(M, s)
        for z, b, extra in [(1, 12, 0), (55, 23, 71), (2**37 - 1, 15, 1)]:
            clocks += template.verify(z, b, extra, rng)
            letters += template.D
            trials += 1
    print(f"{trials} placements, {letters} inverse letters, {clocks} exact shortcuts")


if __name__ == "__main__":
    main()
