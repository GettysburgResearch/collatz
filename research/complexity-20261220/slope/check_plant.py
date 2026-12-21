"""Exact finite checks for PLANT.md and parts of TRANSFER.md. Python >= 3.10."""
from fractions import Fraction

P = 149
Q = 94
J = 2**P - 3**Q
A0 = 2566213599890079247100182380850570814903146367393050461
D = J * A0 - 2**(P + 174)
WORD = "10011000111111100000111111100111001101110111111010111101110101001111111111100110010111101111011110010100000101111001101101011101110100111100100011001"


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def path(f, x, n):
    ans = [x]
    for _ in range(n):
        ans.append(f(ans[-1]))
    return ans


def letters(xs):
    return "".join(str(x & 1) for x in xs)


def base_checks():
    assert J > 1 and J % 2 and D > 0 and D % J
    assert len(WORD) == P and WORD.count("1") == Q and WORD[0] == WORD[-1] == "1"
    assert all(WORD != WORD[i:] + WORD[:i] for i in range(1, P))
    xs = path(shortcut, A0, P)
    assert letters(xs[:-1]) == WORD and xs[-1] == A0 - 2**174
    assert D == 2**P * xs[-1] - 3**Q * A0
    assert 6 * (3**Q - 106 * J) > J
    assert 5 * (xs[-1] - 106 * 2**174) < 2**174
    lower = Fraction(158496, 100000)
    assert 2**lower.numerator < 3**lower.denominator
    assert (1 - lower * Q / P) / (1 - lower / 2) < Fraction(1, 1600)
    for x in range(1, 4097):
        for _ in range(1000):
            if x == 1:
                break
            x = shortcut(x)
        assert x == 1


