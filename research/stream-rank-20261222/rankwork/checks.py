"""Finite arithmetic controls for BIAS, ROOTS, SPARSE and STRIDES.

Run with Python 3.11+ and no third-party dependencies. No assertions are
used in order to give the same checks under Python's optimized mode.
"""

from decimal import Decimal, localcontext
from fractions import Fraction
from itertools import product


def check(condition, label):
    if not condition:
        raise ArithmeticError(label)


def incidence(vectors):
    """Bit mask of a rank-one tensor on four two-element axes."""
    support = [[i for i in range(2) if vector & (1 << i)]
               for vector in vectors]
    return sum(1 << (8 * i + 4 * j + 2 * k + ell)
               for i, j, k, ell in product(*support))


def sign(table, mask):
    return 1 - 2 * ((table & mask).bit_count() % 2)


def check_translation():
    vectors = list(product(range(4), repeat=4))
    incidences = {y: incidence(y) for y in vectors}
    checked = 0
    tables = (0, 1, 0xFFFF, 0x000F, 0xA293, 0xBEEF, 0xB17C)
    for table in tables:
        raw_sum = sum(sign(table, m) for m in incidences.values())
        contractions = sum(
            all(sign(table, incidences[y + (e,)]) == 1 for e in (1, 2))
            for y in product(range(4), repeat=3)
        )
        check(raw_sum == 4 * contractions > 0, "bias and contractions")
        for x in product((1, 2), repeat=4):
            total = 0
            for y in vectors:
                terms = [1] * 4
                for subset in range(15):
                    mixed = tuple(x[i] if subset & (1 << i) else y[i]
                                  for i in range(4))
                    omitted = next(i for i in range(4)
                                   if not subset & (1 << i))
                    terms[omitted] *= sign(table, incidences[mixed])
                total += terms[0] * terms[1] * terms[2] * terms[3]
                checked += 1
            check(total == raw_sum * sign(table, incidences[x]),
                  "BIAS translation identity")
    print("translation summands", checked)


def shortcut(x):
    return (x if x % 2 == 0 else 3 * x + 1) // 2


def check_roots():
    roots = set()
    for start in range(1, 2**14 + 1):
        x = start
        path = []
        scores = []
        score = 0
        while x > 2:
            check(len(path) < 10000, "finite iteration cap")
            path.append(x)
            scores.append(score)
            score += -13 if x % 2 else 22
            x = shortcut(x)
        if not path:
            continue
        k = scores.index(max(scores))
        roots.add(path[k])
        prefix_record = float("-inf")
        qualifying = []
        for i, value in enumerate(scores):
            if value > prefix_record:
                prefix_record = value
                if all(later <= value for later in scores[i+1:]):
                    qualifying.append(i)
        check(qualifying == [k], "unique stopped record")
        check(path[k] >= 3 and path[-1] == 4, "clock boundary")
    print("stopped records through 16384", sorted(roots))


def check_differences():
    tested = 0
    for data in product((3, 5, 9), repeat=6):
        alternating = 0
        for bits in product((0, 1), repeat=3):
            x, y, z = (data[2*i+b] for i, b in enumerate(bits))
            slope = 3 * x*y*z + 8 * y*z - 2 * x + 13
            alternating += (-1)**sum(bits) * slope
        check(alternating == 3 * (data[0] - data[1])
              * (data[2] - data[3]) * (data[4] - data[5]),
              "mixed difference of coefficient")
        tested += 1
    print("multiaffine differences", tested)


def check_farey():
    tested = 0
    for M, Y in ((257, 128), (128, 257), (31, 251)):
        primes = [a for a in range(Y, 2*Y)
                  if all(a % t for t in range(2, a))]
        radius = Fraction(3, M*Y)
        for i in range(1, 501):
            beta = Fraction(i, 1024)
            fractions = []
            if beta <= radius:
                continue
            for a in primes:
                j = round(beta * a)
                if abs(beta - Fraction(j, a)) <= radius:
                    fractions.append(Fraction(j, a))
            check(len(fractions) == len(set(fractions)), "distinct fractions")
            check(len(fractions) <= 1 + 8 * radius * Y * Y,
                  "Farey spacing bound")
            tested += 1
    print("prime stride frequency tests", tested)


