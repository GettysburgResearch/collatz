"""Exact arithmetic tests and a decision procedure for CommonBase.md. Python 3."""
from itertools import product
from random import Random


class CommonBase:
    """rows[r] is (exponent of the slope, image of least positive representative)."""

    def __init__(self, base, rows):
        self.b, self.M = base, len(rows)
        self.rows = rows
        self.a = [r or self.M for r in range(self.M)]
        self.drop = {}
        self.edge = {}
        assert self.b >= 2 and self.M >= 1
        for p, z in self.rows:
            assert z > 0 and self.M % self.b ** max(0, -p) == 0
        while True:
            old = len(self.drop)
            for r in range(self.M):
                if r in self.drop:
                    continue
                t, h, z = self.try_block(r)
                if h < 0:
                    self.drop[r] = (t, -h, z)
                    assert self.M % self.b ** (-h) == 0
            if len(self.drop) == old:
                break
        for r in range(self.M):
            if r not in self.drop:
                t, h, z = self.try_block(r)
                assert h >= 0 and z % self.M not in self.drop
                self.edge[r] = t, h, z

    def step(self, x):
        r = x % self.M
        p, z = self.rows[r]
        k = x - self.a[r]
        if p >= 0:
            return z + k * self.b ** p
        return z + k // (self.b ** (-p))

    def try_block(self, r):
        h, z = self.rows[r]
        t = 1
        while h >= 0 and z % self.M in self.drop:
            s = z % self.M
            duration, q, out = self.drop[s]
            t += duration
            h -= q
            z = out + (z - self.a[s]) // (self.b ** q)
        return t, h, z

    def decide(self, x, target):
        """Return (hits target, has finite orbit) by the proof in §§3-4."""
        assert x > 0 and target > 0
        seen = set()
        hit = (x == target)
        while x % self.M in self.drop:
            if x in seen:
                return hit, True
            seen.add(x)
            t, q, z = self.drop[x % self.M]
            for _ in range(t):
                x = self.step(x)
                hit |= x == target
        starts = {}
        while x % self.M not in starts:
            r = x % self.M
            starts[r] = x
            for _ in range(self.edge[r][0]):
                x = self.step(x)
                hit |= x == target
        u = starts[x % self.M]
        assert x >= u
        if x == u:
            return hit, True
        # Divergent. Earlier cycles were already checked.
        anchor = x % self.M
        while not hit:
            low = x
            before = x
            while True:
                for _ in range(self.edge[x % self.M][0]):
                    x = self.step(x)
                    low = min(low, x)
                    hit |= x == target
                if x % self.M == anchor:
                    break
            assert x > before
            if low > target:
                break
        return hit, False

    def validate(self):
        """Check the predicted stopping time, endpoint lift and carry formula."""
        for r, a in enumerate(self.a):
            if r in self.drop:
                t, q, out = self.drop[r]
                exponent = -q
            else:
                t, exponent, out = self.edge[r]
            for k in (0, 1, 7, 1_000_000):
                start = x = a + k * self.M
                h = 0
                for _ in range(t):
                    assert h >= 0
                    h += self.rows[x % self.M][0]
                    x = self.step(x)
                assert h == exponent
                if h < 0:
                    den = self.b ** (-h)
                    assert x == out + k * self.M // den
                    d = out - a // den
                    for c in (-2, 0, min(3, start - 1)):
                        n, v = divmod(start - c, den)
                        assert x == n + (v + c) // den + d
                else:
                    assert x == out + k * self.M * self.b ** h


def tables():
    # Every even selector on these moduli, with both listed affine formulas.
    for M in (2, 4, 6, 8, 10, 12):
        for code in range(1 << (M // 2)):
            rows = []
            for r in range(M):
                a = r or M
                if a % 2 or code >> (r // 2) & 1:
                    rows.append((1, 2 * a + 2))
                else:
                    rows.append((-1, a // 2))
            yield CommonBase(2, rows)
    # Every slope pattern below, with positive random representative images.
    rng = Random(80426)
    for b, M, P in ((2, 4, (-2, -1, 0, 1, 2)), (3, 3, (-1, 0, 1, 2))):
        for pattern in product(P, repeat=M):
            yield CommonBase(b, [(p, rng.randrange(1, 2 * M + 1)) for p in pattern])
    for b, M in ((3, 9), (2, 12), (6, 36)):
        for _ in range(60):
            yield CommonBase(b, [(rng.randrange(-2, 3), rng.randrange(1, M + 1))
                                 for _ in range(M)])


def main():
    count = n = bounded = hits = drops = edges = 0
    for F in tables():
        F.validate()
        count += 1
        drops += len(F.drop)
        edges += len(F.edge)
        for x in (1, 2, 3, 4, 5, 7, 11, 17, 40, 93, 170, 1001):
            y = x
            seen = set()
            # A repetition is a certificate. No nontermination assumption
            # is made from a finite prefix of a direct trajectory.
            for _ in range(512):
                if y in seen:
                    break
                seen.add(y)
                y = F.step(y)
            repeat = y in seen
            bounded += repeat
            for target in (1, 7, 17):
                n += 1
                hit, finite = F.decide(x, target)
                hits += hit
                if repeat:
                    assert finite and (target in seen) == hit
                if target in seen:
                    assert hit
                if hit and target not in seen:
                    # Verify a late claimed hit by actual simulation.
                    assert not repeat
                    while y != target:
                        assert y not in seen
                        seen.add(y)
                        y = F.step(y)
    print(count, 'maps,', drops, 'drop records,', edges, 'no-drop edges')
    print(n, 'launch/target decisions,', hits, 'hits checked,',
          bounded, 'launches with a direct repeat within 512 steps')


if __name__ == '__main__':
    main()
