"""Finite arithmetic tests for RETURN, COMPRESSION, SEAM and the audit notes.

These do not test existence of low-rank fits, a Subspace Theorem threshold
or any all-depth orbit statement. Run using python3 -B check_dual.py.
"""

from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, lcm, prod


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def order(z, p):
    z = F(z)
    require(z, "finite valuation at zero")
    v = 0
    a, b = z.numerator, z.denominator
    while a % p == 0:
        v += 1
        a //= p
    while b % p == 0:
        v -= 1
        b //= p
    return v


def affine(word):
    a, c = 1, 0
    for j, bit in enumerate(word):
        a *= 3**bit
        c = 3**bit * c + (bit << j)
    return a, c


def run(z, word):
    a, c = affine(word)
    return F(a * z + c, 1 << len(word))


def orbit(z, n):
    xs = [z]
    for _ in range(n):
        x = xs[-1]
        xs.append((3 * x + 1) // 2 if x % 2 else x // 2)
    return xs


def ordinary(word):
    a, c = affine(word)
    m = 1 << len(word)
    x = m + (-c * pow(a, -1, m)) % m
    xs = orbit(x, len(word))
    require(tuple(z % 2 for z in xs[:-1]) == tuple(word), "parity lifting")
    return xs


def splits():
    by_input = defaultdict(set)
    tested = repeated = 0
    for length in range(1, 8):
        maps = [[], []]
        for word in product(range(2), repeat=length):
            a, c = affine(word)
            require(c % 2 == word[0], "intercept parity")
            maps[word[0]].append((a, c))
        for (a, c), (b, d) in product(*maps):
            if a == b:
                require(c != d, "parallel distinct maps")
                continue
            z = F(d - c, a - b)
            require(a * z + c == b * z + d, "split solution")
            depth = -order(z, 2)
            require(1 <= depth and (1 << depth) <= 4 * length,
                    "binary split depth")
            by_input[z].add(length)
            tested += 1
    for z, lengths in by_input.items():
        for h in range(min(lengths), 5):
            for word in product(range(2), repeat=h):
                y = run(z, word)
                require(order(y, 2) == order(z, 2) - h, "negative-order transport")
                for new_length in by_input.get(y, ()):
                    require(new_length >= 1 << (h - 1), "second return")
                    repeated += 1
    require(repeated > 0, "nonvacuous second returns")
    # A false strengthening with the modulus-size condition dropped.
    require((2 * 2 + 1) % 5 == 0 and (pow(2, 4, 5) - 1) % 5 == 0,
            "two one-step splits four dates apart modulo five")
    return tested, repeated


def telescope():
    count = 0
    for x in range(1, 90):
        xs = orbit(x, 12)
        bits = [z % 2 for z in xs[:-1]]
        for s, t in combinations(range(1, 12), 2):
            starts = (0, s, t)
            ends = (s, t, 12)
            inputs = [F(-3, 2), F(t, 2 * s), F(-x, s + t)]
            outputs = [run(z, bits[a:b])
                       for z, a, b in zip(inputs, starts, ends)]
            clocks = [F(1 << j, 3**sum(bits[:j])) for j in ends]
            lhs = x - inputs[0] + sum(clocks[i] * (outputs[i] - inputs[i + 1])
                                      for i in range(2))
            rhs = clocks[-1] * (xs[-1] - outputs[-1])
            require(lhs == rhs, "telescoping sign")
            den = prod(z.denominator for z in inputs + outputs)
            require(not lhs or order(den * lhs, 2) >= 12, "cleared 2-adic size")
            count += 1
    return count


def rank(rows):
    basis = {}
    for row in rows:
        a = list(row)
        for i in sorted(basis):
            if a[i]:
                pivot = basis[i]
                a = [pivot[i] * z - a[i] * y for z, y in zip(a, pivot)]
                g = gcd(*a)
                if g:
                    a = [z // g for z in a]
        if any(a):
            basis[next(i for i, z in enumerate(a) if z)] = a
    return len(basis)


def clocks():
    count = comparisons = 0
    for p in range(1, 9):
        for v in product(range(2), repeat=p):
            a, c = affine(v)
            z = F(c, (1 << p) - a)
            require(run(z, v) == z and z.denominator % 2, "periodic reference")
            b = [run(z, v[:i]) for i in range(p)]
            den = lcm(*(u.denominator for u in b))
            b_rank = rank([[int(b[(i + j) % p] * den) for j in range(p)]
                           for i in range(p)])
            require(all(max(abs(u.numerator), u.denominator) <= 6**b_rank
                        for u in b), "periodic reference height")
            cumulative = [0]
            for bit in v * 2:
                cumulative.append(cumulative[-1] + bit)
            e = rank([[3**cumulative[i + j] for j in range(p)] for i in range(p)])
            require(e * sum(v) % p == 0, "density denominator divides rank")
            for i in range(p):
                for j in range(p + 1):
                    q = cumulative[i + j] - cumulative[i]
                    require(abs(p * q - j * sum(v)) <= p * (e - 1),
                            "homogeneous count discrepancy")
                    comparisons += 1
            count += 1
    return count, comparisons


def det(a):
    if len(a) == 1:
        return a[0][0]
    return sum((-1)**j * z * det([row[:j] + row[j+1:] for row in a[1:]])
               for j, z in enumerate(a[0]))


def last_smith(a):
    n = len(a)
    minors = [abs(det([row[:j] + row[j+1:]
                       for row in a[:i] + a[i+1:]]))
              for i, j in product(range(n), repeat=2)]
    return abs(det(a)) // gcd(*minors)


def filter_coefficients(v, h):
    # Remainder of T^h modulo (T^p-2^p)(T^p-3^q), then rescale.
    p = len(v)
    a, b = 2**p, 3**sum(v)
    values = [0] * h + [1]
    for j in range(h, 2 * p - 1, -1):
        values[j - p] += values[j] * (a + b)
        values[j - 2 * p] -= values[j] * a * b
    return [values[j] << j for j in range(2 * p)]


def seam():
    a, h, step, width, n = 70, 36, 3, 4, 123
    seen = divisible = 0
    for p in range(1, 4):
        for v in product(range(2), repeat=p):
            template = (v * (n // p + 1))[:n]
            coeff = filter_coefficients(v, h)
            for mask in [(1,), (1, 1), (1, 0, 1)]:
                word = list(template)
                for i, value in enumerate(mask):
                    word[a + i] ^= value
                xs = ordinary(word)
                b = a + len(mask)
                mult, const = affine(template[a:b])
                defect = (xs[b] << (b - a)) - mult * xs[a] - const
                require(defect % 2 == 1, "odd seam defect")
                for delta in (0, 1):
                    t0 = b - h + delta
                    raw = []
                    scaled = []
                    for i in range(width):
                        raw.append([])
                        scaled.append([])
                        for j in range(width):
                            t = t0 + 2 * step * (i - j)
                            f = (xs[t+h] << h) - sum(c * xs[t+z]
                                                     for z, c in enumerate(coeff))
                            k = 0 if i < j else (1 << (a-t)) * 3**sum(template[b:t+h])
                            require(f == defect * k, "integer filter and triangle")
                            raw[-1].append(f)
                            scaled[-1].append(k)
                    require(last_smith(raw) == abs(defect) * last_smith(scaled),
                            "last Smith order scales by the defect")
                    for prime in [2, 3, 5, 7, 11]:
                        val = order(last_smith(raw), prime)
                        require(val <= order(defect, prime) + order(det(scaled), prime),
                                "last order upper bound")
                        if prime > 3:
                            require(val == order(defect, prime), "no auxiliary loss")
                            divisible += (val > 0)
                    seen += 1
    require(divisible, "nontrivial auxiliary prime")
    return seen, divisible


def examples():
    count = 0
    for n in range(24, 241, 3):
        a = 2 * (n // 4)
        v = ((1, 0) * n)[:n]
        word = v[:a] + (0, 1) + v[a+2:]
        xs = ordinary(word)
        for k in range(n - a - 1):
            mult, const = affine(v[a:a+2+k])
            d = (xs[a+2+k] << (2+k)) - mult * xs[a] - const
            require(d == 3**sum(v[a+2:a+2+k]), "swapped pair")
        b = n - a - 1
        m = 3**(n // 9) * 5**(n // 7)
        y = 1 << (b+1)
        z0 = -pow(3, -1, y) % y
        z = z0 + y * ((-pow(2, -1, m) - z0) * pow(y, -1, m) % m)
        xs = orbit(z << a, n)
        require([x % 2 for x in xs[:-1]] == [0]*a + [1] + [0]*b,
                "one hidden odd bit")
        require(all(((x << t) - xs[0]) % m == 0 for t, x in enumerate(xs)),
                "one geometric trajectory modulo a mixed odd modulus")
        x = (1 << (2 * n)) - 1
        require(min(orbit(x, 3*n)) == x, "Mersenne finite floor")
        count += 1
    return count



def fixed_examples():
    periodic = short = 0
    for length in range(1, 11):
        for bits in product(range(2), repeat=length):
            values = tuple(1 + b for b in bits)
            rows = [values[i:] + values[:i] for i in range(length)]
            d = rank(rows)
            require((d <= 2) == (values == rows[2 % length]),
                    "real positive rank-two period")
            periodic += 1
            short += d <= 2
    tail = [[1, 2], [2, 1]]
    require(det(tail) == -3 and rank(tail) == 2,
            "rational dimension of the known cycle")
    require(all((tail[i][j] - (-1)**(i + j)) % 3 == 0
                for i, j in product(range(2), repeat=2)),
            "one exceptional digit supports rank one")
    require(det(tail) % 9 != 0, "no exact rank-one fit at the next digit")
    longest = 0
    for initial in range(1, 10001):
        x = initial
        steps = 0
        while x != 1 and steps < 1000:
            x = (3*x + 1)//2 if x % 2 else x//2
            steps += 1
        require(x == 1, "bounded sample reaches the two-cycle")
        longest = max(steps, longest)
        y = orbit(x, 12)
        # Twice the tail equals 3 - (-1)^t, rank two even after shifts.
        require(all(2 * y[t] == 3 - (-1)**t for t in range(13)),
                "tail rank-two formula")
    return periodic, short, longest


if __name__ == "__main__":
    print("split pairs, repeat inputs", splits())
    print("reference telescopes", telescope())
    print("periodic words, count comparisons", clocks())
    print("triangles, nonzero auxiliary orders", seam())
    print("three control families, sizes each", examples())
    print("positive periodic words, rank at most two, longest sample", fixed_examples())
