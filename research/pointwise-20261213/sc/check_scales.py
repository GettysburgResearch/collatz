"""Exact finite controls for SCALES.md. No implementation of EF or AV."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import prod


def require(condition, data):
    if not condition:
        raise ArithmeticError(data)


def packing(tape, n, bound):
    length = len(tape)
    starts = defaultdict(list)
    for i in range(length - n + 1):
        starts[tape[i:i + n]].append(i)
    require(length == 8192 * bound * n and len(starts) <= bound * n, n)
    used = bytearray(length)
    cuts = {}
    periodic = equal = 0
    for word, places in starts.items():
        p = next((p for p in range(1, n // 16 + 1)
                  if word[p:] == word[:-p]), None)
        pending = []
        for i in places:
            if any(used[i:i + n]):
                continue
            if p is not None:
                r = p * (n // (16 * p))
                cuts[i] = [word[j:j + r] for j in range(0, n, r)]
                require(8 * sum(map(len, set(cuts[i]))) <= n, word)
                used[i:i + n] = b'\1' * n
                periodic += 1
            elif not pending or i >= pending[-1] + n:
                pending.append(i)
                if len(pending) == 16:
                    for j in pending:
                        cuts[j] = [word]
                        used[j:j + n] = b'\1' * n
                    equal += 16
                    pending = []
    for word, places in starts.items():
        free = sum(not any(used[i:i + n]) for i in places)
        require(free <= 240, (word, free))
    pieces = []
    i = 0
    for j in sorted(cuts):
        pieces.extend(tape[k:min(k + n, j)] for k in range(i, j, n))
        pieces.extend(cuts[j])
        i = j + n
    pieces.extend(tape[k:k + n] for k in range(i, length, n))
    require(''.join(pieces) == tape, n)
    require(len(pieces) <= 2**19 * bound, n)
    require(100 * sum(map(len, set(pieces))) <= 58 * length, n)
    return periodic, equal


def valuation(x, p):
    def order(n):
        v = 0
        while n % p == 0:
            n //= p
            v += 1
        return v
    require(x != 0, (x, p))
    return order(x.numerator) - order(x.denominator)


def cost(x):
    return abs(x) / (Q(2)**valuation(x, 2) * Q(3)**valuation(x, 3))


def translate(case):
    # Four formal variables including two with a known multiplicative relation.
    # Use a small simplex. We test the pivot and product identities at this size.
    units = [Q(2, 3), Q(8, 9), Q(4, 9), Q(2, 3)**3]
    z, b = Q(2**60 + 1), Q(5, 9)
    labels = [z, b, b * units[0]]
    names = [1, 2, 2, 1]
    Z = z + sum(u * labels[s] for u, s in zip(units, names))

    def evaluate(a):
        return prod(u**v for u, v in zip(units, a))

    def project(a):
        u, v, w, t = a
        return (u + 2 * w + 3 * t, v) if case else a

    reps = {}
    for a in sorted(product(range(5), repeat=4), key=sum):
        if sum(a) <= 4:
            reps.setdefault(project(a), a)
    inner = [a for a in reps.values() if sum(a) <= 3]
    columns = {(a, s): evaluate(a) * x
               for a in reps.values() for s, x in enumerate(labels)}
    # This subspace identifies equal-valued columns, retaining other positions.
    order = sorted(columns, key=lambda k: columns[k] / (2**15 if k[1] == 0 else 1))
    first = {}
    for k in order:
        earlier = first.setdefault(columns[k], k)
        if earlier != k and k[1] == 0:
            require(not case and earlier[1] == 0, (k, earlier))
            require(evaluate(k[0]) - evaluate(earlier[0]) == 0, k)
            return 'drop'
    require(case, order)
    after = {k: columns[k] for k in first.values()}
    for a in inner:
        row = {(a, 0): Q(1)}
        for i, s in enumerate(names):
            shifted = tuple(v + (j == i) for j, v in enumerate(a))
            r = reps[project(shifted)]
            c = evaluate(shifted) / evaluate(r)
            k = first[columns[r, s]]
            require(order.index(k) < order.index((a, 0)), (a, k))
            row[k] = row.get(k, 0) + c
        after[a, 0] = sum(v * columns[k] for k, v in row.items())
        require(after[a, 0] == evaluate(a) * Z, a)
    require(prod(cost(columns[k]) for k in after)
            <= prod(map(cost, labels))**len(reps), case)
    require(sum(valuation(v, 2) - valuation(columns[k], 2)
                for k, v in after.items()) ==
            len(inner) * (valuation(Z, 2) - valuation(z, 2)), case)
    return 'replace'


def copying():
    # Earlier-position copies may overlap their targets. Exercise the local
    # first-occurrence and length argument on prefixes of simple paths.
    checked = 0
    for start in range(1, 257):
        states = []
        x = start
        while x not in states and len(states) < 120:
            states.append(x)
            x = (3 * x + 1) // 2 if x % 2 else x // 2
        tape = ''.join(str(x % 2) for x in states)
        i = 0
        starts = []
        while i < len(tape):
            starts.append(i)
            best = 1
            for j in range(i):
                length = 0
                while i + length < len(tape) and tape[i + length] == tape[j + length]:
                    length += 1
                if length:
                    require((states[i] - states[j]) % 2**length == 0, (start, i, j))
                    require(max(states[i], states[j]) > 2**length, length)
                    best = max(best, length)
            i += best
        for n in range(2, min(12, len(tape))):
            factors = {tape[i:i+n] for i in range(len(tape) - n + 1)}
            for t in range(1, len(tape), 4):
                count = sum(i >= t for i in starts)
                require(len(factors) <= t + count * (n - 1), (start, n, t))
                checked += 1
    require(checked >= 1000, checked)


def main():
    copying()
    require((26**256 > 25**256 * 2**10) and (3**500 < 2**793), 'constants')
    free = Q(1, 2) * (1 + Q(241, 8192))
    require(free + (1 - free) / 8 < Q(58, 100), free)
    require(Q(58, 100) * Q(793, 500) * 64 < 59, 'cost')
    require(Q(26, 25) * (60 + Q(1, 128)) < 64 - Q(1, 10), 'saving')
    require(translate(False) == 'drop' and translate(True) == 'replace', 'rank')
    n, bound = 32, 2
    length = 8192 * bound * n
    a, b = '0', '01'
    while len(b) < length:
        a, b = b, b + a
    per, matched = packing('01' * (length // 2), n, bound)
    require(per > 0 and matched == 0, 'periodic')
    per, matched = packing(b[:length], n, bound)
    require(per == 0 and matched > 0, 'repeated')
    # Dropping the height restriction permits arbitrarily long all-odd words.
    x = 2**256 - 1
    for t in range(256):
        require(x % 2 == 1 and x + 1 == 3**t * 2**(256 - t), t)
        x = (3 * x + 1) // 2
    print('Copying, packing, skipped leading column, quotient, triangular replacement,'
          ' local costs and height control passed.')


if __name__ == '__main__':
    main()
