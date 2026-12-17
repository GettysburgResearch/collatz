#!/usr/bin/env python3
"""Finite exact identities used in THERMAL, TILT, CHRONOLOGY and GROWTH.

This file needs Python 3.10 or later with no third-party packages.
The entropy limits and asymptotic estimates are not tested.
"""
from collections import Counter, defaultdict
from itertools import product


def require(ok, what):
    if not ok:
        raise ArithmeticError(what)


def digit(word):
    d = 0
    for i, bit in enumerate(word):
        if bit:
            d = 3*d + (1 << i)
    return d


def filter_character(order, coefficients):
    """Vanishing test at a primitive root of power-of-three order."""
    third = order//3
    return all(coefficients[i] == coefficients[i+third] ==
               coefficients[i+2*third] for i in range(third))


def adjoint(b):
    # The two sides of CHRONOLOGY (6) at any nontrivial
    # character of order dividing 9. Clear the digit-list size.
    groups = defaultdict(list)
    for word in product((0,1), repeat=b):
        groups[sum(word[:-2]),sum(word[-2:])].append(digit(word))
    tests = 0
    m = 1 << b
    for (k, h), digits in groups.items():
        q = 3**(k+h)
        order = 9*q
        # The mask factor for exchanging the outer pair in THERMAL.
        if h == 1:
            pairs = Counter(digits)
            for w in product((0,1), repeat=b-2):
                if sum(w) == k:
                    a = 3*digit(w)+(1 << (b-2))
                    pairs[a] -= 1
                    pairs[a+(1 << (b-2))] -= 1
            require(not any(pairs.values()), 'outer pair shift')
        for z in range(-9,10):
            for u in range(1,9):
                # Input index u/9. Output lift x=(u+9l)/(9q).
                terms = Counter()
                for d in digits:
                    r = m*z-d
                    if r % q == 0:
                        terms[(u*r) % order] -= q
                    for l in range(q):
                        terms[((u+9*l)*r) % order] += 1
                require(filter_character(order,terms), 'adjoint')
                tests += 1
    return tests


def paths(clock, b, sign):
    # x_i = numerator / P_i with P_i including the first factor 3.
    m = 1 << b
    def step(i, p, y, labels):
        if i == len(clock):
            yield labels, (m*y) % p
            return
        q = 3**clock[i]
        for l in range(q):
            z = (m*y+l*p) % (p*q)
            if 2*z > p*q:
                z -= p*q
            a = (z-m*y)//p
            require(z == m*y+p*a and z % 3, 'primitive lift')
            yield from step(i+1,p*q,z,labels+(a,))
    yield from step(0,3,sign,())


def recover(length, b):
    # GROWTH (4)–(5). Across *all* future-compatible
    # clock prefixes, check the causal rule for every current label.
    m = 1 << b
    choices = {}
    tested = tested_paths = 0
    for clock in product(range(b+1),repeat=length):
        q = 3**sum(clock)
        cuts = [s for s in range(1,length) if q < m**(length-s)]
        if not cuts:
            continue
        for sign in (-1,1):
            residues = set()
            for labels, theta in paths(clock,b,sign):
                require(theta not in residues, 'terminal residue collision')
                residues.add(theta)
                tested_paths += 1
                for s in cuts:
                    side = sign, s, sum(clock[:s]), clock[s:], labels[s:]
                    for i in range(s):
                        key = side, clock[:i+1], labels[:i]
                        require(choices.setdefault(key,labels[i]) == labels[i],
                                'ambiguous next label')
                        tested += 1
            require(len(residues) == q, 'incomplete lift grid')
    return tested_paths, tested


def inverse_records(y, height):
    # Table of integer starts with grade, one per record.
    rows = [{y: 0}]
    for t in range(1,height+1):
        new = {}
        for z, q in rows[-1].items():
            new[2*z] = q
            if z % 3 == 2 and (1 << t) > 3**(q+1):
                new[(2*z-1)//3] = q+1
        rows.append(new)
    return rows


def scale_windows(t, q):
    # All integer centers g with |t-q log_2(3)-g| <= 1.
    a = 3**q
    return [g for g in range(t+2)
            if (1 << (t+1)) >= (a << g) and (1 << t) <= (2*a << g)]


def records(height):
    extensions = crossings = 0
    for y in range(-36,37):
        rows = inverse_records(y,height)
        multiplicities = Counter()
        for t, row in enumerate(rows):
            for x, q in row.items():
                if x % 3 and t+3 <= height:
                    # TILT §4. Insert three evens before the suffix.
                    before = inverse_records(8*x,height-t-3)[-1]
                    for z, k in before.items():
                        require(rows[-1].get(z) == q+k, 'record extension')
                        for g in scale_windows(t,q):
                            multiplicities[z,g] += 1
                            require(multiplicities[z,g] <= 3, 'overlap')
                        extensions += 1
                # REAL_PACKET §1. Check both records at each crossing
                # and the support bound for the prefix at its own grade.
                z = x
                grade = 0
                g = 1
                for i in range(1,t+1):
                    bit = z % 2
                    grade += bit
                    z = ((1+2*bit)*z+bit)//2
                    if (1 << i) < (3**grade << g):
                        continue
                    require((1 << i) < (3**grade << (g+1)), 'overshoot')
                    require(rows[t-i].get(z) == q-grade, 'suffix record')
                    require(inverse_records(z,i)[-1].get(x) == grade,
                            'prefix record')
                    err = (z << i)-3**grade*x
                    require(0 <= err <= (i << i), 'prefix intercept')
                    g += 1
                    crossings += 1
                require(z == y and grade == q, 'orbit identity')
    return extensions, crossings


def main():
    print('Exact identities for CHRONOLOGY, GROWTH, THERMAL and TILT')
    print('Adjoint character identities', sum(adjoint(b) for b in range(2,6)))
    n, m = recover(5,2)
    print('Primitive paths', n)
    print('Causal recovery comparisons', m)
    x, y = records(12)
    print('Extensions with the three-even insertion', x)
    print('Record scale crossings', y)


if __name__ == '__main__':
    main()
