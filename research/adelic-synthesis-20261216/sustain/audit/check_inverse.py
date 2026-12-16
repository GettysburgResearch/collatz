"""Finite integer and rational checks for INVERSE, TAIL, OVERLAP and REMATCH.

Run with python3 -B check_inverse.py from this directory. These are examples
and finite identities. They do not verify asymptotic constants or error terms.
"""

from collections import defaultdict
from fractions import Fraction as F
from typing import NamedTuple


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def v2(x):
    x = F(x)
    a = abs(x.numerator)
    require(a and x.denominator % 2, "nonzero and integral at two")
    return (a & -a).bit_length() - 1


def affine(bits):
    a, b = 1, 0
    for j, u in enumerate(bits):
        a *= 3**u
        b = 3**u * b + (u << j)
    return a, b


class Word(NamedTuple):
    bits: tuple
    q: int
    a: int
    b: int
    residue: int


def stopping(length, s, strict=True):
    """Reverse tree pruned only by the upper gain of an all-one continuation."""
    num, den = s.numerator, s.denominator
    stack = [((), 0, 1, 0)]
    while stack:
        bits, q, a, b = stack.pop()
        n = len(bits)
        diff = a * den - (num << n)
        if diff > 0 or (not strict and diff == 0):
            yield Word(bits, q, a, b, b * pow(2, -n, a) % a)
        elif n < length and a * 3**(length-n) * den >= num << length:
            stack.append(((1,) + bits, q+1, 3*a, 2*b+a))
            stack.append(((0,) + bits, q, a, 2*b))


def positive_hits(length, s, strict, X):
    actual = set()
    for y in range(1, X+1):
        z, a = y, 1
        for n in range(1, length+1):
            bit = z & 1
            z = (3**bit * z + bit) // 2
            a *= 3**bit
            diff = a * s.denominator - (s.numerator << n)
            if z <= X and (diff > 0 or (not strict and diff == 0)):
                actual.add(z)
    return actual


def union_mass(words):
    roots = set()
    for w in sorted(words, key=lambda w: w.q):
        if not any((u, w.residue % u) in roots for u in powers(w.a)):
            roots.add((w.a, w.residue))
    return sum((F(1, a) for a, _ in roots), F(0))


def powers(a):
    while a:
        yield a
        a //= 3


def word_tests(length, s, strict, X, words):
    hits, seen = set(), set()
    normalizer = 1 << (2*length)
    mass = correction = 0
    for w in words:
        n = len(w.bits)
        require(affine(w.bits) == (w.a, w.b), "forward and reverse intercept")
        require((n, w.a, w.b) not in seen, "intercept injectivity")
        seen.add((n, w.a, w.b))
        q = 0
        for j, bit in enumerate(w.bits, start=1):
            q += bit
            require(3**q > (1 << j), "strictly growing relative to the launch")
        g = F(w.a, 1 << n)
        require((s < g <= 3*s/2) if strict else (s <= g < 3*s/2),
                "overshoot endpoints")
        mass += w.a << (2*(length-n))
        correction += w.b << (2*(length-n))
        for z in range(w.residue or w.a, X+1, w.a):
            y, rem = divmod((z << n) - w.b, w.a)
            require(rem == 0 and y >= 1, "inverse positivity")
            for bit in w.bits:
                require(y % 2 == bit, "inverse intermediate parities")
                y = (3**bit * y + bit) // 2
            require(z == y, "inverse round trip")
            hits.add(z)
    require(mass <= normalizer, "prefix-free probability")
    require(2 * correction <= 5 * normalizer, "bounded correction expectation")
    require(hits == positive_hits(length, s, strict, X), "positive integer hits")
    if strict:
        branch_mass = sum(union_mass(w for w in words if w.bits[-1] == bit)
                          for bit in (0, 1))
        previous = (union_mass(stopping(length-1, 2*s))
                    + union_mass(stopping(length-1, 2*s/3))/3)
        require(previous == branch_mass, "one-step branch scaling")
    return len(hits)


def coupling_step(e, c, u):
    require(c.denominator % 2, "integrality of translation at two")
    other = u ^ (c.numerator % 2)
    e += other-u
    return other, e, (3**other*c + other - F(3)**e * u)/2


