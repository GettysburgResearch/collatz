"""Proof by finite exhaustion and a compiler for WIRE.md. Requires Python 3.10+."""
from functools import cache
from itertools import combinations, product
import critical as f


class Router:
    """A column is (C, chronological bits in a little-endian integer)."""
    def __init__(self, k, s, initial, radius):
        self.k, self.s = k, s
        self.initial, self.radius = initial, radius
        B, M = self.B, self.M = 2**k, 3**s
        self.inv = pow(M, -1, B)
        columns = []
        for places in combinations(range(k), s):
            c = sum(3**(s-1-j) << i for j, i in enumerate(places))
            columns.append((c, sum(1 << i for i in places)))
        assert len(columns) == __import__("math").comb(k, s)
        mod_b = {c % B: c for c, _ in columns}
        assert len(mod_b) == len(columns)
        # Independent real trajectory check of every column.
        for c, w in columns:
            z = -c * self.inv % B
            x = z
            for j in range(k):
                assert (x & 1) == (w >> j & 1)
                x = f.step(x)
            assert B*x == M*z+c

        # Positions set in "support" are precisely the distinct ternary residues.
        residues = self.residues = {c % M: c for c, _ in columns}
        buf = bytearray((M+7)//8)
        for i in residues:
            buf[i//8] |= 1 << (i % 8)
        support = int.from_bytes(buf, "little")
        full = (1 << M) - 1
        doubled = support | (support << M)
        mask = 0
        for i in residues:
            mask |= (doubled >> i) & full
        assert mask == full
        self.span = max(c for c, _ in columns) - min(c for c, _ in columns)
        assert self.span <= (M-B)*radius

        # Forward search from difference 1. Store witnesses as sequences of pairs.
        paths = {1: ()}
        sizes = []
        for j in range(initial):
            nxt = {}
            for e, path in paths.items():
                for a, _ in columns:
                    b = mod_b.get((a-M*e) % B)
                    if b is not None:
                        d, rem = divmod(M*e+b-a, B)
                        assert rem == 0
                        nxt[d] = path + ((a, b),)
            paths = nxt
            sizes.append(len(paths))
        assert all(d in paths for d in range(-radius, radius+1))
        self.paths = paths
        print(f"{k}/{s}: {len(columns)} columns, {len(residues)} ternary residues, "
              f"{M} differences covered, span {self.span}, sizes {sizes}, radius {radius}")

    def inverse(self, d):
        """Produce a predecessor and both column constants."""
        target = self.B * d % self.M
        for u, a in self.residues.items():
            b = self.residues.get((u+target) % self.M)
            if b is not None:
                e, rem = divmod(self.B*d+a-b, self.M)
                assert not rem
                return e, (a, b)
        raise AssertionError("difference cover missing")

    def path(self, d, extra):
        """Fixed length depends only on extra, not d. Integer capacity test."""
        B, M, R = self.B, self.M, self.radius
        assert B**extra * ((M-B)*abs(d) - self.span) <= M**extra * ((M-B)*R - self.span)
        tail = []
        for _ in range(extra):
            d, edge = self.inverse(d)
            tail.append(edge)
        assert abs(d) <= R
        return self.paths[d] + tuple(reversed(tail))

    def row(self, d, extra):
        a0, b0, e = 0, 0, 1
        mult = den = 1
        for a, b in self.path(d, extra):
            assert (self.M*e+b-a) % self.B == 0
            e = (self.M*e+b-a)//self.B
            a0 = self.M*a0+den*a
            b0 = self.M*b0+den*b
            mult *= self.M
            den *= self.B
        assert e == d and mult+b0-a0 == den*d
        r = -a0*pow(mult, -1, den) % den
        w = (mult*r+a0)//den
        k, s = self.k*(self.initial+extra), self.s*(self.initial+extra)
        assert f.walk(r, k) == (w, s)
        assert f.walk(r+1, k) == (w+d, s)
        return k, s, r, w


@cache
def fast():
    return Router(18, 12, 3, 400)


def predecessor(rows, x, prec):
    """Preimage of an anchor modulo 2**prec. Each row has (k,s,r,w)."""
    for k, s, r, w in reversed(rows):
        x = r + (((x-w)*pow(3, -s, 1 << prec) % (1 << prec)) << k)
        prec += k
    return x, prec


def suffix_coordinate(rows):
    return predecessor([r[:4] for r in rows], 0, 1)


def and_rows(x, y):
    # Word 1, 21122, 11, 21122 on x,y,x,y. Identity unless x=y=1.
    # Its output label is x AND y.
    prefix_shape = [(1, 0), (2, 1), (1, 1), (1, 1), (2, 1), (2, 1),
                    (1, 0), (1, 0), (2, 1), (1, 1), (1, 1), (2, 1), (2, 1)]
    return [f.ORIGINAL[a*(x, y)[i]][:4] for a, i in prefix_shape]


def example():
    # Both suffix positions use the computed AND with a fresh input between them.
    def suffix(z, b):
        return [f.ORIGINAL[z], f.ORIGINAL[2*b], f.ORIGINAL[z]]

    low, h = suffix_coordinate(suffix(0, 0))
    high, _ = suffix_coordinate(suffix(1, 0))
    d = (high-low) % (1 << h)
    k, s, r, w = wire = fast().row(d, h)
    observed = {}
    for x, y, b in product(range(2), repeat=3):
        # Encoder has no AND gate. Only the checker below reads x*y.
        prefix = and_rows(x, y)
        target, _ = suffix_coordinate(suffix(0, b))
        seed, n = predecessor(prefix + [wire], target, h)
        observed[x, y, b] = seed
        seed += 1 << n
        t = 59*len(prefix)
        z = x*y
        before, count = f.walk(seed, t)
        assert count == 34*len(prefix)
        assert before % (1 << k) == (r+z) % (1 << k)
        after, count = f.walk(before, k)
        assert count == s
        expected, _ = suffix_coordinate(suffix(z, b))
        assert after % (1 << h) == expected
        state = 0
        for row in suffix(z, b):
            assert (after-f.D[state]) % (1 << 59) == row[2]
            after, count = f.walk(after, 59)
            assert count == 34
            state = int(row[4][state])
        assert after % 2 == f.D[state] % 2
    for key, seed in observed.items():
        zero = observed[0, 0, 0]
        assert (seed - zero - sum(v*(observed[idx]-zero) for v, idx in
                                  zip(key, ((1,0,0),(0,1,0),(0,0,1))))) % (1 << n) == 0
    print(f"AND reused twice: 8 inputs, {k} writer steps, {h} suffix bits, "
          f"{n+1} seed bits, additive encoding.")


if __name__ == "__main__":
    assert __debug__, "Run without -O"
    r = Router(14, 9, 6, 200)
    for d in [-200, 0, 200, 1 << 100, -(1 << 100)]:
        r.row(d, 4*abs(d).bit_length())
    r = fast()
    for bits in [0, 1, 8, 128, 512]:
        for d in [0, (1 << bits)-1, 1-(1 << bits)]:
            r.row(d, bits)
    example()