class Variant:
    def __init__(self, r, positive):
        assert r >= 174
        self.r = r
        self.positive = positive
        self.B = 2**r
        self.ell = r + P + 2
        k = 1
        for _ in range(r - 174):
            k = (k + J * (k & 1)) // 2
        self.k = k if k & 1 else k + J
        self.a, rem = divmod(2**P * self.B * self.k + D, J)
        assert not rem and self.k % 2 and 0 < self.k < 2 * J
        self.b = self.a - self.B * self.k
        self.s = self.b % self.B
        self.mask = self.a ^ self.b
        assert self.s * 2 * J >= self.B and self.a < 2**self.ell
        assert self.mask % (2 * self.B) == self.B

    def arg(self, x):
        if x % self.B != self.s:
            return x
        return x + self.k * self.B if self.positive else x ^ self.mask

    def inverse_arg(self, v):
        if v % self.B != self.s:
            return v
        return v - self.k * self.B if self.positive else v ^ self.mask

    def __call__(self, x):
        return shortcut(self.arg(x))

    def predecessors(self, y):
        yield 2 * y
        if y % 3 == 2:
            x = self.inverse_arg((2 * y - 1) // 3)
            if x > 0:
                yield x

    def binary_preimage(self, word, h):
        # Work on residues. An inverse of a missing ordinary image may be
        # negative before reduction and still be valid in the binary table.
        modulus = 2**self.ell
        x = h % modulus
        for letter in reversed(word):
            modulus *= 2
            if letter == "1":
                # Solve 3v = 2x-1 modulo the current power of two.
                v = 2 * x - 1
                while v % 3:
                    v += modulus
                x = self.inverse_arg(v // 3) % modulus
            else:
                x = 2 * x
        return x


def check_cycle(u):
    B, a, b = u.B, u.a, u.b
    assert path(shortcut, a, P)[-1] == b
    xs = path(u, b, P)
    assert xs[-1] == b and len(set(xs[:-1])) == P
    assert all(x > 0 for x in xs)
    assert letters(xs[:-1]) == WORD
    assert [i for i, x in enumerate(xs[:-1]) if x % B == u.s] == [0]
    assert 2 * b not in xs and b % 3
    assert path(u, 5, 4)[-1] == 1
    assert letters(path(u, b, u.r - 1)) == (WORD * (u.r // P + 1))[:u.r]
    if u.r == 174:
        assert u.k == 1 and a == A0
    for z in (0, 1, 2, 105, 106, 107, u.k - 1, u.k, u.k + 1, a // B, b // B):
        x = u.s + z * B
        assert u.inverse_arg(u.arg(x)) == x
        assert x in set(u.predecessors(u(x)))
        expected = 1 if u.positive and z < u.k else 2
        assert len(list(u.predecessors(shortcut(x)))) == expected
        assert u(x) - shortcut(x) == 3 * (u.arg(x) - x) // 2
        for shift in (1, 4, u.r - 1, u.r, u.r + 1, u.ell):
            jump = u(x + (1 << shift)) - u(x)
            assert jump % (1 << shift) == 1 << (shift - 1)
    if u.r >= 2 * P + 1:
        for y in (5, 2 * b):
            w = letters(path(shortcut, y, 2 * P - 1))
            assert w[:P] != w[P:]


def check_intercept(u, word, h):
    m = len(word)
    x = u.binary_preimage(word, h)
    xs = path(u, x, m)
    assert letters(xs[:-1]) == word and xs[-1] % 2**u.ell == h
    intercept = changed = 0
    for i, y in enumerate(xs[:-1]):
        delta = u.arg(y) - y
        changed += bool(delta)
        intercept *= 3 if y & 1 else 1
        intercept += ((y & 1) + 3 * delta) << i
    q = word.count("1")
    assert xs[-1] * 2**m == 3**q * x + intercept
    lifted = path(u, x + 3 * 2**(m + u.ell), m)
    assert lifted[-1] - xs[-1] == 2**u.ell * 3**(q + 1)
    return x, intercept, changed


def check_blocks(u):
    m = 8
    hits = 0
    for h in (0, 1, u(u.b), u(u.s), u(u.s + u.B), shortcut(u.s)):
        h %= 2**u.ell
        seen = set()
        launches = set()
        for i in range(2**m):
            word = format(i, f"0{m}b")
            x, intercept, n = check_intercept(u, word, h)
            key = (word.count("1"), intercept % 2**m)
            assert key not in seen
            seen.add(key)
            launches.add(x % 2**m)
            hits += n
        assert len(launches) == 2**m
    assert hits
    if u.r >= 768:
        g = 2 * P + 4
        prefix = (WORD * (u.r // P + 1))[:u.r]
        # A real perturbation before a guarded switch.
        data = [check_intercept(u, prefix + "0" * g + pair + "0" * g, 7)
                for pair in ("01", "10")]
        assert data[0][2] == data[1][2] and data[0][2] > 0
        assert data[0][1] - data[1][1] == 2**(len(prefix) + g)
    return hits


def check_rows(u, y, depth):
    # Rows are built by prefixing. Compare the exact weighted increment,
    # including the forbidden low scores and any missing odd predecessor.
    row = {y: 0}
    for t in range(depth):
        new_row = {}
        increment = 0
        for x, grade in row.items():
            pred = list(u.predecessors(x))
            active = 11 * t - 20 * grade > 9
            has_odd = (x % 3 == 2)
            if has_odd and u.positive:
                v = (2 * x - 1) // 3
                has_odd = v % u.B != u.s or v >= u.s + u.k * u.B
            increment += 3**grade * (3 * int(has_odd and active) - 1)
            for z in pred:
                new_grade = grade + (z & 1)
                if 11 * (t + 1) <= 20 * new_grade:
                    continue
                assert z not in new_row and u(z) == x
                new_row[z] = new_grade
                xs = path(u, z, t + 1)
                assert xs[-1] == y and letters(xs[:-1]).count("1") == new_grade
                if y in (5, 2 * u.b) and t + 1 <= u.r - 2 * P:
                    assert all(s % u.B != u.s for s in xs[:-1])
        old_sum = sum(3**j for j in row.values())
        new_sum = sum(3**j for j in new_row.values())
        assert new_sum == 2 * old_sum + increment
        row = new_row
    return len(row)


def main():
    base_checks()
    for r in (174, 175, 199, 360, 768):
        for positive in (True, False):
            u = Variant(r, positive)
            check_cycle(u)
            hits = check_blocks(u)
            rows = [check_rows(u, y, 16) for y in (5, 2 * u.b, shortcut(u.s) // 2)]
            print(r, "+" if positive else "xor", "changed departures", hits, "row sizes", rows)


if __name__ == "__main__":
    main()