def check_pair(w, v):
    ell = len(w.bits) - len(v.bits)
    d = w.q - v.q
    require(ell >= 0 and 2*3**d < (3 << ell) and 2*(1 << ell) < 3**(d+1),
            "relative gains")
    prefix, first = w.bits[:ell], w.bits[ell:]
    _, b0 = affine(prefix)
    e = d - sum(prefix)
    k, rem = divmod(w.b - (v.b << ell), v.a)
    require(e <= 0 and rem == 0, "overlap divisibility and sign")
    c = (k - F(3)**e * b0)/(1 << ell)
    A = max(F(w.b, w.a), F(v.b, v.a))
    require(2*abs(k) <= (3 << ell)*A and abs(c) <= 3*A, "coupling size")
    require(3**ell % c.denominator == 0, "prefix CRT")
    states, runs = [], []
    mismatches = 0
    for i, (u, t) in enumerate(zip(first, v.bits)):
        require((e, c) != (0, 0), "no earlier affine identity")
        states.append((e, c))
        if e == 0 and u == t:
            if runs and runs[-1][1] == i:
                runs[-1][1] += 1
            else:
                runs.append([i, i+1])
        mismatches += (u != t)
        other, e, c = coupling_step(e, c, u)
        require(other == t, "predicted second bit")
        require(3**(ell + mismatches) % c.denominator == 0, "denominator bound")
    require((e, c) == (0, 0) and first[-1] != v.bits[-1], "terminal mismatch")
    require(2 * len(runs) <= mismatches, "zero-exponent run count")
    for j, end in runs:
        require(v2(states[j][1]) == end-j, "predicted duration")
    for (j, end), (nxt, stop) in zip(runs, runs[1:]):
        q = sum(first[j:end])
        U = states[j][1] / (1 << (end-j))
        h, H = nxt-end, stop-nxt
        x, y = affine(first[end:nxt]), affine(v.bits[end:nxt])
        require(x[0] == y[0], "zero net exponent in gap")
        value = 3**q * y[0] * U + y[1] - x[1]
        require(value == states[nxt][1] * (1 << h), "gap equation")
        require(v2(value) == h+H, "second duration congruence")
    return (prefix, k), first, mismatches, max(0, len(runs)-1)


def pairs(words):
    by_final = [defaultdict(list), defaultdict(list)]
    prefixes = defaultdict(set)
    intersections = []
    longest = repeated = 0
    for w in sorted(words, key=lambda w: w.q):
        bit = w.bits[-1]
        for a in powers(w.a):
            for v in by_final[1-bit].get((a, w.residue % a), ()):
                key, first, count, transitions = check_pair(w, v)
                require(first not in prefixes[key], "unique second word")
                prefixes[key].add(first)
                longest = max(longest, count)
                repeated += transitions
                intersections.append(w)
        by_final[bit][w.a, w.residue].append(w)
    for suffixes in prefixes.values():
        for bits in suffixes:
            require(not any(bits[:i] in suffixes for i in range(1, len(bits))),
                    "prefix-free first identity")
    branch = [union_mass(w for w in words if w.bits[-1] == bit) for bit in (0, 1)]
    require(sum(branch) - union_mass(words) == union_mass(intersections),
            "overlap counted as a union")
    return len(intersections), longest, repeated


def prescribed_rematches():
    # Two mismatches with first gap word 10, second 01. The second translation
    # equals (3^(Q+1) U + 1)/4. Choose an odd U for a prescribed duration H.
    tests = 0
    for H in range(5, 12):
        modulus = 1 << (H+2)
        for r in range(1, min(1 << H, 41)):
            for q in range(r+1):
                unit = ((1 << (H+2)) - 1)*pow(3, -q-1, 2*modulus) % (2*modulus)
                require(unit % 2 == 1, "unit at two")
                candidates = [j for j in range(r+1)
                              if (3**(j+1)*unit+1) % modulus == 0]
                require(candidates == [q], "unique binomial count")
                e, c = 0, F(unit << r)
                for u in (0,)*(r-q) + (1,)*q:
                    other, e, c = coupling_step(e, c, u)
                    require(other == u and e == 0, "unrestricted equal run")
                for u in (1, 0):
                    other, e, c = coupling_step(e, c, u)
                    require(other != u, "prescribed mismatch")
                require(e == 0 and v2(c) == H, "prescribed next duration")
                tests += 1
    return tests


def main():
    total = hits = overlaps = longest = repeated = 0
    for s in [F(1), F(3, 2), F(2), F(9, 4), F(5), F(9)]:
        for strict in (False, True):
            if s == 1 and not strict:
                continue
            length = 23 if strict and s == F(3, 2) else 18
            words = list(stopping(length, s, strict))
            total += len(words)
            hits += word_tests(length, s, strict, 2048, words)
            a, b, c = pairs(words)
            overlaps += a
            longest = max(longest, b)
            repeated += c
    require(repeated and longest >= 4, "multiple rematches exercised")
    print("stopped words, positive hits", total, hits)
    print("overlap pairs, most mismatches, rematches", overlaps, longest, repeated)
    print("prescribed two-run congruences", prescribed_rematches())


if __name__ == "__main__":
    main()
