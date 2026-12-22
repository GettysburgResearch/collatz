"""Bounded exact checks for the ancestor jump argument. Standard library only."""
from collections import Counter, defaultdict
from dataclasses import dataclass
from fractions import Fraction as F
from itertools import product
from math import comb


def require(condition, *context):
    if not condition:
        raise AssertionError(context)


@dataclass(frozen=True)
class Word:
    bits: tuple
    n: int
    q: int
    D: int
    positive: bool
    ceiling: F
    ratio: F
    R: F


def make(bits):
    # Keep scores in multiplicative coordinates. No floating comparisons.
    a, d, minimum = 1, 0, F(1)
    positive = True
    for i, bit in enumerate(bits):
        if bit:
            a *= 3
            d = 3 * d + 2**i
        multiplier = F(a, 2**(i+1))
        positive &= multiplier > 1
        minimum = min(minimum, multiplier)
    ratio = F(a, 2**len(bits))
    return Word(bits, len(bits), sum(bits), d, positive, ratio / minimum, ratio, F(d, a))


def inverse(y, bits):
    # Independent backward division on an ordinary representative.
    for bit in reversed(bits):
        y *= 2
        if bit:
            y, r = divmod(y - 1, 3)
            if r:
                return None
    return y


def mod_fraction(x, modulus):
    return x.numerator * pow(x.denominator, -1, modulus) % modulus


def generate(bits, g, c, actual_known):
    """Run (3) from either input. Record the first fusion even at date 0."""
    k, translation = g, F(c)
    fusion = 0 if (k, translation) == (0, 0) else None
    other = []
    for i, bit in enumerate(bits, 1):
        require(translation.denominator % 2 == 1)
        alt = bit ^ (translation.numerator % 2)
        other.append(alt)
        e, f = (bit, alt) if actual_known else (alt, bit)
        k += e - f
        translation = (3**e * translation + e - F(3)**k * f) / 2
        if fusion is None and (k, translation) == (0, 0):
            fusion = i
    return tuple(other), fusion


def match_check(rows):
    seen, late, negative, ties = 0, 0, 0, 0
    for n, row in enumerate(rows[1:], 1):
        for v in row:
            if not v.positive:
                continue
            by_count = defaultdict(set)
            for u in row:
                g = v.q - u.q
                if g < 0 or u.ceiling > v.ratio:
                    continue
                c, rem = divmod(v.D - u.D, 3**u.q)
                if rem:
                    continue
                # This c fixes one older endpoint class. Pick a positive lift.
                z = c % 3**g + (abs(c) + 1) * 3**g
                require((3**u.q * z + u.D - v.D) % 3**v.q == 0)
                require(z == 3**g * ((z-c)//3**g) + c)
                predicted, j = generate(v.bits, g, c, False)
                require(predicted == u.bits and j is not None, u, v)
                require(generate(u.bits, g, c, True) == (v.bits, j))
                require(abs(c) <= j * 3**g and u.bits[j:] == v.bits[j:])
                # At one count, within one older endpoint class, D spacing is 3^q(v).
                group = by_count[g, c % 3**g]
                require(u.D not in group and all((d-u.D) % 3**v.q == 0 for d in group))
                group.add(u.D)
                seen += 1
                late += j == n
                negative += c < 0
                ties += g == 0 and c != 0
    require((seen, late, negative, ties) == (4218, 984, 0, 0))
    print(f"Equal-length matches {seen}, final-date fusions {late}, negative c {negative}, score ties {ties}")


def finite_history(rows):
    # Replace the infinite past by N bits and a uniform older endpoint modulo
    # 3^N. The tilted probability weights are kept as counts by odd count.
    n = len(rows) - 1
    mod = 3**n
    champions = [None] * mod
    tied = 0
    for row in rows:
        for v in row:
            if not v.positive:
                continue
            residue = v.D * pow(2**v.n, -1, 3**v.q) % 3**v.q
            for y in range(residue, mod, 3**v.q):
                prev = champions[y]
                if prev is None or (v.ratio, v.D) > (prev.ratio, prev.D):
                    champions[y] = v
    # Compare to an independent reverse tree. Include nonpositive words here.
    def best(y, left):
        winner = ()
        if left:
            children = [best(2*y, left-1) + (0,)]
            if y % 3 == 2:
                children.append(best((2*y-1)//3, left-1) + (1,))
            winner = max([winner] + children, key=lambda b: (lookup[b].ratio, lookup[b].D))
        return winner

    lookup = {v.bits: v for row in rows for v in row}
    for y, v in enumerate(champions):
        require(v.bits == best(y, n))
        require(inverse(y, v.bits) is not None)
    # Group histories by actual count, winning length and winning count.
    counts = Counter()
    for u in rows[n]:
        for z in range(3**(n-u.q)):
            y = (3**u.q*z + u.D) * pow(2**n, -1, mod) % mod
            v = champions[y]
            require(v.ratio >= u.ceiling)
            if v.n == n:
                c, rem = divmod(v.D-u.D, 3**u.q)
                g = v.q-u.q
                require(not rem and c % 3**g == z % 3**g)
                require(generate(u.bits, g, c, True)[0] == v.bits)
                tied += g == 0 and c > 0
            counts[u.q, v.n, v.q] += 3**u.q
    require(sum(counts.values()) == 2**n * mod and tied == 0)
    # Check strict left/right jump indexing without approximating p or rho.
    # For phase {pj}, the threshold r-{pj} has multiplier 3^(r+floor(pj))/2^j.
    for j in range(1, n+1):
        floor_pj = max(k for k in range(j+1) if 3**k < 2**j)
        for r in range(1, n+1):
            threshold = F(3**(r+floor_pj), 2**j)
            difference = Counter()
            expected = Counter()
            for (a, m, q), mass in counts.items():
                ratio = F(3**q, 2**m)
                difference[a] += mass * ((ratio <= threshold) - (ratio < threshold))
                if m == j and q == r + floor_pj:
                    expected[a] += mass
            require(difference == expected)
    print(f"Depth {n}, {mod} endpoint classes, {sum(counts.values())} word/lift pairs, {tied} reduced tie cases")


def ballot_check(rows):
    # Verify n P^+ recurrence after division by the common count weight.
    positive = [Counter(w.q for w in row if w.positive) for row in rows]
    cells = 0
    for n in range(1, len(rows)):
        for q in range(n+1):
            if 3**q <= 2**n:
                continue
            rhs = sum(number * comb(n-i, q-a)
                      for i in range(n) for a, number in positive[i].items()
                      if 0 <= q-a <= n-i and 3**a * 2**n < 3**q * 2**i)
            require(n * positive[n][q] == rhs)
            cells += 1
    print(f"Positive ballot coefficient cells {cells}")


if __name__ == "__main__":
    words = [[make(bits) for bits in product((0, 1), repeat=m)] for m in range(11)]
    ballot_check(words)
    match_check(words)
    finite_history(words[:9])