def check_transition_cover():
    tested = 0
    r = 3
    for m in range(5, 10):
        denominator = 1 << m
        for mask in range(0, denominator, 2):
            if not all(any(mask & (1 << j) for j in range(i, i+r))
                       for i in range(1, m-r+1)):
                continue
            for num in range(denominator):
                digits = format(num, f"0{m}b")
                transitions = sum(
                    digits[i-1] != digits[i] for i in range(r+1, m))
                damped = 0
                for j in range(1, m):
                    if mask & (1 << j):
                        remainder = (num << j) % denominator
                        dist = min(remainder, denominator - remainder)
                        if dist * (1 << (r+1)) >= denominator:
                            damped += 1
                check(transitions <= r*damped, "binary transition cover")
                tested += 1
    print("sparse mask and frequency pairs", tested)


def check_protocol():
    # Two players, each posting a biased private bit. The second
    # player's response depends on the public first bit and U_1.
    inputs = list(product(range(3), repeat=2))
    transcripts = list(product((0, 1), repeat=2))
    conditional = {}
    for u in inputs:
        x, y = u
        for first, second in transcripts:
            p = Fraction(y, 3)
            p2 = Fraction(x + first, 4)
            conditional[u, (first, second)] = (
                (p if first else 1-p) * (p2 if second else 1-p2)
            )
        check(sum(conditional[u, w] for w in transcripts) == 1,
              "transcript probabilities")
    marginal = {w: sum(conditional[u, w] for u in inputs) / len(inputs)
                for w in transcripts}
    for cap in (Fraction(1), Fraction(3, 2), Fraction(2), Fraction(7)):
        for u in inputs:
            raw = truncated = tail = 0
            for w in transcripts:
                likelihood = conditional[u, w] / marginal[w]
                value = likelihood
                if likelihood > cap:
                    value = cap**2 / likelihood
                    tail += conditional[u, w]
                if w[0] != w[1]:
                    raw += conditional[u, w]
                    truncated += marginal[w] * value
            check(0 <= raw - truncated <= tail,
                  "pointwise capped transcript error")
    print("capped protocol inputs", len(inputs))


def digit_support(n, axis, fill):
    free = set(range(7, n, 7))
    if axis == 0:
        side = n // 12
        free.update(range(1, side + 1))
        free.update(range(n - side, n))
    fixed = 2**n + 1
    if fill:
        fixed += sum(2**j for j in range(1, n) if j not in free)
    return [fixed + sum(bit * (1 << j)
                        for bit, j in zip(bits, sorted(free)))
            for bits in product((0, 1), repeat=len(free))]


def deadlines(X):
    # floor(ln X / nu) for nu = ln(4/3) / 2, using integers only.
    central = 0
    a, b = 1, X*X
    while 4*a <= 3*b:
        a *= 4
        b *= 3
        central += 1
    with localcontext() as ctx:
        ctx.prec = 60
        t = 8 * Decimal(X).ln()
        check(Decimal("1e-40") < t - int(t) < 1 - Decimal("1e-40"),
              "late deadline away from rounding boundary")
        return central, int(t) + 1


def sample():
    print("n fill tuples central limit8 hits_c hits_8 clean_fibres fibres")
    for n in (14, 21, 26):
        X = 1 << (4*n)
        central, late = deadlines(X)
        for fill in (0, 1):
            supports = [digit_support(n, axis, fill) for axis in range(4)]
            counts = [0, 0]
            tuples = clean = fibres = 0
            for x, y, z in product(*supports[:3]):
                good = True
                fibres += 1
                for u in supports[3]:
                    v = x*y*z*u
                    t = 0
                    while t < late and v != 1:
                        v = shortcut(v)
                        t += 1
                    counts[0] += v == 1 and t <= central
                    counts[1] += v == 1
                    good &= v == 1
                    tuples += 1
                clean += good
            print(n, fill, tuples, central, late, *counts, clean, fibres)


if __name__ == "__main__":
    check_translation()
    check_roots()
    check_differences()
    check_farey()
    check_transition_cover()
    check_protocol()
    sample()
