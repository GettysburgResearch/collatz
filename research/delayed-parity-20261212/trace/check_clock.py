"""Exact checks of first crossing widths and clock shifts.

The raw iid model multiplies by 3**bit / 2 without the affine term.
The finite absorbing-chain check, separately, uses the integer shortcut.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def check(ok, *details):
    if not ok:
        raise ArithmeticError(details)


def increments(bits):
    """Ratios 2**S_i, including the initial date, with their exponent pairs."""
    yield F(1), (0, 0)
    ones = 0
    for i, bit in enumerate(bits, start=1):
        ones += bit
        yield F(2**i, 3**ones), (i, ones)


def direct_width(word, x, y):
    """Clip the surviving U interval as each raw state X*U times its slope falls to Y."""
    slope = F(x)
    crossed = min(F(1), y/slope)  # Time zero also absorbs.
    for bit in word:
        slope *= F(3**bit, 2)
        before = crossed
        crossed = max(crossed, min(F(1), y/slope))
    return crossed - before


def raw_clocks(depth=11):
    tests = ((1, 2), (3, 3), (2, 1), (3, 2), (8, 1),
             (16, 3), (23, 17), (81, 8), (128, 5), (4096, 1))
    prior = [0, 0]
    prior_crossed = [min(F(1), F(y, x)) for x, y in tests]
    counts = Counter()
    for t in range(1, depth+1):
        maxima, lamin, prefix = [0, 0], [0, 0], [0, 0]
        widths = [F() for _ in tests]
        crossed = [F() for _ in tests]
        for word in product((0, 1), repeat=t):
            forward = list(increments(word))
            reverse = list(increments(reversed(word)))
            tallest, mpair = max(forward)
            ratio, _ = forward[-1]
            # 2**lambda equals the clipped minimum of the suffix ratios.
            lam, lpair = max(reverse[0], min(reverse[1:]))
            _, ppair = max(forward[0], min(forward[1:]))
            check(lam == tallest / max(forward[:-1])[0], "record", word)
            for i in (0, 1):
                maxima[i] += mpair[i]
                lamin[i] += lpair[i]
                prefix[i] += ppair[i]
            counts["words"] += 1

            for j, (x, y) in enumerate(tests):
                z = F(y, x)*ratio  # 2**(S_t - B)
                formula = min(F(1), z) - min(F(1), z/lam)
                width = direct_width(word, x, y)
                check(formula == width, "first width", word, x, y)
                widths[j] += width
                crossed[j] += min(F(1), F(y, x)*tallest)
                counts["widths"] += 1

        # Each pair (i,q) encodes i - log_2(3)*q. All sums here are
        # unnormalized, so extending a prefix duplicates its old weight.
        check(lamin == prefix, "reversal", t)
        check(maxima == [2*a+b for a, b in zip(prior, lamin)], "telescope", t)
        check(crossed == [2*a+b for a, b in zip(prior_crossed, widths)],
              "total first-entrance probability", t)
        prior, prior_crossed = maxima, crossed
        counts["record expectations"] += 1
        counts["crossing expectations"] += len(tests)
    return counts



def first_visit(x, y):
    """Integer shortcut only, with a guard for the tested finite inputs."""
    t = q = 0
    while x > y:
        check(t < 2000, "test input exceeded guard", x, y)
        bit = x % 2
        x = (3**bit*x + bit)//2
        t += 1
        q += bit
    return t, q, x


def project(t, q, a, b, c):
    """Reduce modulo the lattice spanned by (a,0), (b,c)."""
    k, rem = divmod(q, c)
    return (t-k*b) % a, rem


def quotients():
    """Check two ways of pushing first-visit clocks onto oblique quotients.

    Mark each integer state by the remaining clock pair to reach 1.
    Compare stopping at Y and translating by that mark with proceeding
    to 1 directly. Independently test dual character orthogonality by
    finite geometric sums (only trivial phases survive each sum).
    """
    counts = Counter()
    starts = range(1, 257)
    marks = {x: first_visit(x, 1)[:2] for x in starts}
    tables = {y: Counter(first_visit(x, y) for x in starts)
              for y in (1, 2, 7, 16, 51, 256)}
    for a, c in product(range(1, 7), repeat=2):
        for b in range(a):
            counts["lattices"] += 1
            # Dual phases h/a, (a*j-b*h)/(a*c). For the sum over j
            # to survive, c must divide q. Then sum over h.
            for t in range(-a, 2*a+1):
                for q in range(-c, 2*c+1):
                    nonzero = (q % c == 0 and (c*t-b*q) % (a*c) == 0)
                    check(nonzero == (project(t, q, a, b, c) == (0, 0)),
                          "annihilator", t, q, a, b, c)
                    counts["annihilator tests"] += 1
            direct = Counter(project(t, q, a, b, c) for t, q in marks.values())
            for y, table in tables.items():
                translated = Counter()
                for (t, q, z), mass in table.items():
                    u, v = project(t, q, a, b, c)
                    w, r = marks[z]
                    translated[project(u+w, v+r, a, b, c)] += mass
                check(translated == direct, "stopped clock", y, a, b, c)
                counts["translated laws"] += 1
    return counts


if __name__ == "__main__":
    print("Fair raw walk", dict(raw_clocks()))
    print("Integer shortcut", dict(quotients()))
